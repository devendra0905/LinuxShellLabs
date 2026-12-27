#!/usr/bin/env bash
set -euo pipefail

# Level 3: Processes, Systemd Services, Logs & Networking Health Check
# Run on Linux / EC2 (e.g., 172.31.26.191)

TARGET_SERVICE="${1:-sshd}"
TARGET_URL="${2:-https://github.com}"

echo "=== Host Health Check: $(hostname) | $(date) ==="

echo -e "\n[1] Top 5 Memory-Consuming Processes:"
ps aux --sort=-%mem | head -n 6

echo -e "\n[2] Systemd Service Status: ${TARGET_SERVICE}"
if systemctl is-active --quiet "${TARGET_SERVICE}"; then
  echo "OK: Service '${TARGET_SERVICE}' is active (running)."
else
  echo "WARN: Service '${TARGET_SERVICE}' is NOT active."
fi

echo -e "\n[3] Listening TCP/UDP Ports:"
ss -tulnp | head -n 15

echo -e "\n[4] Recent Logs for ${TARGET_SERVICE} (last 5 lines):"
journalctl -u "${TARGET_SERVICE}" -n 5 --no-pager 2>/dev/null || echo "Note: Use sudo to view full journal logs."

echo -e "\n[5] Endpoint Check: ${TARGET_URL}"
HTTP_CODE=$(curl -s -o /dev/null -w "%{http_code}" "${TARGET_URL}" || echo "000")

if [[ "${HTTP_CODE}" -ge 200 && "${HTTP_CODE}" -lt 400 ]]; then
  echo "OK: Endpoint is reachable (HTTP ${HTTP_CODE})"
else
  echo "FAIL: Endpoint returned HTTP ${HTTP_CODE}"
  exit 1
fi
