# Product UI Explainer — Reference

## Repo layout

```
VideoWebCanvas/
  demos/<slug>/
    BRIEF.md          # 本片选题（可变）
    SCRIPT.md         # 分镜 + 旁白（可变）
    CAPTURE.md        # 本产品截帧注意事项（可继承）
    index.html        # composition
    preview-local.html
    meta.json
    assets/ui/real-*.png
    assets/ui/hotspots.json
  output/<slug>-draft.mp4
  templates/briefs/BRIEF.template.md
  docs/ARCHITECTURE.md
```

## Brief → Script → Frames

1. **BRIEF**：一句话卖点、受众、时长、必讲信息点、禁用项。
2. **SCRIPT**：逐镜 `时间 | 真图资产 | 旁白 | 画面信息点（callout/chip）`。
3. **Capture**：按 SCRIPT 资产名出 `real-*.png`；同窗尺寸下量 `hotspots.json`。
4. **Compose**：`neox-byok` 结构复制；换文案与图；图表数字写进 SCRIPT。
5. **Render**：本地 scrub 过一遍再出 MP4。

## Hotspot measurement snippet

```js
// After CDP navigate to the target screen:
const r = el.getBoundingClientRect();
const box = {
  l: (r.x / innerWidth) * 100,
  t: (r.y / innerHeight) * 100,
  wp: (r.width / innerWidth) * 100,
  hp: (r.height / innerHeight) * 100,
};
// Optional pad ~0.4–0.8% before writing hotspots.json
```

Store `win: { w, h, dpr }` in the same JSON. Re-measure if window size changes.

## Screen Recording (macOS)

Privacy & Security → Screen Recording → enable **Terminal** and **Cursor** → quit/reopen.  
`SCStreamError -3801` = TCC denied.

## Anti-patterns

| Don’t | Do |
|-------|-----|
| CSS-draw product chrome as hero | Real screenshots |
| Absolute px rings outside Ken Burns | `%` rings inside `.shot-stage` |
| CDP screencast for glass hero | SCK / screencapture stills |
| Bar heights “looks nice” | Fixed scale formula from real numbers |
| One static shot for 6s | Multi-beat zoom + callout |

## Talking-head + overlays（Agent 博主）

```html
<video class="talk-layer clip" data-start="0" data-duration="48" data-track-index="0"
  src="assets/talking/talk.mp4" muted playsinline></video>
<!-- 上层 shot-stage / charts / captions 用更高 track-index -->
```

- 视频须 `muted`；音轨可另用 `<audio>` 或剪辑软件叠。
- 口播底轨透明度 / 裁切（画中画）按片调整，勿挡关键信息点。
- 用户负责文案与出镜；Agent 负责截帧、hotspot、图表、镜头切换。

## Future content types (same skill)

- NeoX：MCP / Skills / Cloud Agent / Routing
- EasyAIConfig：Codex app-server / 多账号
- 任意桌面产品：Settings 路径讲解

换 BRIEF + 截帧 + talking 即可；命令入口固定 `npm run new|preview|render`。
