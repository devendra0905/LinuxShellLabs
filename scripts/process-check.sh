#!/usr/bin/env bash
set -euo pipefail

echo "=== QUICK PROCESS & MEMORY CHECK ==="
date

echo -e "\n--- Memory Usage (MB) ---"
free -m

echo -e "\n--- Disk Usage (Root) ---"
df -h /

echo -e "\n--- Top 5 CPU Processes ---"
ps aux --sort=-%cpu | head -n 6

echo -e "\n--- Top 5 Memory Processes ---"
ps aux --sort=-%mem | head -n 6
