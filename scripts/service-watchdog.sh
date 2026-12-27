#!/usr/bin/env bash
# Production-grade Service Watchdog Script
# Usage:
#   ./service-watchdog.sh                        # Check default services (dry-run)
#   ./service-watchdog.sh --restart              # Check and auto-restart down services
#   ./service-watchdog.sh --restart nginx docker # Check/restart custom services

set -euo pipefail

AUTO_RESTART=false
LOG_FILE="/var/log/service-watchdog.log"
DEFAULT_SERVICES=("nginx" "docker" "containerd" "kubelet" "mariadb")
SERVICES=()

# Parse flags and optional service names
for arg in "$@"; do
  case "$arg" in
    --restart)
      AUTO_RESTART=true
      ;;
    -h|--help)
      echo "Usage: $0 [--restart] [service1 service2 ...]"
      exit 0
      ;;
    *)
      SERVICES+=("$arg")
      ;;
  esac
done

if [ "${#SERVICES[@]}" -eq 0 ]; then
  SERVICES=("${DEFAULT_SERVICES[@]}")
fi

TIMESTAMP="$(date '+%Y-%m-%d %H:%M:%S %Z')"
MODE="CHECK-ONLY"
[ "$AUTO_RESTART" = true ] && MODE="AUTO-RESTART"

# Log helper (falls back to /tmp if /var/log is not writable)
if [ ! -w "$(dirname "$LOG_FILE")" ]; then
  LOG_FILE="/tmp/service-watchdog.log"
fi

log_msg() {
  local level="$1"
  local msg="$2"
  echo "[$TIMESTAMP] [$level] $msg" | tee -a "$LOG_FILE"
}

echo "=========================================="
echo " Service Watchdog Report"
echo " Hostname : $(hostname)"
echo " Mode     : $MODE"
echo " Log File : $LOG_FILE"
echo " Date     : $TIMESTAMP"
echo "=========================================="
echo ""

DOWN_COUNT=0
RECOVERED_COUNT=0

for svc in "${SERVICES[@]}"; do
  # Skip services that are not installed on this host
  if ! grep -q "^${svc}\.service" < <(systemctl list-unit-files "${svc}.service" --no-legend 2>/dev/null); then
    log_msg "SKIP" "Service '${svc}' is not installed on this host."
    continue
  fi

  if systemctl is-active --quiet "$svc"; then
    log_msg "OK" "Service '${svc}' is active and running."
  else
    DOWN_COUNT=$((DOWN_COUNT + 1))
    log_msg "ALERT" "Service '${svc}' is NOT running!"

    if [ "$AUTO_RESTART" = true ]; then
      log_msg "ACTION" "Attempting to restart '${svc}'..."
      if systemctl restart "$svc" && systemctl is-active --quiet "$svc"; then
        RECOVERED_COUNT=$((RECOVERED_COUNT + 1))
        log_msg "RECOVERED" "Service '${svc}' restarted successfully."
      else
        log_msg "FAIL" "Failed to restart '${svc}'. Check: journalctl -u ${svc} -n 20"
      fi
    fi
  fi
done

echo ""
echo "=========================================="
echo " Summary: Checked=${#SERVICES[@]} | Down=${DOWN_COUNT} | Recovered=${RECOVERED_COUNT}"
echo "=========================================="
