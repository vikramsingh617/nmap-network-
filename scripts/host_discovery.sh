#!/usr/bin/env bash
#
# host_discovery.sh — Find live hosts on a network/subnet without
# port-scanning them (a "ping sweep").
#
# Usage:
#   bash host_discovery.sh <target-or-subnet>
#   bash host_discovery.sh 192.168.1.0/24
#
# Only run this against networks you own or are authorized to test.

set -euo pipefail

TARGET="${1:-}"

if [[ -z "$TARGET" ]]; then
    echo "Usage: $0 <target-or-subnet>"
    echo "Example: $0 192.168.1.0/24"
    exit 1
fi

echo "[*] Running host discovery against: $TARGET"
echo "[*] Command: nmap -sn $TARGET"
echo

nmap -sn "$TARGET"

echo
echo "[*] Done. Hosts listed as 'Host is up' responded to the probe."
