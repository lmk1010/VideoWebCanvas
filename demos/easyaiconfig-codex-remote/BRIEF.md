# BRIEF — easyaiconfig-codex-remote

## 一句话

还可以这样远程用 Codex：EasyAIConfig 接官方 App Server，手机 Timeline，不是刮终端。

## 受众 / 平台

- 受众：玩 Codex / Agent / 想手机遥控电脑干活的人
- 平台：抖音 / 视频号 / 小红书（技术向，略带「惊呆了」钩子）
- 时长目标：45–60s（可剪到 45）

## 必讲信息点（按口播）

1. 远程用 Codex 的主流路：Hook 拦状态 vs 整段终端镜像（Orca 等）
2. Codex 自带 **App Server**：不拉 TUI，Core 长期进程 + JSON-RPC
3. EasyAIConfig 安卓：电脑跑 agent，手机结构化 Timeline
4. 三方对比：Hook / 终端搬运 / App Server
5. 通信：本机 `codex app-server` stdio JSON-RPC → EasyAIConfig → 手机 HTTP + SSE（不刮 ANSI）
6. 开源，欢迎看代码

## 真 UI / 录制必拍清单

| 资产名 | 画面 | 备注 |
|--------|------|------|
| real-phone-timeline.png / .mov | 安卓 EasyAIConfig Timeline | 优先真机录一小段 |
| real-desktop-easyaiconfig.png | 桌面 EasyAIConfig 已连 / 会话 | |
| real-app-server-log.png | 电脑侧启动 app-server / 桥日志（可选） | 可打码 |
| real-compare-card.png | 可后期 HTML 三列对比，不必实拍 | |
| talk.mp4 | 你出镜说话底轨 | `assets/talking/` |

## 图表 / 数据

| 块 | 内容 |
|----|------|
| 三列对比 | Hook / 终端镜像 / App Server |
| 架构箭头 | 手机 ←SSE/HTTP← EasyAIConfig ←stdio JSON-RPC← app-server |

## 旁白语气

口语、带一点「我踩过坑」；技术点说清，不装深奥。钩子可以用「惊呆了」，正文别全程标题党。

## 口播底轨（Agent 博主）

- [ ] 重启后拍 `assets/talking/talk.mp4`
- [ ] 上层：真机 Timeline + 桌面 EasyAIConfig + 对比卡 / 架构图
- [ ] 配音以出镜为准

## 禁用

- [x] 不要说成 WebSocket（是 HTTP + SSE）
- [x] 不要暗示「我们改了 Codex 内核」——是接官方 App Server
- [x] 高亮框跟截图层；假终端 ANSI 刮屏画面别当主角

## 参考

- 代码：`codex-config-ui` → `src-tauri/src/codex_app_server.rs`
- 产线：`docs/PIPELINE.md` · 样板：`demos/neox-byok`
