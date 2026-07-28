#!/usr/bin/env bash
# Render episode → demos/<slug>/output/draft.mp4 (everything stays in-episode)
# Also copies a convenience alias to repo output/<slug>-draft.mp4
# Usage: ./scripts/render-demo.sh <slug> [quality]
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
SLUG="${1:-neox-byok}"
QUALITY="${2:-draft}"
DEMO="$ROOT/demos/$SLUG"
OUT_DIR="$DEMO/output"
OUT="$OUT_DIR/draft.mp4"
ALIAS="$ROOT/output/${SLUG}-draft.mp4"

if [[ ! -f "$DEMO/index.html" ]]; then
  echo "Missing $DEMO/index.html"
  exit 1
fi
mkdir -p "$OUT_DIR" "$ROOT/output"
cd "$DEMO"
npx --yes hyperframes@0.7.76 render -q "$QUALITY" -o "$OUT"
cp -f "$OUT" "$ALIAS"
echo "→ $OUT"
echo "→ $ALIAS (alias)"
