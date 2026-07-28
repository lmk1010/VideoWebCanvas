#!/usr/bin/env bash
# Scaffold numbered episode: demos/NN-<slug>/
# Usage: ./scripts/new-demo.sh <slug> ["Title"]
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
# shellcheck source=lib/episode.sh
source "$ROOT/scripts/lib/episode.sh"

RAW="${1:-}"
TITLE="${2:-$RAW}"

if [[ -z "$RAW" ]]; then
  echo "Usage: ./scripts/new-demo.sh <slug> [\"Title\"]"
  echo "Creates demos/NN-<slug>/  (NN auto-increments)"
  exit 1
fi

# Allow passing already-numbered name
if [[ "$RAW" =~ ^[0-9]{2}-[a-z0-9][a-z0-9-]*$ ]]; then
  FOLDER="$RAW"
  SLUG="${RAW#??-}"
elif [[ "$RAW" =~ ^[a-z0-9][a-z0-9-]*$ ]]; then
  SLUG="$RAW"
  NUM="$(next_episode_num "$ROOT/demos")"
  FOLDER="$(printf "%02d-%s" "$NUM" "$SLUG")"
else
  echo "slug must be lowercase kebab-case (optional NN- prefix)"
  exit 1
fi

DEST="$ROOT/demos/$FOLDER"
if [[ -e "$DEST" ]]; then
  echo "Already exists: $DEST"
  exit 1
fi

EP_NUM="$(echo "$FOLDER" | sed -n 's/^\([0-9][0-9]\)-.*/\1/p')"
EP_NUM=$((10#$EP_NUM))

mkdir -p \
  "$DEST/assets/talking" \
  "$DEST/assets/ui" \
  "$DEST/assets/raw" \
  "$DEST/assets/logos" \
  "$DEST/output"

cp "$ROOT/templates/briefs/BRIEF.template.md" "$DEST/BRIEF.md"
if [[ "$(uname)" == Darwin ]]; then
  sed -i '' "s/<slug>/$FOLDER/g" "$DEST/BRIEF.md"
else
  sed -i "s/<slug>/$FOLDER/g" "$DEST/BRIEF.md"
fi

cat > "$DEST/README.md" << EOF
# 第 ${EP_NUM} 期 · $TITLE

文件夹：\`demos/$FOLDER/\`（序号 = 期数，一眼能数有多少期）

\`\`\`
demos/$FOLDER/
  BRIEF.md / SCRIPT.md / RECORDING.md
  assets/talking/talk.mp4
  assets/ui/
  assets/raw/
  index.html
  output/draft.mp4
\`\`\`

拍完素材进本目录，跟 Agent 说「素材好了 / 合成」。
成片：\`npm run render -- $FOLDER\` → \`output/draft.mp4\`
EOF

cat > "$DEST/SCRIPT.md" << EOF
# 第 ${EP_NUM} 期 · $TITLE — 口播 / 分镜

| 时间 | 底层 | 上层 | 旁白 | 素材 |
|------|------|------|------|------|
| 0–Ns | talking | 标题 | … | assets/talking/talk.mp4 |
EOF

cat > "$DEST/RECORDING.md" << EOF
# 第 ${EP_NUM} 期拍摄清单 · $TITLE

全部放进 \`demos/$FOLDER/\`。

| 放哪 | 拍什么 |
|------|--------|
| assets/talking/talk.mp4 | 出镜口播 |
| assets/ui/real-*.png | 产品截图 |
| assets/raw/* | 其它录屏 |
EOF

cat > "$DEST/CAPTURE.md" << EOF
# Capture · 第 ${EP_NUM} 期 · $TITLE

\`\`\`bash
./scripts/capture-window.sh $FOLDER real-hero
npm run preview -- $FOLDER
npm run render -- $FOLDER
\`\`\`
EOF

cat > "$DEST/meta.json" << EOF
{
  "name": "$FOLDER",
  "slug": "$SLUG",
  "episode": $EP_NUM,
  "title": "$TITLE",
  "duration": 48,
  "width": 1920,
  "height": 1080,
  "language": "zh-CN",
  "episodeFolder": "demos/$FOLDER"
}
EOF

cat > "$DEST/package.json" << EOF
{
  "name": "$FOLDER",
  "private": true,
  "type": "module",
  "scripts": {
    "dev": "npx --yes hyperframes@0.7.76 preview",
    "check": "npx --yes hyperframes@0.7.76 check",
    "render": "npx --yes hyperframes@0.7.76 render",
    "publish": "npx --yes hyperframes@0.7.76 publish",
    "preview:local": "python3 -m http.server 8765"
  }
}
EOF

cat > "$DEST/hyperframes.json" << 'EOF'
{
  "framework": "hyperframes"
}
EOF

cp "$ROOT/templates/demo-shell/index.html" "$DEST/index.html"
if [[ "$(uname)" == Darwin ]]; then
  sed -i '' "s/__TITLE__/$TITLE/g" "$DEST/index.html"
else
  sed -i "s/__TITLE__/$TITLE/g" "$DEST/index.html"
fi

touch \
  "$DEST/assets/ui/.gitkeep" \
  "$DEST/assets/talking/.gitkeep" \
  "$DEST/assets/raw/.gitkeep" \
  "$DEST/output/.gitkeep"

# refresh episode index
bash "$ROOT/scripts/list-episodes.sh" > "$ROOT/demos/EPISODES.md" || true

echo "Created 第 ${EP_NUM} 期 → $DEST"
echo "  npm run preview -- $FOLDER"
echo "  npm run render -- $FOLDER"
