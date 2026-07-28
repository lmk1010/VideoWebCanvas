#!/usr/bin/env bash
# Scaffold one self-contained episode folder under demos/<slug>/
# Everything for that video lives here: script, raw footage, UI shots, HTML, output.
# Usage: ./scripts/new-demo.sh <slug> ["Title"]
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
SLUG="${1:-}"
TITLE="${2:-$SLUG}"

if [[ -z "$SLUG" ]]; then
  echo "Usage: ./scripts/new-demo.sh <slug> [\"Title\"]"
  exit 1
fi
if [[ ! "$SLUG" =~ ^[a-z0-9][a-z0-9-]*$ ]]; then
  echo "slug must be lowercase kebab-case: my-topic"
  exit 1
fi

DEST="$ROOT/demos/$SLUG"
if [[ -e "$DEST" ]]; then
  echo "Already exists: $DEST"
  exit 1
fi

mkdir -p \
  "$DEST/assets/talking" \
  "$DEST/assets/ui" \
  "$DEST/assets/raw" \
  "$DEST/assets/logos" \
  "$DEST/output"

cp "$ROOT/templates/briefs/BRIEF.template.md" "$DEST/BRIEF.md"
if [[ "$(uname)" == Darwin ]]; then
  sed -i '' "s/<slug>/$SLUG/g" "$DEST/BRIEF.md"
else
  sed -i "s/<slug>/$SLUG/g" "$DEST/BRIEF.md"
fi

cat > "$DEST/README.md" << EOF
# $TITLE

**一期一个文件夹**：本目录包含这一期的全部文案、素材、HTML 与成片。

\`\`\`
demos/$SLUG/
  BRIEF.md / SCRIPT.md / RECORDING.md   # 文案与拍摄清单
  assets/talking/talk.mp4               # 你拍的出镜口播
  assets/ui/                            # 产品截帧 / 真 UI
  assets/raw/                           # 其它原始录屏（手机等）
  index.html                            # 上层 composition（Agent）
  output/draft.mp4                      # 渲染成片（也在本期内）
\`\`\`

## 你

1. 改 BRIEF / SCRIPT  
2. 拍视频 → \`assets/talking/\`、\`assets/raw/\`、\`assets/ui/\`  
3. 跟 Agent 说「素材好了 / 合成」

## Agent

改 \`index.html\` → \`npm run preview -- $SLUG\` → \`npm run render -- $SLUG\`  
成片落在 **本文件夹** \`output/draft.mp4\`。
EOF

cat > "$DEST/SCRIPT.md" << EOF
# $TITLE — 口播 / 分镜

时长见 BRIEF.md。

| 时间 | 底层 | 上层 | 旁白 | 素材 |
|------|------|------|------|------|
| 0–Ns | talking | 标题 | … | assets/talking/talk.mp4 |

口播底轨：\`assets/talking/talk.mp4\`  
产品静帧：\`assets/ui/\`  
其它录屏：\`assets/raw/\`
EOF

cat > "$DEST/RECORDING.md" << EOF
# 拍摄清单 · $TITLE

全部放进本文件夹，不要散落到别处。

| 放哪 | 拍什么 |
|------|--------|
| \`assets/talking/talk.mp4\` | 出镜口播（主轨） |
| \`assets/ui/real-*.png\` | 产品窗截图 |
| \`assets/raw/*.mp4\` | 手机录屏 / 补充镜头 |

拍完跟 Agent 说：素材好了 / 合成。
EOF

cat > "$DEST/CAPTURE.md" << EOF
# Capture · $TITLE

\`\`\`bash
# 桌面静帧 → 本集 assets/ui/
./scripts/capture-window.sh $SLUG real-hero
\`\`\`

口播 → \`assets/talking/\` · 其它 → \`assets/raw/\` · 成片 → \`output/draft.mp4\`
EOF

cat > "$DEST/meta.json" << EOF
{
  "name": "$SLUG",
  "title": "$TITLE",
  "duration": 48,
  "width": 1920,
  "height": 1080,
  "language": "zh-CN",
  "episodeFolder": "demos/$SLUG"
}
EOF

cat > "$DEST/package.json" << EOF
{
  "name": "$SLUG",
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

echo "Created episode folder: $DEST"
echo "All materials for this video go inside this folder."
echo "  talk  → assets/talking/"
echo "  UI    → assets/ui/"
echo "  raw   → assets/raw/"
echo "  mp4   → output/draft.mp4 (after render)"
