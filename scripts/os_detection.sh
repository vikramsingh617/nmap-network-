#!/usr/bin/env bash
#
# os_detection.sh — Fingerprint the operating system of a target host.
#
# Requires root/sudo because OS detection relies on raw socket access.
#
# Usage:
#   sudo bash os_detection.sh <target>

set -euo pipefail

TARGET="${1:-}"

if [[ -z "$TARGET" ]]; then
    echo "Usage: sudo $0 <target>"
    echo "Example: sudo $0 scanme.nmap.org"
    exit 1
fi

if [[ "$EUID" -ne 0 ]]; then
    echo "[!] OS detection requires root privileges. Re-run with sudo."
    exit 1
fi

echo "[*] Running OS detection against: $TARGET"
echo "[*] Command: nmap -O $TARGET"
echo

nmap -O "$TARGET"

echo
echo "[*] Nmap gives a best-guess OS match with a confidence percentage."
echo "[*] This is a heuristic fingerprint, not a guarantee."
