# 第 1 期：还可以这样远程使用 Codex？惊呆了

**一期一个文件夹**：本目录 = 这一期的全部文案、素材、HTML、成片。

```
easyaiconfig-codex-remote/
  BRIEF.md / SCRIPT.md / RECORDING.md
  assets/talking/     ← 出镜口播 talk.mp4
  assets/ui/          ← 桌面/产品截帧
  assets/raw/         ← 手机录屏等
  index.html          ← 上层 composition
  output/draft.mp4    ← 合成成片（render 后）
```

## 你现在做

1. 念 `SCRIPT.md`，拍 → `assets/talking/talk.mp4`  
2. 产品/手机素材 → `assets/ui/` 或 `assets/raw/`  
3. 跟我说：**素材好了** / **合成**

## Agent 做

叠 HTML → `npm run render -- easyaiconfig-codex-remote` → **本目录** `output/draft.mp4`
