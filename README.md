# VideoWebCanvas

HTML / Web 做短视频画面：**口播底轨（你出镜说话）+ 上层真 UI / 图表 / 字幕**，再渲染成 MP4。  
面向持续出片的 **Agent 博主** 产线。

## 快速出片

```bash
# 1) 新片
npm run new -- my-topic "本期标题"

# 2) 你：写 demos/my-topic/BRIEF.md + SCRIPT.md，拍说话视频 → assets/talking/talk.mp4

# 3) 配图（点选窗口）
npm run capture -- my-topic real-hero

# 4) 预览 / 渲染
npm run preview -- my-topic    # http://127.0.0.1:8765/preview-local.html
npm run render -- my-topic     # → output/my-topic-draft.mp4
```

完整说明：[docs/PIPELINE.md](./docs/PIPELINE.md)

## 结构

```
VideoWebCanvas/
  demos/<slug>/          # 每期一片
    BRIEF.md / SCRIPT.md
    assets/talking/      # 你的说话底轨
    assets/ui/           # 真产品截帧 + hotspots.json
  scripts/               # new / capture / measure / preview / render
  templates/             # Brief + demo-shell
  .cursor/skills/        # Agent 流程说明书
  .cursor/rules/         # 改 demo 硬约束
  output/                # MP4（gitignore）
```

**可变**：文案、截帧、口播视频。**固化**：脚本 + skill + `.shot-stage` 结构。

## Demo

| Demo | 说明 |
|------|------|
| [neox-byok](./demos/neox-byok) | NeoX BYOK 讲解样板 · ~48s |

```bash
npm run preview -- neox-byok
npm run render -- neox-byok
```

## Agent

做产品 UI 讲解 / 叠层短视频时走 skill：  
`.cursor/skills/product-ui-explainer-video/`

原理：HTML + seekable GSAP → Chrome 逐帧 → FFmpeg。参考 [HyperFrames](https://github.com/heygen-com/hyperframes)。
