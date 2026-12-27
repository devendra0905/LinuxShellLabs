#!/usr/bin/env bash
# SSL/TLS Certificate Expiry Checker
# Usage: ./ssl-cert-check.sh <domain> [port] [warn_days]
# Example: ./ssl-cert-check.sh devendra0905.github.io 443 30

set -euo pipefail

DOMAIN="${1:-}"
PORT="${2:-443}"
WARN_DAYS="${3:-30}"

if [[ -z "$DOMAIN" ]]; then
  echo "Usage: $0 <domain> [port] [warn_days]"
  exit 1
fi

if ! command -v openssl >/dev/null 2>&1; then
  echo "Error: openssl is not installed."
  exit 1
fi

END_DATE=$(echo | openssl s_client -servername "$DOMAIN" -connect "${DOMAIN}:${PORT}" 2>/dev/null \
  | openssl x509 -noout -enddate 2>/dev/null \
  | cut -d= -f2)

if [[ -z "$END_DATE" ]]; then
  echo "Error: Unable to retrieve SSL certificate for ${DOMAIN}:${PORT}"
  exit 1
fi

EXPIRY_EPOCH=$(date -d "$END_DATE" +%s)
NOW_EPOCH=$(date +%s)
DAYS_LEFT=$(( (EXPIRY_EPOCH - NOW_EPOCH) / 86400 ))

echo "=========================================="
echo " SSL Certificate Check"
echo " Domain    : ${DOMAIN}:${PORT}"
echo " Expires   : ${END_DATE}"
echo " Days Left : ${DAYS_LEFT}"
echo "=========================================="

if (( DAYS_LEFT <= 0 )); then
  echo "STATUS: CRITICAL - Certificate has EXPIRED!"
  exit 2
elif (( DAYS_LEFT <= WARN_DAYS )); then
  echo "STATUS: WARNING - Certificate expires within ${WARN_DAYS} days."
  exit 1
else
  echo "STATUS: OK - Certificate is valid."
  exit 0
fi
