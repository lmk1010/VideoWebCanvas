#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
source "$ROOT/scripts/lib/episode.sh"
QUERY="${1:-01-easyaiconfig-codex-remote}"
PORT="${2:-8765}"
SLUG="$(resolve_episode_dir "$ROOT" "$QUERY" || true)"
if [[ -z "$SLUG" ]]; then
  echo "Episode not found: $QUERY"
  exit 1
fi
DEMO="$ROOT/demos/$SLUG"
python3 "$ROOT/scripts/gen-preview-local.py" "$DEMO"
echo "Serving $DEMO at http://127.0.0.1:${PORT}/preview-local.html"
cd "$DEMO" && exec python3 -m http.server "$PORT"
