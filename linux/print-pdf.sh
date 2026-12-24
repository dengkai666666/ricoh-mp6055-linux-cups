#!/usr/bin/env bash
set -euo pipefail

# Optional helper: print a PDF after the queue is installed.
QUEUE="${1:-RICOH_MP_6055}"
FILE="${2:?Usage: $0 [queue-name] file.pdf}"
lp -d "$QUEUE" "$FILE"
