#!/usr/bin/env bash
#
# full_audit.sh — Run a combined discovery + port + service scan against
# a single target and save both human-readable and XML reports.
#
# Usage:
#   bash full_audit.sh <target>

set -euo pipefail

TARGET="${1:-}"
OUTDIR="$(dirname "$0")/../sample_output"

if [[ -z "$TARGET" ]]; then
    echo "Usage: $0 <target>"
    echo "Example: $0 scanme.nmap.org"
    exit 1
fi

mkdir -p "$OUTDIR"

echo "[*] Running full audit against: $TARGET"
echo "[*] Command: nmap -sV -T4 -oX $OUTDIR/full_audit_report.xml -oN $OUTDIR/full_audit_report.txt $TARGET"
echo

nmap -sV -T4 \
    -oX "$OUTDIR/full_audit_report.xml" \
    -oN "$OUTDIR/full_audit_report.txt" \
    "$TARGET"

echo
echo "[*] Reports saved:"
echo "    - $OUTDIR/full_audit_report.txt  (human readable)"
echo "    - $OUTDIR/full_audit_report.xml  (machine readable)"
echo
echo "[*] Run the parser for a clean summary:"
echo "    python3 $(dirname "$0")/nmap_report_parser.py $OUTDIR/full_audit_report.xml"
