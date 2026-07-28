# 稳定出片流水线（Agent 博主）

## 铁律：一期一个文件夹

每一期视频 = `demos/<slug>/` **一个目录装下全部**：

```
demos/<slug>/
  README.md                 # 本集说明
  BRIEF.md / SCRIPT.md      # 文案
  RECORDING.md / CAPTURE.md # 拍摄清单
  index.html                # 上层 HTML（Agent）
  meta.json
  assets/
    talking/talk.mp4        # 你拍的出镜口播
    ui/real-*.png           # 产品截帧
    raw/                    # 手机录屏等原始素材
    logos/
  output/
    draft.mp4               # 成片也在本期内（主产物）
```

大视频默认不进 git（太重），但**路径约定必须在本文件夹**，方便你本地和 Agent 对齐。

## 默认协作

```
你（MK）                              Agent
────────                              ─────
1. npm run new -- slug "标题"         （或已有目录）
2. 润色 SCRIPT（可一起）
3. 拍素材 → 全部丢进该 slug 的 assets/
4. 说「素材好了 / 合成」          →  改 HTML → preview → render
                                  →  demos/<slug>/output/draft.mp4
5. 剪辑里可再调
```

**你先拍，素材进本期文件夹；我再叠 HTML 并合成进同一文件夹。**

## 命令

```bash
npm run new -- my-topic "标题"      # 建本期文件夹
npm run preview -- my-topic         # 预览
npm run render -- my-topic          # → demos/my-topic/output/draft.mp4
./scripts/capture-window.sh my-topic real-hero
```

## 触发词

| 你说 | Agent 做 |
|------|----------|
| 新开一期 | `new-demo` + BRIEF/SCRIPT |
| 润色脚本 | 改该文件夹 SCRIPT.md |
| 素材好了 / 合成 | 读该文件夹 assets，改 index.html，render 到 `output/draft.mp4` |
