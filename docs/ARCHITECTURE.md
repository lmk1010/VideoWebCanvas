# Architecture

## Goal

把短视频里「结构化画面」从剪辑时间轴挪到 Web：

- 表格 / 对比卡 / 柱状图 / 产品 UI Mock / 大标题
- Agent 可写、可改、可批量出片
- 剪辑软件只负责口播轨与成片拼装

## Pipeline

```
口播稿 / scene JSON
        │
        ▼
HTML composition (data-start / data-duration + GSAP seek timeline)
        │
        ├─ npm run dev     → 浏览器预览
        └─ npm run render  → Chrome beginFrame → FFmpeg → MP4
```

## Rules

1. **动画必须可 seek**：禁止依赖墙钟 `Date.now()` / 裸 `requestAnimationFrame` 驱动最终态。
2. **一 demo 一目录**：`demos/<slug>/`，内含 `index.html` + `package.json`。
3. **画面与口播分离**：`BRIEF.md` 选题；`SCRIPT.md` 旁白分镜；画面字幕对齐，不强绑 TTS。
4. **先模板后引擎**：渲染内核用 HyperFrames，本仓库专注场景资产与品牌模板。
5. **产品 UI 讲解类**：真截帧 + `.shot-stage` 内 hotspots；流程见 `.cursor/skills/product-ui-explainer-video/`。

## Demo scene pattern

每个镜头一个 `.clip`：

```html
<div class="clip scene" data-start="0" data-duration="4" data-track-index="1">
  ...
</div>
```

主时间轴：

```js
window.__timelines = window.__timelines || {};
const tl = gsap.timeline({ paused: true });
// tl.from(..., absoluteTime)
window.__timelines["main"] = tl;
```
