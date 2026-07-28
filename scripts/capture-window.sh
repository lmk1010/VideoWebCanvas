#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
source "$ROOT/scripts/lib/episode.sh"
QUERY="${1:-}"
NAME="${2:-shot}"
if [[ -z "$QUERY" ]]; then
  echo "Usage: ./scripts/capture-window.sh <NN-slug|slug> <asset-name>"
  exit 1
fi
SLUG="$(resolve_episode_dir "$ROOT" "$QUERY" || true)"
if [[ -z "$SLUG" ]]; then
  echo "Episode not found: $QUERY"
  exit 1
fi
OUT="$ROOT/demos/$SLUG/assets/ui/${NAME}.png"
mkdir -p "$(dirname "$OUT")"
echo "Click the target window… → $OUT"
screencapture -w -o "$OUT"
echo "Saved $OUT"
