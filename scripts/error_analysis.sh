#!/bin/bash

# HTTP Error Rate Analysis

LOG_FILE="logs/access.log"
OUTPUT_FILE="output/error_summary.csv"

if [[ ! -f "$LOG_FILE" ]]; then
    echo "Error: Log file not found!"
    exit 1
fi

awk '
BEGIN {
    total=0
    success=0
    client_errors=0
    server_errors=0
}
{
    total++
    status=$9

    if (status >= 200 && status < 300)
        success++
    else if (status >= 400 && status < 500)
        client_errors++
    else if (status >= 500 && status < 600)
        server_errors++
}
END {
    errors=client_errors+server_errors

    if (total > 0)
        error_rate=(errors/total)*100
    else
        error_rate=0

    printf "Metric,Count\n" > "'"$OUTPUT_FILE"'"
    printf "Total Requests,%d\n",total >> "'"$OUTPUT_FILE"'"
    printf "Successful Requests,%d\n",success >> "'"$OUTPUT_FILE"'"
    printf "Client Errors (4xx),%d\n",client_errors >> "'"$OUTPUT_FILE"'"
    printf "Server Errors (5xx),%d\n",server_errors >> "'"$OUTPUT_FILE"'"
    printf "Total Errors,%d\n",errors >> "'"$OUTPUT_FILE"'"
    printf "Error Rate,%.2f%%\n",error_rate >> "'"$OUTPUT_FILE"'"
}
' "$LOG_FILE"

echo "HTTP error analysis completed!"
echo "Results saved in $OUTPUT_FILE"
cat "$OUTPUT_FILE"
