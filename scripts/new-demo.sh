#!/usr/bin/env bash
# Scaffold a new VideoWebCanvas demo from the neox-byok pipeline template.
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

SRC="$ROOT/demos/neox-byok"
if [[ ! -d "$SRC" ]]; then
  echo "Template missing: $SRC"
  exit 1
fi

mkdir -p "$DEST/assets/ui" "$DEST/assets/talking" "$DEST/assets/logos"
# Minimal composition shell (not a full copy of BYOK story)
cp "$ROOT/templates/briefs/BRIEF.template.md" "$DEST/BRIEF.md"
# Replace slug placeholder in brief
if [[ "$(uname)" == Darwin ]]; then
  sed -i '' "s/<slug>/$SLUG/g" "$DEST/BRIEF.md"
else
  sed -i "s/<slug>/$SLUG/g" "$DEST/BRIEF.md"
fi

cat > "$DEST/SCRIPT.md" << EOF
# $TITLE — 口播 / 分镜

时长目标见 BRIEF.md。

| 时间 | 底层 | 上层素材 | 旁白 | 信息点 |
|------|------|----------|------|--------|
| 0–Ns | talking / UI | 标题卡 | … | … |

## 口播底轨

把说话视频放到 \`assets/talking/talk.mp4\`（可选），上层 HTML 叠图表 / 真 UI / 字幕。
EOF

cat > "$DEST/CAPTURE.md" << 'EOF'
# Capture

1. Screen Recording：系统设置 → 隐私与安全性 → 屏幕录制 → Terminal + Cursor
2. 静帧：`../../scripts/capture-window.sh <demo-slug> <asset-name>`
3. Hotspots：`../../scripts/measure-hotspots.mjs`（需产品 CDP）
4. 口播底轨：自行拍摄 → `assets/talking/talk.mp4`
EOF

cat > "$DEST/meta.json" << EOF
{
  "name": "$SLUG",
  "title": "$TITLE",
  "duration": 48,
  "width": 1920,
  "height": 1080,
  "language": "zh-CN"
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
# inject title
if [[ "$(uname)" == Darwin ]]; then
  sed -i '' "s/__TITLE__/$TITLE/g" "$DEST/index.html"
else
  sed -i "s/__TITLE__/$TITLE/g" "$DEST/index.html"
fi

# placeholder keepdirs
touch "$DEST/assets/ui/.gitkeep" "$DEST/assets/talking/.gitkeep"

echo "Created $DEST"
echo "Next:"
echo "  1. Edit demos/$SLUG/BRIEF.md + SCRIPT.md"
echo "  2. Drop talking-head → demos/$SLUG/assets/talking/talk.mp4 (optional)"
echo "  3. Capture UI → ./scripts/capture-window.sh $SLUG real-hero"
echo "  4. npm run preview -- $SLUG"
echo "  5. npm run render -- $SLUG"
