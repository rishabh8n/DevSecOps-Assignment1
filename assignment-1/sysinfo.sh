#!/usr/bin/env bash
set -euo pipefail

# Save output to a file named with today's date (Bonus requirement)
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
OUTPUT_FILE="${SCRIPT_DIR}/sysinfo_$(date +%F).log"

{
  echo "=========================================="
  echo "         SYSTEM INFORMATION REPORT        "
  echo "=========================================="
  echo "Hostname       : $(hostname)"
  echo "Date & Time    : $(date '+%Y-%m-%d %H:%M:%S %Z')"
  echo "Logged-in User : $(whoami)"
  echo ""

  echo "--- Logged-in Sessions ---"
  who || true
  echo ""

  echo "--- Disk Usage (/) ---"
  df -h /
  echo ""

  echo "--- Memory Usage ---"
  free -h
  echo ""

  echo "--- Top 5 Processes by Memory ---"
  ps aux --sort=-%mem | head -n 6
  echo "=========================================="
} | tee "$OUTPUT_FILE"

echo "Report saved to: $OUTPUT_FILE"
