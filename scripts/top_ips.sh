#!/bin/bash

# Top IP Address Analysis

LOG_FILE="logs/access.log"
OUTPUT_FILE="output/top_ips.csv"

if [[ ! -f "$LOG_FILE" ]]; then
    echo "Error: Log file not found!"
    exit 1
fi

echo "IP Address,Request Count" > "$OUTPUT_FILE"

awk '{print $1}' "$LOG_FILE" |
sort |
uniq -c |
sort -nr |
awk '{print $2 "," $1}' >> "$OUTPUT_FILE"

echo "Top IP analysis completed!"
echo "Results saved in $OUTPUT_FILE"

cat "$OUTPUT_FILE"
