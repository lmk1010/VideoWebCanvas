# Capture · 第 1 期 EasyAIConfig × Codex App Server

## 原则

1. **真 UI**：手机 Timeline、桌面 EasyAIConfig 必须实拍，不要 CSS 仿安卓壳当主画面。  
2. **对比卡 / 架构图**：可用 HTML（本 composition）。  
3. **玻璃 / 桌面**：系统截窗；需要跟拍按钮时再量 hotspot。  
4. 事件通道口径：**HTTP + SSE**，不是 WebSocket。

## 命令

```bash
# 桌面静帧
./scripts/capture-window.sh 01-easyaiconfig-codex-remote real-desktop-home

# 预览 / 渲染
npm run preview -- easyaiconfig-codex-remote
npm run render -- easyaiconfig-codex-remote
```

完整拍摄顺序见 [RECORDING.md](./RECORDING.md)。

## 代码锚点（口播可提「看这里」）

- `codex-config-ui/src-tauri/src/codex_app_server.rs` — `codex app-server --listen stdio://`  
- SSE：同文件 / `remote_server.rs` 事件流  
