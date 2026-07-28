# NeoX UI Capture（保玻璃 / backdrop-filter）

## 怎么开 Screen Recording（macOS）

系统设置 → **隐私与安全性** → **屏幕录制**（Screen Recording），打开：

1. **Terminal**（或你跑 `WindowRecorder` / `screencapture` 的终端）
2. **Cursor**（若从 Cursor Agent / 内置终端跑录屏）
3. 可选：**WindowRecorder** 若以独立 app 签名运行

打开后**退出并重开**对应 App，再跑：

```bash
# 交互选窗
screencapture -w -o demos/00-neox-byok/assets/ui/providers.png

# 或 NeoX scratchpad WindowRecorder
./WindowRecorder --owner Neox --out /tmp/neox.mov --seconds 1
```

若报 `SCStreamError Code=-3801` / `user declined TCC`，就是没授权或授权后没重启。

## 问题

用 **CDP `Page.captureScreenshot` / CDP 录屏** 时，`backdrop-filter` 常失效。
CDP 只适合**导航 UI + 量坐标**；真玻璃静帧用系统截窗 / WindowRecorder。

## 高亮框怎么对准

框必须是 **截图层（`.shot-stage`）的子元素**，百分比来自 CDP `getBoundingClientRect` /
窗口宽高（见 `assets/ui/hotspots.json`）。Ken Burns 只 transform stage，框才会跟着按钮走。
猜像素 + 框和截图分家 = 一定偏。

## 本 demo 资产

| 路径 | 用途 |
|------|------|
| `assets/ui/real-hero-*.png` | Agent 主界面 |
| `assets/ui/real-providers-*.png` | Providers / Add Provider |
| `assets/ui/hotspots.json` | 实测按钮百分比 |
| `assets/logos/*` | 服务商 logo |

**禁止**：CSS 手绘 Settings 当产品主画面。
