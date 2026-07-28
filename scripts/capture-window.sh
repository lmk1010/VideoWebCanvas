#!/usr/bin/env bash
# Interactive window capture into a demo's assets/ui.
# Usage: ./scripts/capture-window.sh <slug> <asset-name>
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
SLUG="${1:-}"
NAME="${2:-shot}"
if [[ -z "$SLUG" ]]; then
  echo "Usage: ./scripts/capture-window.sh <slug> <asset-name>"
  exit 1
fi
OUT="$ROOT/demos/$SLUG/assets/ui/${NAME}.png"
mkdir -p "$(dirname "$OUT")"
echo "Click the target window… → $OUT"
screencapture -w -o "$OUT"
echo "Saved $OUT ($(file -b "$OUT"))"
