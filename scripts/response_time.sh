#!/bin/bash

# Response Time Distribution Analysis

LOG_FILE="logs/access.log"
OUTPUT_FILE="output/response_times.csv"

if [[ ! -f "$LOG_FILE" ]]; then
    echo "Error: Log file not found!"
    exit 1
fi

awk '
BEGIN {
    print "Response Time Category,Request Count" > "'"$OUTPUT_FILE"'"
    fast=0
    moderate=0
    slow=0
    very_slow=0
}
{
    time=$NF

    if (time <= 200)
        fast++
    else if (time <= 500)
        moderate++
    else if (time <= 1000)
        slow++
    else
        very_slow++
}
END {
    print "Fast (0-200 ms)," fast >> "'"$OUTPUT_FILE"'"
    print "Moderate (201-500 ms)," moderate >> "'"$OUTPUT_FILE"'"
    print "Slow (501-1000 ms)," slow >> "'"$OUTPUT_FILE"'"
    print "Very Slow (>1000 ms)," very_slow >> "'"$OUTPUT_FILE"'"
}
' "$LOG_FILE"

echo "Response time analysis completed!"
echo "Results saved in $OUTPUT_FILE"
cat "$OUTPUT_FILE"
