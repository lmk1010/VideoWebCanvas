# 第 1 期录制清单（重启后拍）

目录：`demos/01-easyaiconfig-codex-remote/`

## 开拍前

1. 电脑：EasyAIConfig 桌面端开着，Codex / app-server 快速通道可用  
2. 手机：安卓 EasyAIConfig 已连同一台电脑，能进 Codex Timeline  
3. 系统设置 → 屏幕录制：勾 **Terminal / Cursor / QuickTime**（按你实际用的）  
4. 敏感信息：API Key、路径、账号先打码或换演示账号  

## A. 出镜口播（必拍）

| 文件 | 怎么拍 | 备注 |
|------|--------|------|
| `assets/talking/talk.mp4` | 横屏 1920×1080 或 4K 裁 16:9；读 `SCRIPT.md` 全文 | 一次过或分段，后期可裁 |

建议机位：胸上、光线稳；后面可虚化，上层会叠 UI。

## B. 产品实拍（优先）

用本机截窗或手机录屏，落到 `assets/ui/`：

```bash
# 桌面窗（点选 EasyAIConfig）
cd /Users/liumingkang/AI/MK/VideoWebCanvas
./scripts/capture-window.sh 01-easyaiconfig-codex-remote real-desktop-home
./scripts/capture-window.sh 01-easyaiconfig-codex-remote real-desktop-session
```

| 文件名 | 拍什么 | 时长建议 |
|--------|--------|----------|
| `real-desktop-home.png` | EasyAIConfig 主界面 / 已连接 | 静帧 |
| `real-desktop-session.png` | 电脑侧会话或 app-server 相关状态 | 静帧 |
| `real-phone-timeline.mp4` | 手机 Timeline：发一句 → 流式出来 → 审批/工具若有 | 8–15s |
| `real-phone-timeline-1.png` | Timeline 有消息的一帧（封面用） | 静帧 |
| `real-phone-connect.png` | 手机连上电脑的状态页 | 静帧 |

手机可用系统录屏，再拷进 `assets/ui/`。

## C. 可选加强

| 文件 | 内容 |
|------|------|
| `real-appserver-terminal.png` | 终端里 `codex app-server` 或桥日志（打码） |
| `real-approve.png` | 手机上审批一步（若有） |

## D. 本片用 HTML 做、不必实拍

- 开场标题「还可以这样远程使用 Codex？」  
- 三列对比：Hook / 终端镜像 / App Server  
- 架构：手机 ← SSE ← EasyAIConfig ← stdio JSON-RPC ← app-server  
- 片尾开源 CTA  

## 拍完后

```bash
# 素材进目录后
npm run preview -- easyaiconfig-codex-remote
# Agent 叠分镜 / 对比卡后再
npm run render -- easyaiconfig-codex-remote
```

## 检查

- [ ] talk.mp4 在  
- [ ] 至少 1 张桌面 + 1 段/张手机 Timeline  
- [ ] 口播没说成 WebSocket  
- [ ] Key / 隐私已打码  
