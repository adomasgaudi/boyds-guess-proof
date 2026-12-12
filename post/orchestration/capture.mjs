// (copied from post/video/capture.mjs) Render slides.html frame by frame in headless Chrome and encode with ffmpeg (nothing is played).
// Usage: node capture.mjs <workDir> stills <t1,t2,...>   -> <workDir>/still-<t>.png
//        node capture.mjs <workDir> video <out.mp4> [fps=30]
// <workDir> must hold narration.wav and timeline.json from tts.mjs.
// Needs: puppeteer-core (PUPPETEER_DIR = folder whose node_modules has it), Chrome, ffmpeg (FFMPEG = path).
import { readFileSync } from "node:fs";
import { join, dirname } from "node:path";
import { spawn } from "node:child_process";
import { createRequire } from "node:module";
import { pathToFileURL, fileURLToPath } from "node:url";

const here = dirname(fileURLToPath(import.meta.url));
const [work, mode, arg, fpsArg = "30"] = process.argv.slice(2);
const require = createRequire(join(process.env.PUPPETEER_DIR, "index.js"));
const puppeteer = require("puppeteer-core");
const chrome = process.env.CHROME || "C:/Program Files/Google/Chrome/Application/chrome.exe";
const ffmpeg = process.env.FFMPEG || "ffmpeg";
const tl = JSON.parse(readFileSync(join(work, "timeline.json"), "utf8"));

const browser = await puppeteer.launch({ executablePath: chrome, headless: true, args: ["--mute-audio", "--force-device-scale-factor=1"] });
const page = await browser.newPage();
await page.setViewport({ width: 1080, height: 1080, deviceScaleFactor: 1 });
await page.goto(pathToFileURL(join(here, "slides.html")).href);
await page.evaluate(() => document.fonts.ready); await page.evaluate((t) => window.setTimeline(t), tl);
const errors = []; page.on("pageerror", (e) => errors.push(String(e)));

if (mode === "texts") {
  // every string drawn on screen, sampled every 0.25 s, for the wording check
  await page.evaluate(() => { const f = CanvasRenderingContext2D.prototype.fillText; window.__drawn = new Set(); CanvasRenderingContext2D.prototype.fillText = function (t, ...r) { window.__drawn.add(String(t)); return f.call(this, t, ...r); }; });
  for (let t = 0; t < tl.total; t += 0.25) await page.evaluate((t) => window.renderAt(t), t);
  const { writeFileSync } = await import("node:fs");
  writeFileSync(arg, JSON.stringify(await page.evaluate(() => [...window.__drawn]), null, 1));
} else if (mode === "stills") {
  for (const t of arg.split(",").map(Number)) {
    await page.evaluate((t) => window.renderAt(t), t);
    await page.screenshot({ path: join(work, `still-${t}.png`) });
  }
} else {
  const fps = Number(fpsArg), n = Math.ceil(tl.total * fps);
  const ff = spawn(ffmpeg, ["-y", "-loglevel", "error", "-f", "image2pipe", "-framerate", String(fps), "-c:v", "mjpeg", "-i", "-",
    "-i", join(work, "narration.wav"), "-c:v", "libx264", "-preset", "medium", "-crf", "20", "-pix_fmt", "yuv420p",
    "-c:a", "aac", "-b:a", "160k", "-ar", "48000", "-shortest", "-movflags", "+faststart", arg], { stdio: ["pipe", "inherit", "inherit"] });
  const t0 = Date.now();
  for (let i = 0; i < n; i++) {
    await page.evaluate((t) => window.renderAt(t), i / fps);
    const buf = await page.screenshot({ type: "jpeg", quality: 92 });
    if (!ff.stdin.write(buf)) await new Promise((r) => ff.stdin.once("drain", r));
    if (i % 300 === 0) console.log(`frame ${i}/${n} ${((Date.now() - t0) / 1000).toFixed(0)}s`);
  }
  ff.stdin.end();
  await new Promise((r) => ff.on("close", (c) => { console.log("ffmpeg exit", c); r(); }));
}
console.log("page errors:", errors.length ? errors : "none");
await browser.close();
