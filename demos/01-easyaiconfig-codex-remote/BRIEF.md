# BRIEF — easyaiconfig-codex-remote

## 一句话

给爱折腾的人摊开远程 Codex 地图：推 Orca（终端/编排），也推 EasyAIConfig（App Server Timeline），讲清差在哪。

## 核心价值

1. **知道有远程这件事**  
2. **Orca 真心推**（TUI、worktree、手机遥控台）  
3. **EasyAIConfig 差异化**：官方 app-server → 结构化 Timeline / 审批按钮 / HTTP+SSE（Orca 主路径不做这套）  
4. 双选并存，不踩一捧一  

## 源码级差异（画面/口播）

| EasyAIConfig 有、Orca 主路径没有 | Orca 强、EasyAIConfig 弱 |
|----------------------------------|---------------------------|
| 手机主对话 = app-server Timeline | 并行 worktree 多 Agent IDE |
| 审批 = 产品 UI → JSON-RPC | 真 TUI 终端体验拉满 |
| 手机事件 = HTTP + SSE（不刮 ANSI） | 手机 = WS 终端镜像 + hooks |
| 会话级 CODEX_HOME 配置中心向 | 任意 CLI Agent 统一编排 |

## 受众 / 时长

爱折腾 Codex 的人 · 约 55–60s  

## 口播语气

同担、推荐向；夸 Orca 具体；讲自己差异用「路线」，不用「吊打」。
