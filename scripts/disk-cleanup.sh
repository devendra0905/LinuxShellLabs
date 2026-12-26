#!/usr/bin/env bash
# Production-grade Safe Disk Cleanup Script
# Usage:
#   ./disk-cleanup.sh                  # Dry-run: show what would be cleaned
#   ./disk-cleanup.sh --apply          # Clean journal logs & dnf cache
#   ./disk-cleanup.sh --apply --docker # Also prune dangling Docker data

set -euo pipefail

APPLY=false
PRUNE_DOCKER=false
JOURNAL_MAX="50M"

for arg in "$@"; do
  case "$arg" in
    --apply)
      APPLY=true
      ;;
    --docker)
      PRUNE_DOCKER=true
      ;;
    -h|--help)
      echo "Usage: $0 [--apply] [--docker]"
      exit 0
      ;;
    *)
      echo "Unknown option: $arg"
      echo "Usage: $0 [--apply] [--docker]"
      exit 1
      ;;
  esac
done

MODE="DRY-RUN (no files deleted)"
[ "$APPLY" = true ] && MODE="APPLY (cleanup enabled)"

echo "=========================================="
echo " Disk Cleanup Report"
echo " Hostname : $(hostname)"
echo " Mode     : $MODE"
echo " Date     : $(date '+%Y-%m-%d %H:%M:%S %Z')"
echo "=========================================="

echo ""
echo "[Before] Root Disk Usage:"
df -h / | awk 'NR==1 || NR==2 {print "  "$0}'

echo ""
echo "[1] Systemd Journal Logs:"
if command -v journalctl >/dev/null 2>&1; then
  echo "  Current: $(journalctl --disk-usage 2>/dev/null)"
  if [ "$APPLY" = true ]; then
    journalctl --vacuum-size="$JOURNAL_MAX"
  else
    echo "  (dry-run) Would run: journalctl --vacuum-size=$JOURNAL_MAX"
  fi
else
  echo "  SKIP: journalctl not available."
fi

echo ""
echo "[2] DNF Package Cache:"
if command -v dnf >/dev/null 2>&1; then
  CACHE_SIZE=$(du -sh /var/cache/dnf 2>/dev/null | awk '{print $1}' || echo "0")
  echo "  Current /var/cache/dnf size: $CACHE_SIZE"
  if [ "$APPLY" = true ]; then
    dnf clean all
  else
    echo "  (dry-run) Would run: dnf clean all"
  fi
else
  echo "  SKIP: dnf not available."
fi

echo ""
echo "[3] Docker Dangling Data:"
if command -v docker >/dev/null 2>&1 && systemctl is-active --quiet docker 2>/dev/null; then
  docker system df
  if [ "$PRUNE_DOCKER" = true ]; then
    if [ "$APPLY" = true ]; then
      docker system prune -f
    else
      echo "  (dry-run) Would run: docker system prune -f"
    fi
  else
    echo "  (skipped) Pass --docker with --apply to prune dangling Docker data."
  fi
else
  echo "  SKIP: Docker not running or not installed."
fi

echo ""
echo "[After] Root Disk Usage:"
df -h / | awk 'NR==1 || NR==2 {print "  "$0}'

echo ""
echo "=========================================="
echo " Disk cleanup finished."
echo "=========================================="
