#!/usr/bin/env bash
#
# port_scan.sh — Scan a target for open TCP ports.
#
# Uses a TCP connect scan (-sT) by default, which does not require root.
# If run with sudo, it automatically switches to a faster SYN scan (-sS).
#
# Usage:
#   bash port_scan.sh <target> [port-range]
#   bash port_scan.sh scanme.nmap.org
#   bash port_scan.sh scanme.nmap.org 1-1000

set -euo pipefail

TARGET="${1:-}"
PORTS="${2:-1-1000}"

if [[ -z "$TARGET" ]]; then
    echo "Usage: $0 <target> [port-range]"
    echo "Example: $0 scanme.nmap.org 1-1000"
    exit 1
fi

if [[ "$EUID" -eq 0 ]]; then
    SCAN_FLAG="-sS"
    echo "[*] Running as root - using SYN scan (-sS)"
else
    SCAN_FLAG="-sT"
    echo "[*] Not running as root - using TCP connect scan (-sT)"
fi

echo "[*] Scanning $TARGET on ports $PORTS"
echo "[*] Command: nmap $SCAN_FLAG -p $PORTS -T4 $TARGET"
echo

nmap "$SCAN_FLAG" -p "$PORTS" -T4 "$TARGET"
