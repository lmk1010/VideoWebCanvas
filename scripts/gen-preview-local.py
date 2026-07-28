#!/usr/bin/env python3
"""Write preview-local.html with a scrubber from demos/<slug>/index.html."""
from __future__ import annotations
import json
import re
import sys
from pathlib import Path

def main() -> None:
    demo = Path(sys.argv[1] if len(sys.argv) > 1 else ".")
    index = demo / "index.html"
    html = index.read_text(encoding="utf-8")
    duration = 48.0
    meta = demo / "meta.json"
    if meta.exists():
        try:
            duration = float(json.loads(meta.read_text()).get("duration") or 48)
        except Exception:
            pass
    m = re.search(r'data-duration="([\d.]+)"', html)
    if m and 'data-composition-id="main"' in html[: m.start() + 80]:
        # prefer root composition duration if present near start
        pass
    m2 = re.search(
        r'id="root"[^>]*data-duration="([\d.]+)"', html
    ) or re.search(r'data-composition-id="main"[^>]*data-duration="([\d.]+)"', html)
    if m2:
        duration = float(m2.group(1))

    scrub = f'''
<style id="local-scrub-style">
  #local-scrub{{position:fixed;left:16px;right:16px;bottom:16px;z-index:9999;display:flex;gap:12px;align-items:center;
    padding:10px 14px;border-radius:12px;background:rgba(15,23,42,.92);color:#fff;font:14px/1.2 system-ui;box-shadow:0 10px 40px rgba(0,0,0,.4)}}
  #local-scrub input{{flex:1}}
  #local-scrub button{{border:0;border-radius:8px;padding:8px 14px;background:#2dd4bf;color:#042f2e;font-weight:700;cursor:pointer}}
</style>
<div id="local-scrub">
  <button type="button" id="ls-play">Play</button>
  <input id="ls-range" type="range" min="0" max="{duration}" step="0.05" value="0.2"/>
  <span id="ls-time">0.20s</span>
</div>
<script>
(() => {{
  const DURATION = {duration};
  const tl = () => window.__timelines && window.__timelines.main;
  const range = document.getElementById('ls-range');
  const time = document.getElementById('ls-time');
  const btn = document.getElementById('ls-play');
  let playing = false;
  const gateScenes = (t) => {{
    document.querySelectorAll('.clip.scene').forEach((el) => {{
      const start = Number(el.getAttribute('data-start') || 0);
      const dur = Number(el.getAttribute('data-duration') || 0);
      const on = t >= start && t < start + dur - 1e-6;
      el.style.opacity = on ? '1' : '0';
      el.style.visibility = on ? 'visible' : 'hidden';
      el.style.pointerEvents = on ? 'auto' : 'none';
    }});
  }};
  const seek = (t) => {{
    t = Number(t);
    const timeline = tl();
    if (timeline) {{ timeline.pause(); timeline.time(t); }}
    gateScenes(t);
    time.textContent = t.toFixed(2) + 's';
  }};
  range.addEventListener('input', () => {{ playing=false; btn.textContent='Play'; seek(range.value); }});
  btn.addEventListener('click', () => {{
    playing = !playing;
    btn.textContent = playing ? 'Pause' : 'Play';
    if (!playing) return;
    let last = performance.now();
    const tick = (now) => {{
      if (!playing) return;
      const dt = (now - last) / 1000;
      last = now;
      let t = Number(range.value) + dt;
      if (t >= DURATION) {{ t = DURATION; playing=false; btn.textContent='Play'; }}
      range.value = t;
      seek(t);
      if (playing) requestAnimationFrame(tick);
    }};
    requestAnimationFrame(tick);
  }});
  setTimeout(() => seek(0.2), 80);
}})();
</script>
'''
    out = demo / "preview-local.html"
    if "</body>" not in html:
        raise SystemExit("index.html has no </body>")
    out.write_text(html.replace("</body>", scrub + "\n</body>"), encoding="utf-8")
    print(f"wrote {out} (duration={duration}s)")

if __name__ == "__main__":
    main()
