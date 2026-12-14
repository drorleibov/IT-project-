#!/bin/bash
set -e

cd "$(dirname "$0")"

mkdir -p data
rm -f data/dataset.csv

echo "snapshot_id,collected_at_utc,exchange,pair,side,level,price_usd,quantity_btc" > data/dataset.csv

while IFS= read -r file; do
    if rows=$(jq -er --arg file "$file" '
        def rows($book; $time; $exchange; $side):
            if ($book | type) != "array" or
               ($book | length) != 5 or
               ($time | type) != "string" then
                error("Incomplete snapshot")
            else
                $book | sort_by(.[0] | tonumber)
                | if $side == "bid" then reverse else . end
                | to_entries[]
                | [$file, $time, $exchange, "BTC/USD", $side,
                   (.key + 1),
                   (.value[0] | tonumber),
                   (.value[1] | tonumber)]
                | @csv
            end;

        if .kraken.error != [] then
            error("Kraken error")
        else
            . as $s |
            rows($s.kraken.result.XXBTZUSD.bids;
                 $s.kraken_collected_at_utc; "kraken"; "bid"),
            rows($s.kraken.result.XXBTZUSD.asks;
                 $s.kraken_collected_at_utc; "kraken"; "ask"),
            rows($s.bitstamp.bids;
                 $s.bitstamp_collected_at_utc; "bitstamp"; "bid"),
            rows($s.bitstamp.asks;
                 $s.bitstamp_collected_at_utc; "bitstamp"; "ask")
        end
    ' "$file" 2>/dev/null); then
        printf '%s\n' "$rows" >> data/dataset.csv
    else
        echo "Warning: skipping invalid or incomplete snapshot: $file" >&2
    fi
done < <(find raw -type f -name '*.json' | LC_ALL=C sort)
