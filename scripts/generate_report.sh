#!/bin/bash

# Generate Combined CSV Report

OUTPUT="output/final_report.csv"

if [[ ! -f output/top_ips.csv || ! -f output/error_summary.csv || ! -f output/response_times.csv ]]; then
    echo "ERROR: Analysis reports are missing. Run the pipeline first."
    exit 1
fi

echo "Report Type,Metric,Value" > "$OUTPUT"

awk -F',' 'FNR>1 {print "Top IPs," $1 "," $2}' output/top_ips.csv >> "$OUTPUT"

awk -F',' 'FNR>1 {print "HTTP Errors," $1 "," $2}' output/error_summary.csv >> "$OUTPUT"

awk -F',' 'FNR>1 {print "Response Time," $1 "," $2}' output/response_times.csv >> "$OUTPUT"

echo "Combined report generated successfully!"
echo "Saved at: $OUTPUT"
cat "$OUTPUT"
