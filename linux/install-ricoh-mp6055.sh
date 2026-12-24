#!/usr/bin/env bash
set -euo pipefail

# Ricoh MP 6055 driverless/IPP setup for Linux CUPS.
# Usage: ./install-ricoh-mp6055.sh [printer-ip] [queue-name]
PRINTER_IP="${1:?Usage: $0 printer-ip-or-hostname [queue-name]}"
QUEUE="${2:-RICOH_MP_6055}"
URI="ipp://${PRINTER_IP}/ipp/print"

if ! command -v lpadmin >/dev/null 2>&1; then
  echo "CUPS is required (lpadmin not found). Install your distribution's CUPS package, then rerun." >&2
  exit 1
fi

if ! [[ "$PRINTER_IP" =~ ^[A-Za-z0-9._:-]+$ ]] || ! [[ "$QUEUE" =~ ^[A-Za-z0-9_.-]+$ ]]; then
  echo "Invalid printer IP/queue name." >&2
  exit 2
fi

if ! lpadmin -p "$QUEUE" -v "$URI" -m everywhere -E; then
  echo "Could not create the queue. Check the printer IP, network, and that IPP is enabled." >&2
  exit 1
fi

lpstat -p "$QUEUE" -v
printf 'Installed queue %s for %s\n' "$QUEUE" "$URI"
