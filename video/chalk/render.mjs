// Render the chalk video. Silent: nothing is played.
//   node render.mjs stills <t1,t2,...> [outDir]   -> PNG frame grabs at those times (seconds)
//   node render.mjs video [fps=25]                  -> build/frames piped to ffmpeg -> chalk-dimitrov.mp4
// Needs: puppeteer-core (PUPPETEER_DIR = folder holding node_modules/puppeteer-core), Chrome, ffmpeg on PATH,
// build/timeline.json + build/narration.wav from tts.mjs.
import { readFileSync, mkdirSync, writeFileSync } from "node:fs";
import { join, dirname } from "node:path";
import { createRequire } from "node:module";
import { spawn } from "node:child_process";
import { fileURLToPath, pathToFileURL } from "node:url";
const here = dirname(fileURLToPath(import.meta.url));
const req = createRequire(join(process.env.PUPPETEER_DIR, "x.js"));
const puppeteer = req("puppeteer-core");
const [mode = "stills", arg = "", outArg] = process.argv.slice(2);
const EXTRA = 3.0; // seconds of end card beyond the narration track (audio padded with silence)
const timeline = JSON.parse(readFileSync(process.env.TIMELINE || join(here, "build/timeline.json"), "utf8"));
const factsAll = JSON.parse(readFileSync(join(here, "../../post/dimitrov-figure.facts.json"), "utf8"));
const facts = { lehmerNLogHouse: factsAll.lehmerNLogHouse, points: factsAll.points };
const browser = await puppeteer.launch({ executablePath: process.env.CHROME || "C:/Program Files/Google/Chrome/Application/chrome.exe",
  headless: true, args: ["--mute-audio", "--hide-scrollbars", "--font-render-hinting=none"] });
const page = await browser.newPage();
await page.setViewport({ width: 1920, height: 1080, deviceScaleFactor: 1 });
page.on("console", (m) => console.log("page:", m.text()));
page.on("pageerror", (e) => { console.error("PAGE ERROR", e); process.exitCode = 1; });
await page.goto(pathToFileURL(join(here, "chalk.html")).href);
await page.evaluate(() => document.fonts.ready);
const info = await page.evaluate((D) => window.build(D), { timeline, facts });
console.log("built", info);
const total = timeline.total + EXTRA;
if (mode === "stills") {
  const out = outArg || join(here, "build/stills"); mkdirSync(out, { recursive: true });
  const ts = arg.split(",").filter(Boolean).map(Number);
  // seek forward through time so incremental state is exact
  let last = -1;
  for (const t of ts.sort((a, b) => a - b)) {
    for (let s = Math.max(0, last); s < t; s += 0.2) await page.evaluate((x) => window.seek(x), s);
    await page.evaluate((x) => window.seek(x), t); last = t;
    await page.screenshot({ path: join(out, `t${t.toFixed(1).padStart(6, "0")}.png`) });
  }
} else {
  const fps = Number(arg || 25), N = Math.ceil(total * fps);
  const outFile = join(here, "chalk-dimitrov.mp4");
  const ff = spawn("ffmpeg", ["-y", "-loglevel", "error", "-f", "image2pipe", "-framerate", String(fps), "-c:v", "mjpeg", "-i", "-",
    "-i", join(here, "build/narration.wav"), "-af", `apad=whole_dur=${total.toFixed(3)}`,
    "-c:v", "libx264", "-preset", "medium", "-crf", "20", "-pix_fmt", "yuv420p", "-r", String(fps),
    "-c:a", "aac", "-b:a", "160k", "-ar", "48000", "-t", total.toFixed(3), "-movflags", "+faststart", outFile], { stdio: ["pipe", "inherit", "inherit"] });
  let buf = null, shots = 0; const t0 = Date.now();
  for (let f = 0; f < N; f++) {
    const changed = await page.evaluate((x) => window.seek(x), f / fps);
    if (changed || !buf) { buf = await page.screenshot({ type: "jpeg", quality: 90 }); shots++; }
    if (!ff.stdin.write(buf)) await new Promise((r) => ff.stdin.once("drain", r));
    if (f % 250 === 0) console.log(`frame ${f}/${N}  shots ${shots}  ${((Date.now() - t0) / 1000).toFixed(0)} s`);
  }
  ff.stdin.end();
  await new Promise((r) => ff.on("close", r));
  writeFileSync(join(here, "build/render.json"), JSON.stringify({ fps, frames: N, shots, total, seconds: (Date.now() - t0) / 1000 }, null, 1));
  console.log("done", outFile);
}
await browser.close();
