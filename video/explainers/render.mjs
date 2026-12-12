// Render the 4:5 explainer-threads video. Silent: nothing is played (Chrome runs with --mute-audio; audio is only muxed by ffmpeg).
//   node render.mjs stills <t1,t2,...>          -> build/stills/tNNNN.png
//   node render.mjs seg <k> <K> [fps=25]         -> build/seg-k.mp4 (video only; frames k/K of the whole)
//   node render.mjs mux [fps=25]                 -> explainers.mp4 (concat segments + narration.wav)
// Needs PUPPETEER_DIR (folder holding node_modules/puppeteer-core), Chrome, ffmpeg; build/timeline.json from tts.mjs.
import { readFileSync, mkdirSync, writeFileSync, readdirSync } from "node:fs";
import { join, dirname } from "node:path";
import { createRequire } from "node:module";
import { spawn, spawnSync } from "node:child_process";
import { fileURLToPath, pathToFileURL } from "node:url";
const here = dirname(fileURLToPath(import.meta.url));
const [mode = "stills", a1 = "", a2 = "", a3 = ""] = process.argv.slice(2);
const timeline = JSON.parse(readFileSync(join(here, "build/timeline.json"), "utf8"));
const total = timeline.total;
if (mode === "mux") {
  const fps = Number(a1 || 25);
  const segs = readdirSync(join(here, "build")).filter(f => /^seg-\d+\.mp4$/.test(f)).sort((x, y) => parseInt(x.slice(4)) - parseInt(y.slice(4)));
  writeFileSync(join(here, "build/segs.txt"), segs.map(f => `file '${f}'`).join("\n"));
  const r = spawnSync("ffmpeg", ["-y", "-loglevel", "error", "-f", "concat", "-safe", "0", "-i", join(here, "build/segs.txt"), "-i", join(here, "build/narration.wav"),
    "-c:v", "copy", "-af", `apad=whole_dur=${total.toFixed(3)}`, "-c:a", "aac", "-b:a", "160k", "-ar", "48000", "-t", total.toFixed(3), "-movflags", "+faststart", join(here, "explainers.mp4")], { stdio: "inherit" });
  console.log("mux exit", r.status, segs); process.exit(r.status);
}
const req = createRequire(join(process.env.PUPPETEER_DIR, "x.js"));
const puppeteer = req("puppeteer-core");
const browser = await puppeteer.launch({ executablePath: process.env.CHROME || "C:/Program Files/Google/Chrome/Application/chrome.exe",
  headless: true, args: ["--mute-audio", "--hide-scrollbars", "--font-render-hinting=none", "--allow-file-access-from-files"] });
const page = await browser.newPage();
await page.setViewport({ width: 1080, height: 1350, deviceScaleFactor: 1 });
page.on("console", (m) => console.log("page:", m.text()));
page.on("pageerror", (e) => { console.error("PAGE ERROR", e); process.exitCode = 1; });
await page.goto(pathToFileURL(join(here, "scene.html")).href, { waitUntil: "networkidle0" });
await page.evaluate(async () => { await document.fonts.load('40px "STIX Two Text"'); await document.fonts.ready; });
console.log("font STIX:", await page.evaluate(() => document.fonts.check('40px "STIX Two Text"')));
const narration = JSON.parse(readFileSync(join(here, "narration.json"), "utf8"));
const info = await page.evaluate((tl, nar) => window.build({ timeline: tl, narration: nar }), timeline, narration);
console.log("built", JSON.stringify(info));
writeFileSync(join(here, "build/facts.json"), JSON.stringify(info, null, 1));
if (mode === "stills") {
  const out = join(here, "build/stills"); mkdirSync(out, { recursive: true });
  for (const t of a1.split(",").filter(Boolean).map(Number)) {
    await page.evaluate((x) => window.seek(x), t);
    await page.screenshot({ path: join(out, `t${t.toFixed(1).padStart(6, "0")}.png`) });
  }
} else if (mode === "seg") {
  const k = Number(a1), K = Number(a2), fps = Number(a3 || 25), N = Math.ceil(total * fps);
  const f0 = Math.floor(N * k / K), f1 = Math.floor(N * (k + 1) / K);
  const ff = spawn("ffmpeg", ["-y", "-loglevel", "error", "-f", "image2pipe", "-framerate", String(fps), "-c:v", "mjpeg", "-i", "-",
    "-c:v", "libx264", "-preset", "medium", "-crf", "20", "-pix_fmt", "yuv420p", "-r", String(fps), join(here, `build/seg-${k}.mp4`)], { stdio: ["pipe", "inherit", "inherit"] });
  const t0 = Date.now();
  for (let f = f0; f < f1; f++) {
    const url = await page.evaluate((x) => window.frame(x, 0.92), f / fps);
    const buf = Buffer.from(url.slice(url.indexOf(",") + 1), "base64");
    if (!ff.stdin.write(buf)) await new Promise((r) => ff.stdin.once("drain", r));
    if ((f - f0) % 500 === 0) console.log(`seg ${k}: frame ${f - f0}/${f1 - f0}  ${((Date.now() - t0) / 1000).toFixed(0)} s`);
  }
  ff.stdin.end(); await new Promise((r) => ff.on("close", r));
  console.log("seg done", k, f0, f1, ((Date.now() - t0) / 1000).toFixed(0), "s");
}
await browser.close();
