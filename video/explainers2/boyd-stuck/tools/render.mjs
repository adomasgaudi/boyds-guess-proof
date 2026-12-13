// Render decks/<id>.html to video/<id>.mp4: one 1920x1080 still per slide (deck ?still=N), held for its narration + 0.65 s.
// Usage: PUPPETEER_DIR=<folder with node_modules/puppeteer-core> node tools/render.mjs [id ...]
// Uses Chrome (CHROME env or the default install path) and ffmpeg (2 threads).
import { readFileSync, readdirSync, mkdirSync, writeFileSync, existsSync } from "node:fs";
import { spawnSync } from "node:child_process";
import { join, dirname } from "node:path";
import { fileURLToPath, pathToFileURL } from "node:url";
import { createRequire } from "node:module";
const here = join(dirname(fileURLToPath(import.meta.url)), "..");
const req = createRequire(join(process.env.PUPPETEER_DIR, "package.json"));
const puppeteer = req("puppeteer-core");
const only = new Set(process.argv.slice(2)), GAP = 0.65;
const ids = readdirSync(join(here, "scripts")).filter(f => f.endsWith(".json")).map(f => f.slice(0, -5))
  .filter(id => (!only.size || only.has(id)) && existsSync(join(here, "decks", id + ".html")));
const browser = await puppeteer.launch({ executablePath: process.env.CHROME || "C:/Program Files/Google/Chrome/Application/chrome.exe",
  args: ["--force-device-scale-factor=1", "--disable-gpu"], defaultViewport: { width: 1920, height: 1080, deviceScaleFactor: 1 } });
const ff = (...a) => { const r = spawnSync("ffmpeg", ["-v", "error", "-y", "-threads", "2", ...a], { stdio: "inherit" }); if (r.status) throw new Error("ffmpeg " + a.join(" ")); };
for (const id of ids) {
  const man = JSON.parse(readFileSync(join(here, "audio", id, "manifest.json"), "utf8"));
  const tmp = join(here, "build", "video", id); mkdirSync(tmp, { recursive: true }); mkdirSync(join(here, "video"), { recursive: true });
  const page = await browser.newPage();
  const list = [];
  for (const s of man.slides) {
    await page.goto(pathToFileURL(join(here, "decks", id + ".html")).href + "?still=" + s.slide, { waitUntil: "load" });
    await page.waitForFunction("window.READY === true"); await new Promise(r => setTimeout(r, 150));
    const png = join(tmp, `s${String(s.slide).padStart(2, "0")}.png`); await page.screenshot({ path: png });
    const seg = join(tmp, `s${String(s.slide).padStart(2, "0")}.mp4`), last = s.slide === man.slides.length;
    const hold = (s.dur + (last ? 1.5 : GAP)).toFixed(2);
    ff("-loop", "1", "-framerate", "25", "-i", png, "-i", join(here, "audio", id, s.file), "-filter_complex", `[1:a]aresample=48000,apad[a]`, "-map", "0:v", "-map", "[a]",
       "-t", hold, "-c:v", "libx264", "-preset", "medium", "-tune", "stillimage", "-crf", "20", "-pix_fmt", "yuv420p", "-r", "25", "-c:a", "aac", "-b:a", "128k", "-ac", "1", seg);
    list.push(`file '${seg.replace(/\\/g, "/")}'`);
  }
  await page.close();
  writeFileSync(join(tmp, "list.txt"), list.join("\n"));
  ff("-f", "concat", "-safe", "0", "-i", join(tmp, "list.txt"), "-c", "copy", "-movflags", "+faststart", join(here, "video", id + ".mp4"));
  console.log(id, "ok");
}
await browser.close();
