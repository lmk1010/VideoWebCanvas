# 稳定出片流水线（Agent 博主）

## 铁律

1. **一期一个文件夹**  
2. **文件夹带序号**：`demos/NN-slug/`（`01` `02`…一眼能数有多少期）  
3. 总表：[`demos/EPISODES.md`](../demos/EPISODES.md) · `npm run episodes`

```
demos/
  EPISODES.md
  00-neox-byok/                    # 样板（不计入正式期数也可）
  01-easyaiconfig-codex-remote/    # 第 1 期
  02-.../                          # 第 2 期（new 自动 +1）
```

每期内：

```
NN-slug/
  BRIEF.md / SCRIPT.md
  assets/talking|ui|raw/
  index.html
  output/draft.mp4
```

## 协作

你先拍素材进 `demos/NN-slug/assets/` → 说「素材好了」→ Agent 叠 HTML → `output/draft.mp4`

```bash
npm run new -- my-topic "标题"     # → demos/02-my-topic/
npm run preview -- 01-...          # 或裸 slug，脚本会解析
npm run render -- 01-...
npm run episodes                   # 列出所有期
```
