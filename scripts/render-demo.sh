#!/usr/bin/env bash
# Render → demos/<NN-slug>/output/draft.mp4
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
source "$ROOT/scripts/lib/episode.sh"
QUERY="${1:-01-easyaiconfig-codex-remote}"
QUALITY="${2:-draft}"
SLUG="$(resolve_episode_dir "$ROOT" "$QUERY" || true)"
if [[ -z "$SLUG" ]]; then
  echo "Episode not found: $QUERY"
  echo "See demos/EPISODES.md"
  exit 1
fi
DEMO="$ROOT/demos/$SLUG"
OUT_DIR="$DEMO/output"
OUT="$OUT_DIR/draft.mp4"
ALIAS="$ROOT/output/${SLUG}-draft.mp4"
mkdir -p "$OUT_DIR" "$ROOT/output"
cd "$DEMO"
npx --yes hyperframes@0.7.76 render -q "$QUALITY" -o "$OUT"
cp -f "$OUT" "$ALIAS"
echo "→ $OUT"
echo "→ $ALIAS (alias)"
