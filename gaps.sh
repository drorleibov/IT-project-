#!/bin/bash

cd "$(dirname "$0")"

# First observed scheduled collection time (UTC)
start=$(date -u -d "2026-12-02 12:00:00" +%s)

# Check only completed five-minute intervals
now=$(date -u +%s)
end=$((now / 300 * 300 - 300))

for ((t=start; t<=end; t+=300)); do
    day=$(date -u -d "@$t" +%Y-%m-%d)
    time=$(date -u -d "@$t" +%H%M)

    if [ ! -f "raw/$day/$time.json" ]; then
        echo "$day ${time:0:2}:${time:2:2}"
    fi
done
