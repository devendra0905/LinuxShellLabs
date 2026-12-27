#!/usr/bin/env bash
set -euo pipefail

# Level 5: Production Incident Triage & Security Snapshot
# Usage: sudo ./scripts/incident-triage.sh

echo "=========================================="
echo " Incident Triage Report"
echo " Host : $(hostname)"
echo " Date : $(date '+%Y-%m-%d %H:%M:%S %Z')"
echo "=========================================="

echo -e "\n[1] Uptime & Load Average:"
uptime

echo -e "\n[2] Memory Usage:"
free -h

echo -e "\n[3] Disk Usage (Real Filesystems):"
df -h -x tmpfs -x devtmpfs -x overlay

echo -e "\n[4] Top 5 CPU-Consuming Processes:"
ps -eo pid,user,%cpu,%mem,comm --sort=-%cpu | head -n 6

echo -e "\n[5] Deleted Files Still Held Open (Space Leak Check):"
if command -v lsof >/dev/null 2>&1; then
  lsof +L1 2>/dev/null | head -n 10 || echo "OK: No deleted open files found."
else
  echo "INFO: lsof not installed. Skipping."
fi

echo -e "\n[6] Recent Failed SSH Attempts (Last 1 Hour):"
if command -v journalctl >/dev/null 2>&1; then
  FAILED_SSH=$(journalctl -u sshd --since "1 hour ago" --no-pager 2>/dev/null | grep -icE "failed|invalid" || true)
  echo "Failed/Invalid SSH log lines in last 1 hour: ${FAILED_SSH}"
else
  echo "INFO: journalctl not available."
fi

echo -e "\nTriage complete."
