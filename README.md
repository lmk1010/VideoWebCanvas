# VideoWebCanvas

用 HTML / Web 做视频画面：表格、柱状图、动效、叠层字幕——先当「可预览的幻灯片」，再渲染成图或 MP4。

目标不是替代完整 NLE，而是把剪辑软件里最痛苦的那部分（动态表格、数据图、对比卡、信息叠层）改成代码可控、可复用、可批量生成。

## Why

- 剪辑时间轴里改表格/动画成本高
- 口播/教程需要大量结构化画面（对比表、柱状图、截图框）
- Agent 更擅长写 HTML/CSS/动画，不擅长点剪辑 UI

## Direction

参考 [HyperFrames](https://github.com/heygen-com/hyperframes) 的主路径：

1. **Author**：HTML composition（`data-start` / `data-duration` + seekable 动画）
2. **Preview**：浏览器实时预览
3. **Render**：Headless Chrome 逐帧 seek → 截帧 → FFmpeg 编码 MP4

本地参考源码：`../_refs/hyperframes`

## Status

脚手架阶段。后续计划：

- [ ] 场景模板（表格揭示、对比卡、柱状图、截图叠层）
- [ ] 预览页 + 导出静帧 / MP4
- [ ] 与口播稿 / 时间轴对齐的 scene JSON

## Quick links

- HyperFrames docs: https://hyperframes.heygen.com/introduction
- Catalog (charts etc.): https://hyperframes.heygen.com/catalog/blocks/data-chart
