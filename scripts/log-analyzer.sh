#!/usr/bin/env bash
# Production-grade Log Analyzer Script
# Usage: ./log-analyzer.sh <path-to-log-file>

set -euo pipefail

if [ "$#" -ne 1 ]; then
  echo "Usage: $0 <path-to-log-file>"
  exit 1
fi

LOG_FILE="$1"

if [ ! -f "$LOG_FILE" ]; then
  echo "ERROR: File not found: $LOG_FILE"
  exit 1
fi

if [ ! -r "$LOG_FILE" ]; then
  echo "ERROR: Permission denied: $LOG_FILE"
  exit 1
fi

echo "=========================================="
echo " Log Analysis Report"
echo " File     : $LOG_FILE"
echo " Size     : $(du -h "$LOG_FILE" | awk '{print $1}')"
echo " Date     : $(date '+%Y-%m-%d %H:%M:%S %Z')"
echo "=========================================="

TOTAL_LINES=$(wc -l < "$LOG_FILE")
echo ""
echo "[1] Total Lines: $TOTAL_LINES"

echo ""
echo "[2] Log Level Counts (case-insensitive):"
ERROR_COUNT=$(grep -icE '\b(error|err|fatal|critical)\b' "$LOG_FILE" || true)
WARN_COUNT=$(grep -icE '\b(warn|warning)\b' "$LOG_FILE" || true)
INFO_COUNT=$(grep -icE '\binfo\b' "$LOG_FILE" || true)
echo "  ERROR/CRITICAL : $ERROR_COUNT"
echo "  WARN           : $WARN_COUNT"
echo "  INFO           : $INFO_COUNT"

echo ""
echo "[3] Top 5 IP Addresses (if present):"
IPS=$(grep -oE '([0-9]{1,3}\.){3}[0-9]{1,3}' "$LOG_FILE" | sort | uniq -c | sort -nr | head -n 5 || true)
if [ -n "$IPS" ]; then
  echo "$IPS" | awk '{printf "  %-6s %s\n", $1, $2}'
else
  echo "  No IPv4 addresses found."
fi

echo ""
echo "[4] Top 5 Error/Warning Lines:"
TOP_ERRORS=$(grep -iE '\b(error|err|fatal|critical|warn|warning)\b' "$LOG_FILE" | sort | uniq -c | sort -nr | head -n 5 || true)
if [ -n "$TOP_ERRORS" ]; then
  echo "$TOP_ERRORS" | sed 's/^/  /'
else
  echo "  OK: No error or warning lines found."
fi

echo ""
echo "=========================================="
echo " Log analysis completed."
echo "=========================================="
