#!/bin/bash

cd "$(dirname "$0")"

input="data/dataset.csv"
output="data/findings.csv"

if [ ! -f "$input" ]; then
    echo "Error: dataset.csv not found"
    exit 1
fi
jq -Rnr '
    [inputs
    | split(",")
    | map(gsub("\""; ""))
    | select(.[0] != "snapshot_id")
    | {
        snapshot: .[0],
        hour: .[1][11:13],
        exchange: .[2],
        side: .[4],
        level: (.[5] | tonumber),
        price: (.[6] | tonumber),
        quantity: (.[7] | tonumber)
    }]
    | group_by(.snapshot)
    | map(
        . as $rows

        | def best_price($exchange; $side):
            $rows[]
            | select(.exchange == $exchange
                and .side == $side
                and .level == 1)
            | .price;

        def total_quantity($exchange; $side):
            [$rows[]
            | select(.exchange == $exchange
                and .side == $side)
            | .quantity]
            | add;

        best_price("kraken"; "bid") as $kb
        | best_price("kraken"; "ask") as $ka
        | best_price("bitstamp"; "bid") as $bb
        | best_price("bitstamp"; "ask") as $ba
        | {
            hour: $rows[0].hour,
            bid_gap: (($kb - $bb) | length),
            ask_gap: (($ka - $ba) | length),
            kraken_spread: ($ka - $kb),
            bitstamp_spread: ($ba - $bb),
            kraken_bid_qty: total_quantity("kraken"; "bid"),
            kraken_ask_qty: total_quantity("kraken"; "ask"),
            bitstamp_bid_qty: total_quantity("bitstamp"; "bid"),
            bitstamp_ask_qty: total_quantity("bitstamp"; "ask")
        }
    )
    | (map((.bid_gap + .ask_gap) / 2) | add / length) as $avg_gap
    | . + map(
        if ((.bid_gap + .ask_gap) / 2) > $avg_gap then
            .hour = "High_gap"
        else
            .hour = "Low_gap"
        end
    )
    | group_by(.hour)
    | map(
        . as $group
        | {
            hour: $group[0].hour,
            samples: length,
            avg_bid_gap: (map(.bid_gap) | add / length),
            avg_ask_gap: (map(.ask_gap) | add / length),
            avg_kraken_spread: (map(.kraken_spread) | add / length),
            avg_bitstamp_spread: (map(.bitstamp_spread) | add / length),
            avg_kraken_bid_qty: (map(.kraken_bid_qty) | add / length),
            avg_kraken_ask_qty: (map(.kraken_ask_qty) | add / length),
            avg_bitstamp_bid_qty: (map(.bitstamp_bid_qty) | add / length),
            avg_bitstamp_ask_qty: (map(.bitstamp_ask_qty) | add / length)
        }
    )
    | (.[0] | keys_unsorted) as $headers
    | $headers, (.[] | [.[]])
    | @csv
' "$input" > "$output"

