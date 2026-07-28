# 第 1 期 · 还可以这样远程使用 Codex？惊呆了

作者：刘明康 · MK  
定位：给爱折腾的人摊开远程地图；**Orca / EasyAIConfig 都推**，但讲清差在哪。  
总长约 **55–60s**。

源码依据（口播可点到为止，别念文件名）：
- Orca：PTY 里跑 Codex **TUI**；手机 companion = 终端 scrollback + hooks 状态（WebSocket）
- EasyAIConfig：手机快速通道 = 官方 **`codex app-server`** JSON-RPC + **HTTP/SSE** 结构化 Timeline

---

## 全文旁白（定稿）

这几天我一直在琢磨：Codex 能不能远程用得舒服一点。爱折腾的人其实挺多——人在外面，电脑在家里跑 agent。

我也认真看了开源里做得好的，比如 **Orca**。它强在哪？把 Agent 放进 git worktree，在**真终端**里跑 Codex TUI；状态靠 Hook，手机 companion 用 WebSocket 看 scrollback、跟进回复。终端稳、编排强，适合并行干活、对照结果。**你要是图稳、图多 Agent 编排，我直接推荐 Orca**，真没必要跟自己较劲。

那 Orca 手机端主要是什么体验？基本是**遥控台 + 终端镜像**——看得见、跟得上，但对话协议面还是绑在 TUI 上的：审批、工具调用，更多是往终端里回 `yes`、打字，而不是一排产品按钮。

后来翻 Codex 源码，发现官方还留了一手：**App Server**——不拉 TUI，Core 挂成长期进程，外面用双向 JSON-RPC。事件是结构化的，前端你可以自己排。

我就把这条接到 **EasyAIConfig**：电脑起 `codex app-server`，stdio 上走 JSON-RPC；手机经 **HTTP + SSE** 吃事件流，自己画 Timeline——消息、审批、用量按产品来，**不刮 ANSI**。本机还能当配置中心，按会话切 `CODEX_HOME` 多账号。

所以记一张图就够：

- **要编排、要原版终端、要并行 worktree** → 去 **Orca**  
- **要手机上的结构化 Timeline、审批做成按钮、协议层远程** → 看 **EasyAIConfig**（开源）  

不是谁取代谁。最大的价值是让爱折腾的人知道：**远程成立，而且有的选。**  
代码都开源，想拆的直接看。

---

## 对比要点（画面用 · 来自源码）

| | Orca | EasyAIConfig 快速通道 |
|--|------|----------------------|
| 驱 Codex | PTY + **TUI**（主路径） | **`app-server` JSON-RPC** |
| 手机主界面 | 终端镜像 / scrollback | **结构化 Timeline** |
| 审批 | 终端交互 / hooks 状态 | **产品 UI 按钮** 回 RPC |
| 手机传输 | WebSocket | **HTTP + SSE** |
| 强项 | 多 Agent、worktree 编排 | 协议层远程 + 配置中心 |

Orca **没做成**（或不是主路径）的几件——口播用「路线不同」说，别用「它不行」：
1. 不以 app-server Timeline 当手机主对话面  
2. 不把审批做成独立产品卡片协议  
3. 远程主路径不是「不刮 ANSI 的结构化事件流」  

EasyAIConfig **也没做成** Orca 那种：并行 worktree IDE、多 CLI Agent 统一编排——大方承认。

---

## 分镜表

| 时间 | 上层 | 旁白要点 |
|------|------|----------|
| 0–5s | 标题 | 远程还能这样 · 给爱折腾的人 |
| 5–18s | Orca 强项卡 | 推 Orca：TUI、worktree、手机遥控台 |
| 18–28s | 「差在哪」两点 | 终端镜像 vs 结构化 Timeline |
| 28–40s | EasyAIConfig 真机 | App Server · Timeline · 审批按钮 |
| 40–50s | 双推荐表 | 编排→Orca · 协议 Timeline→EasyAIConfig |
| 50–58s | 收束 | 有选项就值了 · 开源 |

## 底栏字幕

- 0–5：远程 Codex · 爱折腾的人  
- 5–18：Orca · 终端稳 · 编排强 · 推荐  
- 18–28：镜像遥控台 ≠ 协议 Timeline  
- 28–40：EasyAIConfig · App Server · SSE  
- 40–50：两条路 · 按需选  
- 50–58：知道有选项 · 就值了  

## 易错口径

| 别说 | 要说 |
|------|------|
| Orca 不能远程 / 过时 | Orca 成熟；主路径是 TUI+镜像 |
| 只有我们能远程 | 两条路都成立 |
| WebSocket（指 EasyAIConfig） | EasyAIConfig 是 HTTP + SSE；Orca 手机是 WS |
| 我们改了 Codex | 接官方 app-server |
