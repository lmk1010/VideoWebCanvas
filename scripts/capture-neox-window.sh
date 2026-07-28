#!/usr/bin/env bash
# Glass-safe NeoX window capture (NOT CDP).
# Usage:
#   ./scripts/capture-neox-window.sh providers-list
# Then click the NeoX window when prompted.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
NAME="${1:-providers}"
OUT="$ROOT/demos/00-neox-byok/assets/ui/${NAME}.png"
mkdir -p "$(dirname "$OUT")"
echo "Click the NeoX window… saving to $OUT"
screencapture -w -o "$OUT"
echo "Saved $OUT ($(file -b "$OUT"))"
