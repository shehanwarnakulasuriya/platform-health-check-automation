#!/bin/bash

LOG_FILE=$1

if [ -z "$LOG_FILE" ]; then
  echo "Usage: ./scripts/log-check.sh <log-file-path>"
  exit 1
fi

echo "===== Log Check Report ====="
echo "Log file: $LOG_FILE"
echo ""

echo "ERROR count:"
grep -i "ERROR" "$LOG_FILE" | wc -l

echo ""
echo "WARN count:"
grep -i "WARN" "$LOG_FILE" | wc -l

echo ""
echo "Last 10 lines:"
tail -10 "$LOG_FILE"
