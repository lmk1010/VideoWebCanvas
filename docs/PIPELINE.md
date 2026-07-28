# 稳定出片流水线（Agent 博主）

目标：**你写文案 + 拍说话底轨** → Agent / 脚本配图与上层素材 → 快速出 MP4。

## 画面模型

```
┌─────────────────────────────┐
│  上层：真 UI / 图表 / 字幕 / 高亮框  │  ← HyperFrames HTML（本仓库）
├─────────────────────────────┤
│  底层：你说话的视频（可选）          │  ← assets/talking/talk.mp4
└─────────────────────────────┘
```

配音可以：
1. 口播轨在 `talk.mp4` 里（推荐，你出镜）
2. 或后期在剪辑软件叠旁白；本仓库先出**画面轨**

## 一键命令（仓库根目录）

```bash
# 新建一片
npm run new -- my-topic "标题"

# 填完 BRIEF.md / SCRIPT.md 后：
./scripts/capture-window.sh my-topic real-hero   # 点选产品窗截帧
# （可选）CDP 量按钮框
node scripts/measure-hotspots.mjs --slug my-topic

# 预览 / 渲染
npm run preview -- my-topic          # http://127.0.0.1:8765/preview-local.html
npm run render -- my-topic           # → output/my-topic-draft.mp4
```

## 你的日常顺序

1. **文案**：写 `demos/<slug>/BRIEF.md` + `SCRIPT.md`（旁白、分镜、信息点）
2. **拍摄**：说话视频 → `assets/talking/talk.mp4`
3. **配图**：系统截窗 / 已有素材 → `assets/ui/real-*.png`
4. **Agent**：按 skill 叠高亮、图表、切换镜头
5. **你**：预览 → 渲染 → 剪辑软件里可再调音画

## 固化资产

| 路径 | 角色 |
|------|------|
| `.cursor/skills/product-ui-explainer-video/` | Agent 怎么做 |
| `.cursor/rules/videowebcanvas-demo.mdc` | 改 demo 硬约束 |
| `scripts/*` | 可重复命令 |
| `templates/briefs/` + `templates/demo-shell/` | 新片骨架 |

持续优化：改 skill / 脚本 / 样板 `demos/neox-byok`，新片自动受益。
