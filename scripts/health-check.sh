#!/usr/bin/env bash
# Production-grade System Health Check Script
# Usage: ./health-check.sh

set -euo pipefail

echo "=========================================="
echo " System Health Report"
echo " Hostname : $(hostname)"
echo " Date     : $(date '+%Y-%m-%d %H:%M:%S %Z')"
echo " Uptime   : $(uptime -p)"
echo "=========================================="

echo ""
echo "[1] Load Average:"
awk '{print "  1m: "$1" | 5m: "$2" | 15m: "$3}' /proc/loadavg

echo ""
echo "[2] Memory Usage:"
free -h | awk 'NR==1 || NR==2 || NR==3 {print "  "$0}'

echo ""
echo "[3] Disk Usage (Root & Mounted):"
df -h -x tmpfs -x devtmpfs -x overlay | awk '{print "  "$0}'

echo ""
echo "[4] Top 5 Memory-Consuming Processes:"
ps -eo pid,comm,%cpu,%mem --sort=-%mem | head -n 6 | awk '{print "  "$0}'

echo ""
echo "[5] Failed Systemd Services:"
FAILED=$(systemctl --failed --no-legend --plain 2>/dev/null | wc -l || echo 0)
if [ "$FAILED" -eq 0 ]; then
  echo "  OK: No failed systemd services."
else
  echo "  WARNING: $FAILED failed service(s) detected:"
  systemctl --failed --no-legend --plain | awk '{print "    - "$1}'
fi

echo ""
echo "=========================================="
echo " Health check completed."
echo "=========================================="
