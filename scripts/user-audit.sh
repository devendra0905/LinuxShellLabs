#!/usr/bin/env bash
# Read-only User & SSH Security Audit Script
# Usage: ./user-audit.sh

set -euo pipefail

echo "=========================================="
echo " User & SSH Security Audit Report"
echo " Host : $(hostname)"
echo " Date : $(date '+%Y-%m-%d %H:%M:%S %Z')"
echo "=========================================="

echo ""
echo "[1] Currently Logged-In Users"
echo "------------------------------------------"
who || echo "None"

echo ""
echo "[2] Regular Login Users (UID >= 1000)"
echo "------------------------------------------"
awk -F: '$3 >= 1000 && $1 != "nobody" {print "  " $1 " (UID:" $3 ", Shell:" $7 ")"}' /etc/passwd

echo ""
echo "[3] Sudo / Privileged Group Members"
echo "------------------------------------------"
for grp in wheel sudo; do
  if getent group "$grp" >/dev/null 2>&1; then
    echo "  $grp: $(getent group "$grp" | cut -d: -f4)"
  fi
done

echo ""
echo "[4] Recent Successful Logins (Last 10)"
echo "------------------------------------------"
last -n 10 2>/dev/null | head -n 10 || echo "last command unavailable"

echo ""
echo "[5] SSH Daemon Security Settings"
echo "------------------------------------------"
if [ -f /etc/ssh/sshd_config ]; then
  grep -iE "^(PermitRootLogin|PasswordAuthentication|PubkeyAuthentication)" /etc/ssh/sshd_config || echo "  (Using default sshd settings)"
else
  echo "  /etc/ssh/sshd_config not found"
fi

echo ""
echo "[6] Password Expiry Summary (Regular Users)"
echo "------------------------------------------"
for user in $(awk -F: '$3 >= 1000 && $1 != "nobody" {print $1}' /etc/passwd); do
  exp=$(chage -l "$user" 2>/dev/null | grep "Password expires" | cut -d: -f2- | xargs || echo "N/A")
  echo "  $user : $exp"
done

echo "=========================================="
