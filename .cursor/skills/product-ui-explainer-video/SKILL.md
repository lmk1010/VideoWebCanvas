---
name: product-ui-explainer-video
description: >-
  Build HyperFrames product-UI explainer videos in VideoWebCanvas: real app
  screenshots (not CSS fakes), CDP-measured hotspots that ride Ken Burns,
  seekable GSAP scenes, chart overlays with true-scale data, SCRIPT/BRIEF
  driven copy. Use when making NeoX/EasyAIConfig/product walkthrough shorts,
  BYOK/settings explainers, demos/* videos, or when the user asks to optimize
  / iterate / new-script a UI explainer MP4.
---

# Product UI Explainer Video (VideoWebCanvas)

## When this applies

User wants a **短视频画面**：产品真 UI + 旁白信息点 + 图表讲解。  
内容可变（文案 / 产品 / 镜头），**流水线不变**。

**Agent 博主默认协作（已固化）**：用户先拍 `assets/talking/talk.mp4`（+ 可选产品截帧），再说「素材好了 / 合成」→ Agent 写 HTML 上层并 `preview`/`render`。详见 `docs/PIPELINE.md`。

**Agent 博主画面模型**：底层可选出镜说话视频，上层 HTML 叠真 UI / 图表 / 字幕 / 高亮。用户负责文案与出镜；Agent 负责截帧整理、hotspot、图表、镜头切换。

## Non-negotiables

1. **真 UI**：产品主画面必须是真实截帧 / ScreenCaptureKit 抽帧。禁止 CSS 仿 Settings / Providers 当主视觉。
2. **CDP 只导航 + 量坐标**；玻璃 UI 静帧用系统截窗 / WindowRecorder（见 `CAPTURE` 规范）。
3. **高亮框是截图层子元素**（`.shot-stage` 内 `.hot`），百分比来自 `getBoundingClientRect` → `hotspots.json`。禁止猜像素且框与截图分家。
4. **动画可 seek**：GSAP `paused` timeline → `window.__timelines.main`；禁止墙钟驱动。
5. **每镜有信息量**：推进 / callout / chips / 双拍焦点；禁止单图干等。
6. **图表可 HTML**，但数字必须来自真数据；比例用固定刻度（如延迟 `width% = ms/500`）。

## New video checklist

```bash
npm run new -- <slug> "标题"   # → demos/<slug>/ 一期一文件夹
```

**一期一个文件夹**：文案、`assets/talking|ui|raw`、`index.html`、`output/draft.mp4` 全在 `demos/<slug>/`。

Then track:

```
- [ ] BRIEF.md + SCRIPT.md
- [ ] assets/talking/talk.mp4（用户拍，放本期内）
- [ ] assets/ui/ + assets/raw/（截帧/录屏，放本期内）
- [ ] index.html 上层
- [ ] npm run preview -- <slug>
- [ ] npm run render -- <slug>  → demos/<slug>/output/draft.mp4
```

## Content vs pipeline

| 可变（每片） | 固化（工程） |
|-------------|-------------|
| `BRIEF.md` 选题 / 受众 / 时长 | 本 skill + `.cursor/rules` |
| `SCRIPT.md` 旁白与镜头表 | `docs/ARCHITECTURE.md` |
| `assets/ui/*` 截帧 | `.shot-stage` / `.hot` 模式 |
| `hotspots.json` 坐标 | CAPTURE：Screen Recording / 勿 CDP 录玻璃 |
| 图表数字与标注文案 | GSAP seek + HyperFrames render |

**新片**：复制 `demos/00-neox-byok` 或 `hyperframes init`，换 BRIEF/SCRIPT/截帧/hotspots，不要重发明结构。

## Capture (glass-safe)

1. macOS：**系统设置 → 隐私与安全性 → 屏幕录制** → 勾 Terminal + Cursor，重启 App。
2. 驱动 UI：CDP `connectOverCDP`（NeoX 常用 `41888`）。
3. 出帧：`screencapture -w` / WindowRecorder；CDP screenshot 仅作结构参考。
4. 量框：对按钮 `getBoundingClientRect`，存 `%` 到 `assets/ui/hotspots.json`。
5. 截图展示：`background-size: 100% 100%`，使 `%` 与窗对齐；Ken Burns 只 transform `.shot-stage`。

## Scene pattern

```html
<div class="clip scene" data-start="…" data-duration="…" data-track-index="…">
  <div class="shot-stage" id="sN-stage">
    <div class="shot-bg" style="background-image:url('assets/ui/real-….png')"></div>
    <div class="hot" style="left:…%;top:…%;width:…%;height:…%"></div>
  </div>
  <!-- callouts / chips / captions outside or over stage -->
</div>
```

## Iterate / optimize

用户说「优化 / 信息量不够 / 框不准 / 柱图比例」时：

1. 先对 `SCRIPT.md` 逐镜列「这一镜观众要带走什么」——缺则加 callout/chip/双拍。
2. 框偏 → 重跑 CDP 量坐标，更新 `hotspots.json`，确认 `.hot` 在 stage 内。
3. 图表 → 核刻度与公式，禁止「最高柱拉满乱估」。
4. 改完：`preview-local` scrub → `npx hyperframes@… render`。

## Reference demo

`demos/00-neox-byok/` — BYOK 48s 样板。  
详规：[reference.md](reference.md) · Brief 模板：`templates/briefs/BRIEF.template.md`
