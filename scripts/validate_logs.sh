#!/bin/bash

LOG_FILE="logs/access.log"

if [[ ! -f "$LOG_FILE" ]]; then
    echo "ERROR: Log file does not exist!"
    exit 1
fi

if [[ ! -s "$LOG_FILE" ]]; then
    echo "ERROR: Log file is empty!"
    exit 1
fi

INVALID=$(sed 's/[[:space:]]*$//' "$LOG_FILE" |
grep -Ev '^[0-9]{1,3}(\.[0-9]{1,3}){3} - - \[[^]]+\] "(GET|POST|PUT|DELETE|PATCH|HEAD|OPTIONS) [^"]+ HTTP/[0-9.]+" [0-9]{3} [0-9]+ [0-9]+$' || true)

if [[ -z "$INVALID" ]]; then
    echo "SUCCESS: All log entries have valid format."
    exit 0
else
    echo "ERROR: Invalid log entries found:"
    echo "$INVALID"
    exit 1
fi
