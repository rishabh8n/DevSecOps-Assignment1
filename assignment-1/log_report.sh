#!/usr/bin/env bash
set -euo pipefail

usage() {
  echo "Usage: $0 <log_file>"
  echo "Example: $0 sample.log"
}

# Bonus: print usage message if no file is given
if [ $# -lt 1 ] || [ -z "${1:-}" ]; then
  usage
  exit 1
fi

LOG_FILE="$1"

if [ ! -f "$LOG_FILE" ]; then
  echo "Error: File '$LOG_FILE' not found." >&2
  exit 1
fi

TOTAL_REQUESTS=$(wc -l < "$LOG_FILE" | tr -d ' ')
ERROR_404_COUNT=$(awk '$9 == 404 { count++ } END { print count + 0 }' "$LOG_FILE")

echo "=========================================="
echo "             LOG FILE REPORT              "
echo "=========================================="
echo "Log File       : $LOG_FILE"
echo "Total Requests : $TOTAL_REQUESTS"
echo "404 Errors     : $ERROR_404_COUNT"
echo ""
echo "Top 3 IP Addresses:"
awk '{ print $1 }' "$LOG_FILE" | sort | uniq -c | sort -nr | head -n 3 | awk '{ printf "  %s (%s requests)\n", $2, $1 }'
echo "=========================================="
