#!/usr/bin/env bash
# Render a demo to output/<slug>-draft.mp4
# Usage: ./scripts/render-demo.sh <slug> [quality]
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
SLUG="${1:-neox-byok}"
QUALITY="${2:-draft}"
DEMO="$ROOT/demos/$SLUG"
OUT="$ROOT/output/${SLUG}-draft.mp4"
mkdir -p "$ROOT/output"
if [[ ! -f "$DEMO/index.html" ]]; then
  echo "Missing $DEMO/index.html"
  exit 1
fi
cd "$DEMO"
npx --yes hyperframes@0.7.76 render -q "$QUALITY" -o "$OUT"
echo "→ $OUT"
