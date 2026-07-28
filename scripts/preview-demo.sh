#!/usr/bin/env bash
# Generate preview-local.html (scrubber) and serve.
# Usage: ./scripts/preview-demo.sh <slug> [port]
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
SLUG="${1:-neox-byok}"
PORT="${2:-8765}"
DEMO="$ROOT/demos/$SLUG"
if [[ ! -f "$DEMO/index.html" ]]; then
  echo "Missing $DEMO/index.html"
  exit 1
fi

python3 "$ROOT/scripts/gen-preview-local.py" "$DEMO"
echo "Serving $DEMO at http://127.0.0.1:${PORT}/preview-local.html"
cd "$DEMO" && exec python3 -m http.server "$PORT"
