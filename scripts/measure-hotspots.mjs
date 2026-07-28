#!/usr/bin/env node
/**
 * Measure UI hotspots via CDP and write demos/<slug>/assets/ui/hotspots.json
 *
 * Usage:
 *   node scripts/measure-hotspots.mjs --slug neox-byok --cdp http://127.0.0.1:41888
 *
 * Optional JSON config (default: demos/<slug>/hotspot-targets.json):
 *   { "playwrightPackage": ".../playwright-core/package.json", "targets": [ { "id", "select" } ] }
 *
 * select: "css:button[title=Settings]" | "text:/Providers \\(BYOK\\)/i"
 */
import { createRequire } from "node:module";
import { mkdirSync, readFileSync, writeFileSync, existsSync } from "node:fs";
import { dirname, join, resolve } from "node:path";
import { fileURLToPath } from "node:url";

const __dirname = dirname(fileURLToPath(import.meta.url));
const ROOT = resolve(__dirname, "..");

function arg(name, fallback) {
  const i = process.argv.indexOf(`--${name}`);
  return i >= 0 ? process.argv[i + 1] : fallback;
}

const slug = arg("slug", "00-neox-byok");
const cdp = arg("cdp", "http://127.0.0.1:41888");
const demo = join(ROOT, "demos", slug);
const confPath = arg("config", join(demo, "hotspot-targets.json"));

if (!existsSync(demo)) {
  console.error("Missing demo:", demo);
  process.exit(1);
}

const defaultTargets = [
  { id: "settings", select: "css:button[title=\"Settings\"], button[aria-label=\"Settings\"]" },
  { id: "providersNav", select: "text:/Providers \\(BYOK\\)/i" },
  { id: "addProvider", select: "text:/Add Provider/i" },
];

let conf = { targets: defaultTargets };
if (existsSync(confPath)) {
  conf = { ...conf, ...JSON.parse(readFileSync(confPath, "utf8")) };
}

const pwRaw =
  conf.playwrightPackage ||
  process.env.PLAYWRIGHT_CORE_PKG ||
  join(ROOT, "../Neox/packages/neox-core/package.json");
const pwPkg = resolve(
  pwRaw.startsWith("/") ? pwRaw : resolve(demo, pwRaw)
);

if (!existsSync(pwPkg)) {
  console.error(
    "playwright-core package.json not found.\n" +
      "Set hotspot-targets.json → playwrightPackage, or PLAYWRIGHT_CORE_PKG.\n" +
      `Tried: ${pwPkg}`
  );
  process.exit(1);
}

const { chromium } = createRequire(pwPkg)("playwright-core");
const sleep = (ms) => new Promise((r) => setTimeout(r, ms));

function toPct(r, ww, wh, pad = 0.4) {
  if (!r) return null;
  const x = r.x ?? r.left;
  const y = r.y ?? r.top;
  const w = r.width ?? r.w;
  const h = r.height ?? r.h;
  return {
    l: +(((x / ww) * 100) - pad).toFixed(3),
    t: +(((y / wh) * 100) - pad).toFixed(3),
    wp: +(((w / ww) * 100) + pad * 2).toFixed(3),
    hp: +(((h / wh) * 100) + pad * 2).toFixed(3),
  };
}

async function findEl(page, select) {
  if (select.startsWith("css:")) {
    return page.locator(select.slice(4)).first();
  }
  if (select.startsWith("text:/")) {
    const body = select.slice(5); // /.../flags
    const m = body.match(/^\/(.+)\/([a-z]*)$/i);
    if (!m) throw new Error(`Bad text select: ${select}`);
    const re = new RegExp(m[1], m[2] || "i");
    const handle = await page.evaluateHandle((patternSource, flags) => {
      const re = new RegExp(patternSource, flags);
      return [...document.querySelectorAll("button, [role=button], a, div")].find((n) =>
        re.test((n.textContent || "").trim())
      ) || null;
    }, m[1], m[2] || "i");
    const el = handle.asElement();
    return el;
  }
  throw new Error(`Unknown select: ${select}`);
}

const app = await chromium.connectOverCDP(cdp);
let page;
for (const c of app.contexts()) {
  for (const p of c.pages()) {
    if (/5180|neox|localhost|127\.0\.0\.1/.test(p.url())) page = p;
  }
}
if (!page) {
  for (const c of app.contexts()) for (const p of c.pages()) console.error("page", p.url());
  console.error("No page found on", cdp);
  process.exit(1);
}

await page.evaluate(() => document.documentElement.setAttribute("data-recording", "on"));
const win = await page.evaluate(() => ({ w: innerWidth, h: innerHeight, dpr: devicePixelRatio }));
const out = { win, note: "Percentages for .hot inside .shot-stage with background-size:100% 100%", measuredAt: new Date().toISOString() };

for (const t of conf.targets || []) {
  try {
    if (t.before === "escape") {
      for (let i = 0; i < 2; i++) {
        await page.keyboard.press("Escape");
        await sleep(200);
      }
    }
    if (t.click) {
      const clickEl = await findEl(page, t.click);
      if (clickEl && clickEl.click) await clickEl.click({ force: true }).catch(() => {});
      else if (clickEl) await page.evaluate((el) => el && el.click(), clickEl);
      await sleep(t.waitMs || 800);
    }
    const el = await findEl(page, t.select);
    let box = null;
    if (el && el.boundingBox) box = await el.boundingBox();
    else if (el) {
      box = await page.evaluate((node) => {
        if (!node) return null;
        const r = node.getBoundingClientRect();
        return { x: r.x, y: r.y, width: r.width, height: r.height };
      }, el);
    }
    out[t.id] = toPct(box, win.w, win.h);
    console.log(t.id, out[t.id]);
  } catch (e) {
    console.warn("fail", t.id, e.message);
    out[t.id] = null;
  }
}

const dir = join(demo, "assets/ui");
mkdirSync(dir, { recursive: true });
const dest = join(dir, "hotspots.json");
writeFileSync(dest, JSON.stringify(out, null, 2));
console.log("→", dest);
process.exit(0);
