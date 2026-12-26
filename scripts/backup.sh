#!/usr/bin/env bash
# Production-grade Backup Script with Retention
# Usage:
#   ./backup.sh <source_dir> [dest_dir] [keep_count]
#   Example: ./backup.sh /etc/nginx /tmp/backups 5

set -euo pipefail

if [ "$#" -lt 1 ]; then
  echo "Usage: $0 <source_dir> [dest_dir] [keep_count]"
  exit 1
fi

SOURCE_DIR="$1"
DEST_DIR="${2:-/var/backups/linux-shell-labs}"
KEEP_COUNT="${3:-5}"

if [ ! -d "$SOURCE_DIR" ]; then
  echo "ERROR: Source directory not found: $SOURCE_DIR"
  exit 1
fi

mkdir -p "$DEST_DIR"

NAME="$(basename "$SOURCE_DIR")"
TIMESTAMP="$(date '+%Y%m%d-%H%M%S')"
ARCHIVE="${DEST_DIR}/${NAME}-${TIMESTAMP}.tar.gz"

echo "=========================================="
echo " Backup Report"
echo " Source   : $SOURCE_DIR"
echo " Archive  : $ARCHIVE"
echo " Keep     : Last $KEEP_COUNT backups"
echo "=========================================="

tar -czf "$ARCHIVE" -C "$(dirname "$SOURCE_DIR")" "$NAME"
echo "[OK] Backup created: $(du -h "$ARCHIVE" | awk '{print $1}')"

# Rotate old backups matching this source name
mapfile -t BACKUPS < <(ls -1t "${DEST_DIR}/${NAME}-"*.tar.gz 2>/dev/null || true)
if [ "${#BACKUPS[@]}" -gt "$KEEP_COUNT" ]; then
  for old in "${BACKUPS[@]:$KEEP_COUNT}"; do
    rm -f "$old"
    echo "[PRUNE] Removed old backup: $old"
  done
fi

echo ""
echo "Active backups for '$NAME':"
ls -lh "${DEST_DIR}/${NAME}-"*.tar.gz | awk '{print "  "$5, $6, $7, $8, $9}'
echo "=========================================="
