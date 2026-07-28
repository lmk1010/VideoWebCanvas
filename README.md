# VideoWebCanvas · MK

**MK** 的短视频画面产线：用 HTML 做可预览、可 seek 的「上层素材」，再渲染成 MP4。

适合 **Agent 博主**——你写文案、拍出镜说话；仓库负责真产品 UI、图表、字幕与镜头切换，叠在口播底轨之上。

```
┌──────────────────────────────┐
│  上层：真 UI / 图表 / 字幕 / 高亮   │  ← 本仓库（HyperFrames composition）
├──────────────────────────────┤
│  底层：你说话的视频（可选）         │  ← assets/talking/talk.mp4
└──────────────────────────────┘
```

## 为什么要这个仓库

剪辑时间轴里堆表格、柱状图、设置页讲解又慢又难改。这里把画面写成 **Web composition**：

- 一镜一改、可拖时间轴预览
- 真截帧 + 跟镜头走的高亮框（不是 CSS 假界面）
- 文案 / BRIEF 换掉就能开下一期
- Agent 按 skill 配图与叠层，人只盯内容和出镜

## 快速开始

```bash
git clone git@github.com:lmk1010/VideoWebCanvas.git
cd VideoWebCanvas

# 新开一期
npm run new -- my-topic "本期标题"

# 你：写 demos/my-topic/BRIEF.md、SCRIPT.md
# 你：拍摄 → demos/my-topic/assets/talking/talk.mp4

# 配一张产品窗截图（点选窗口）
npm run capture -- my-topic real-hero

# 预览 / 出片
npm run preview -- my-topic   # http://127.0.0.1:8765/preview-local.html
npm run render -- my-topic    # → output/my-topic-draft.mp4
```

稳定流程详见 [docs/PIPELINE.md](./docs/PIPELINE.md)。

## 目录

```
VideoWebCanvas/
  demos/<slug>/                 # 每一期一个片子
    BRIEF.md / SCRIPT.md        # 文案与分镜（你来写）
    assets/talking/             # 出镜口播底轨
    assets/ui/                  # 真 UI 截帧 + hotspots.json
  scripts/                      # new / capture / measure / preview / render
  templates/                    # Brief 模板 + demo 壳
  .cursor/skills/               # Agent 出片说明书
  .cursor/rules/                # 改 demo 时的硬约束
  docs/                         # 架构与产线
  output/                       # 渲染产物（不入库）
```

| 可变（每期） | 固化（工程） |
|-------------|-------------|
| 文案、旁白、选题 | `scripts/*` 命令 |
| 说话视频、截帧 | skill + rule |
| 图表数字与标注 | `.shot-stage` / `.hot` 结构 |

## Demo

| Demo | 说明 |
|------|------|
| [neox-byok](./demos/neox-byok) | NeoX「如何配置 BYOK」样板 · ~48s · 真 Providers 截帧 + 延迟条 |
| [easyaiconfig-codex-remote](./demos/easyaiconfig-codex-remote) | **第 1 期** · 远程 Codex / App Server · EasyAIConfig · 录制中 |

```bash
npm run preview -- neox-byok
npm run render -- neox-byok
```

## 设计原则（摘）

1. **产品主画面用真截帧**，禁止 CSS 仿 Settings / Providers 当 hero。
2. **高亮框是截图层的子元素**，百分比来自实测坐标，跟 Ken Burns 一起走。
3. **动画必须可 seek**（GSAP paused timeline → `window.__timelines.main`）。
4. **玻璃 UI 用系统截窗 / ScreenCaptureKit**；CDP 只导航和量框，不拿来录玻璃 hero。

## Acknowledgments

本项目的渲染思路与工程骨架，**感谢并参考了** HeyGen 开源的 [**HyperFrames**](https://github.com/heygen-com/hyperframes)：

> HTML composition + seekable GSAP → Headless Chrome 逐帧 → FFmpeg 成片。

VideoWebCanvas 在此之上聚焦 **MK 的内容产线**：口播底轨、真 UI 资产、hotspot、Brief/Script，以及可重复的 `npm run new|preview|render`。  
HyperFrames 仍是推荐的预览 / lint / render 引擎（当前样板钉在 `hyperframes@0.7.76`）。

若你在用 HyperFrames，请一并支持上游：https://github.com/heygen-com/hyperframes

## License / 归属

Maintained by **MK**（[@lmk1010](https://github.com/lmk1010)）.  
HyperFrames © HeyGen — 见其仓库许可证。
