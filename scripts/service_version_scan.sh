#!/usr/bin/env bash
#
# service_version_scan.sh — Detect the service and version running on
# each open port of a target.
#
# Usage:
#   bash service_version_scan.sh <target>

set -euo pipefail

TARGET="${1:-}"

if [[ -z "$TARGET" ]]; then
    echo "Usage: $0 <target>"
    echo "Example: $0 scanme.nmap.org"
    exit 1
fi

echo "[*] Running service/version detection against: $TARGET"
echo "[*] Command: nmap -sV -T4 $TARGET"
echo

nmap -sV -T4 "$TARGET"

echo
echo "[*] The 'VERSION' column shows the detected software + version."
echo "[*] Cross-reference outdated versions against CVE databases during a real audit."
