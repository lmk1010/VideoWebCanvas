# 第 1 期 · 还可以这样远程使用 Codex？惊呆了

口播定稿（可按镜头微调时长）。总长约 **50–55s**。

---

## 全文旁白

这几天一直在琢磨怎么远程用 Codex。也看了不少开源方案，比如 Orca：有的走 Hook 拦状态，有的把整段终端直接镜像过去。终端显示稳，Hook 反馈也快，产品上都挺成熟。

后来翻 Codex 源码发现：它本身就支持 App Server 启动——不拉 TUI，把 Codex Core 暴露成长期进程，外面用双向 JSON-RPC 驱动。于是我直接接到 EasyAIConfig 里，做了个安卓端：手机远程在电脑上拉起 Codex 后端，本机跑 agent，手机走结构化 Timeline。灵活度最高，体感也接近原版 Codex。

和主流方案比一下就清楚了：

- Hook 拦截：状态快，但拿不到完整对话协议面  
- 整段终端搬运：显示最稳，前端基本绑死在 TUI 上  
- App Server：事件是结构化的，速度和协议深度跟官方客户端同一层；Timeline 前端你可以自己做，审批、消息、用量都能按产品来排，同时还是原汁原味的 Codex 运行时  

通信上我们是：电脑侧 `codex app-server` 走 stdio 上的 JSON-RPC，手机侧经 EasyAIConfig 用 HTTP + SSE 收事件流——不刮 ANSI，所以又快又干净。

想研究的直接看代码，完全开源。

---

## 分镜表（上层素材）

| 时间 | 底层 | 上层 | 旁白要点 | 素材文件 |
|------|------|------|----------|----------|
| 0–4s | talk | 大标题卡 | 钩子：远程 Codex？还能这样 | （HTML） |
| 4–12s | talk | Orca / 竞品意象或文字卡 | Hook vs 终端镜像 | `ref-orca-note` 可选 |
| 12–22s | talk | 架构简图：App Server + JSON-RPC | 翻源码发现官方能力 | `diagram-app-server` HTML |
| 22–32s | talk | **真机 Timeline** + 桌面窗 | EasyAIConfig 安卓接上 | `real-phone-*` `real-desktop-*` |
| 32–42s | talk | **三列对比卡** 依次高亮 | Hook / 终端 / App Server | HTML chart |
| 42–50s | talk | 通信链路：stdio → HTTP+SSE | 不刮 ANSI | `diagram-sse` HTML |
| 50–55s | talk | Logo / GitHub / 开源 CTA | 看代码，完全开源 | HTML outro |

## 口播对齐字幕（底栏）

- 0–4：远程 Codex · 换条路  
- 4–12：Hook 快 · 终端稳 · 都成熟  
- 12–22：官方 App Server · JSON-RPC  
- 22–32：EasyAIConfig · 手机 Timeline  
- 32–42：三种方案 · 一眼看清  
- 42–50：stdio + HTTP/SSE · 不刮屏  
- 50–55：开源 · 代码里见  

## 易错口径

| 别说 | 要说 |
|------|------|
| WebSocket 推事件 | HTTP + SSE |
| 我们 fork 了 Codex | 接官方 `codex app-server` |
| 比 Orca 全面碾压 | 路线不同：结构化协议 vs TUI/Hook |
