#!/usr/bin/env bash
# Print / write episode index
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
DEMOS="$ROOT/demos"

echo "# Episodes（期数一览）"
echo ""
echo "| 期 | 文件夹 | 标题 |"
echo "|----|--------|------|"

shopt -s nullglob
for d in "$DEMOS"/[0-9][0-9]-*; do
  [[ -d "$d" ]] || continue
  base="$(basename "$d")"
  num="$(echo "$base" | sed -n 's/^\([0-9][0-9]\)-.*/\1/p')"
  title="$base"
  if [[ -f "$d/meta.json" ]]; then
    t="$(python3 -c "import json;print(json.load(open('$d/meta.json')).get('title') or '')" 2>/dev/null || true)"
    [[ -n "$t" ]] && title="$t"
  fi
  ep=$((10#$num))
  if (( ep == 0 )); then
    label="样板"
  else
    label="第 ${ep} 期"
  fi
  echo "| $label | [\`$base\`](./$base/) | $title |"
done
echo ""
echo "新建下一期：\`npm run new -- my-slug \"标题\"\` → 自动 \`NN-my-slug\`"
