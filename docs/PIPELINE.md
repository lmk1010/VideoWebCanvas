# 稳定出片流水线（Agent 博主）

## 默认协作方式（已固化）

```
你（MK）                          Agent（本仓库）
────────                          ──────────────
1. 定选题 / 改 SCRIPT（可一起润色）
2. 拍 talk.mp4（出镜+口播）    →  放入 demos/<slug>/assets/talking/
3. 顺手截/录产品素材（可选）   →  放入 demos/<slug>/assets/ui/
4. 跟我说「素材好了 / 合成」  →  写/改 HTML 上层（图表、对比、真 UI 叠层）
                              →  preview → render → output/<slug>-draft.mp4
5. 你剪辑里可再调音画、加 BGM
```

**你先拍，我后叠 HTML 再合成。** 不要等 HTML 完美再拍口播。

## 画面模型

```
┌──────────────────────────────┐
│  上层：真 UI / 对比卡 / 字幕 / 高亮  │  ← HyperFrames HTML（Agent 做）
├──────────────────────────────┤
│  底层：你说话的视频                │  ← assets/talking/talk.mp4（你拍）
└──────────────────────────────┘
```

## 一键命令

```bash
npm run new -- my-topic "标题"           # 新片骨架
# 你拍完并拷贝素材后：
npm run preview -- my-topic              # 本地 scrub
npm run render -- my-topic               # → output/my-topic-draft.mp4
./scripts/capture-window.sh my-topic x   # 补桌面静帧
```

## 每期目录约定

```
demos/<slug>/
  BRIEF.md / SCRIPT.md     # 文案（可先润色再拍）
  RECORDING.md             # 拍摄清单
  assets/talking/talk.mp4  # 你拍（gitignore 大文件，本地放）
  assets/ui/real-*         # 你截/录
  index.html               # Agent 叠层 composition
```

## 触发词（跟 Agent 说）

| 你说 | Agent 做 |
|------|----------|
| 润色脚本 / 改口播 | 改 SCRIPT.md + 对齐分镜 |
| 素材好了 / 开始合成 | 读 talk + ui，改 HTML，preview，render |
| 只要上层 / 对比卡 | 先做 HTML 壳，talk 后补 |
| 新开一期 | `npm run new` + BRIEF/SCRIPT |

## 固化资产

| 路径 | 角色 |
|------|------|
| `.cursor/skills/product-ui-explainer-video/` | Agent 流程 |
| `.cursor/rules/videowebcanvas-demo.mdc` | 改 demo 约束 |
| `scripts/*` | new / preview / render / capture |
| `demos/neox-byok` | 真 UI + hotspot 样板 |
| `demos/easyaiconfig-codex-remote` | 第 1 期 · 双推对比样板 |
