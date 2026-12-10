#!/bin/bash

DATE=$(date -u +%Y-%m-%d)
TIME=$(date -u +%H%M)

mkdir -p raw/$DATE
FILE=raw/$DATE/$TIME.json
TMP_FILE=$TIME.json   # the file is first saved outside raw/

if [ -e "$FILE" ]; then
    echo "File already exists"
    exit 1
fi

# curl options for every request: retries, max run time and a polite user-agent
CURL_OPTS=(-s --retry 3 --retry-delay 5 --max-time 60 --user-agent "IT-project/1.0 (Ofir Gelbart, Dror Leibov; ofir.gelbart@post.runi.ac.il; +https://github.com/drorleibov/IT-project-) curl")

# Kraken: save the response to a file and keep only the response code
KRAKEN_TIME=$(date -u +%Y-%m-%dT%H:%M:%SZ)
KRAKEN_CODE=$(curl "${CURL_OPTS[@]}" -o kraken.json -w '%{http_code}' 'https://api.kraken.com/0/public/Depth?pair=XBTUSD&count=5')
if [ "$KRAKEN_CODE" != "200" ]; then
    echo "Kraken error: response code $KRAKEN_CODE"
    rm -f kraken.json
    exit 1
fi

# Bitstamp: same as Kraken
BITSTAMP_TIME=$(date -u +%Y-%m-%dT%H:%M:%SZ)
BITSTAMP_CODE=$(curl "${CURL_OPTS[@]}" -o bitstamp.json -w '%{http_code}' 'https://www.bitstamp.net/api/v2/order_book/btcusd/')
if [ "$BITSTAMP_CODE" != "200" ]; then
    echo "Bitstamp error: response code $BITSTAMP_CODE"
    rm -f kraken.json bitstamp.json
    exit 1
fi

# check the two responses: not empty, valid JSON, and the expected fields exist
if [ ! -s kraken.json ] || ! jq -e '.result' kraken.json > /dev/null; then
    echo "Kraken response is empty or not in the expected format"
    rm -f kraken.json bitstamp.json
    exit 1
fi
if [ ! -s bitstamp.json ] || ! jq -e '.bids and .asks' bitstamp.json > /dev/null; then
    echo "Bitstamp response is empty or not in the expected format"
    rm -f kraken.json bitstamp.json
    exit 1
fi

# merge both responses into one JSON file (outside raw/)
jq -n \
 --arg kt "$KRAKEN_TIME" \
 --arg bt "$BITSTAMP_TIME" \
 --slurpfile k kraken.json \
 --slurpfile b bitstamp.json \
  '{
    kraken_collected_at_utc: $kt,
    bitstamp_collected_at_utc: $bt,
    kraken: $k[0],
    bitstamp: {
    timestamp: $b[0].timestamp,
    microtimestamp: $b[0].microtimestamp,
    bids: $b[0].bids[:5],
    asks: $b[0].asks[:5]
    }
  }' > "$TMP_FILE"
rm kraken.json bitstamp.json

# check the merged file, and only then move it into raw/
if [ ! -s "$TMP_FILE" ] || ! jq -e '.kraken.result and .bitstamp.bids and .bitstamp.asks' "$TMP_FILE" > /dev/null; then
    echo "Merged file is empty or not in the expected format"
    rm -f "$TMP_FILE"
    exit 1
fi
mv "$TMP_FILE" "$FILE"
