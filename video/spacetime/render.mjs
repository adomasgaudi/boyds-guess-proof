// Render scene.html frame by frame in headless Chrome (DevTools protocol over Node's built-in WebSocket;
// nothing installed) and pipe JPEG frames + build/narration.wav into ffmpeg. Plays nothing.
// Usage: node render.mjs video [fps=30]          -> spacetime-hedgehog.mp4
//        node render.mjs stills t1,t2,...         -> build/stills/t<sec>.jpg
import { spawn } from "node:child_process";
import { readFileSync, writeFileSync, mkdirSync, existsSync } from "node:fs";
import { join, dirname, resolve } from "node:path";
import { fileURLToPath, pathToFileURL } from "node:url";
const here = dirname(fileURLToPath(import.meta.url));
const [mode = "video", arg] = process.argv.slice(2);
const CHROME = process.env.CHROME || "C:/Program Files/Google/Chrome/Application/chrome.exe";
const FFMPEG = process.env.FFMPEG || "ffmpeg";
const PORT = 9300 + Math.floor(Math.random() * 500);
const profile = join(process.env.TEMP || here, "spacetime-chrome-" + PORT);
const chrome = spawn(CHROME, ["--headless=new", `--remote-debugging-port=${PORT}`, `--user-data-dir=${profile}`, "--allow-file-access-from-files",
  "--mute-audio", "--hide-scrollbars", "--window-size=1920,1080", "--force-device-scale-factor=1", "about:blank"], { stdio: "ignore" });
const sleep = (ms) => new Promise((r) => setTimeout(r, ms));
let list; for (let i = 0; i < 50; i++) { try { list = await (await fetch(`http://127.0.0.1:${PORT}/json/list`)).json(); if (list.find((x) => x.type === "page")) break; } catch {} await sleep(200); }
const ws = new WebSocket(list.find((x) => x.type === "page").webSocketDebuggerUrl);
await new Promise((r) => (ws.onopen = r));
let id = 0; const pending = new Map();
ws.onmessage = (e) => { const m = JSON.parse(e.data); if (m.id && pending.has(m.id)) { pending.get(m.id)(m); pending.delete(m.id); } };
const send = (method, params = {}) => new Promise((r) => { const i = ++id; pending.set(i, r); ws.send(JSON.stringify({ id: i, method, params })); });
const evaluate = async (expr) => { const m = await send("Runtime.evaluate", { expression: expr, returnByValue: true, awaitPromise: true });
  if (m.result.exceptionDetails) throw new Error(JSON.stringify(m.result.exceptionDetails).slice(0, 800)); return m.result.result.value; };
await send("Emulation.setDeviceMetricsOverride", { width: 1920, height: 1080, deviceScaleFactor: 1, mobile: false });
await send("Page.navigate", { url: pathToFileURL(join(here, "scene.html")).href });
for (let i = 0; i < 100; i++) { try { if (await evaluate("document.readyState==='complete' && document.getElementById('roots').complete && document.getElementById('roots').naturalWidth>0 && typeof setup==='function'")) break; } catch {} await sleep(100); }
await evaluate("document.fonts.ready.then(()=>true)");
const TL = JSON.parse(readFileSync(join(here, process.env.TLFILE || "build/timeline.json"), "utf8"));
const PTS = JSON.parse(readFileSync(join(here, "../../post/dimitrov-figure.facts.json"), "utf8")).points.filter((p) => p.n <= 3);
await evaluate(`setup(${JSON.stringify(TL)}, ${JSON.stringify(PTS)})`);
const shot = async (t) => Buffer.from((await evaluate(`renderAt(${t})`)).split(",")[1], "base64");

if (mode === "selftest") {
  console.log(await evaluate(`(() => { const segc = equilibrium([[cx(-1,0), cx(1,0)]]).cap;
    const st = []; for (let k = 0; k < 6; k++) st.push([cx(0,0), cx(Math.cos(k*Math.PI/3), Math.sin(k*Math.PI/3))]);
    const alt = []; for (let k = 0; k < 6; k++) { const r = k % 2 ? 0.62 : 1; alt.push([cx(0,0), cx(r*Math.cos(k*Math.PI/3), r*Math.sin(k*Math.PI/3))]); }
    return JSON.stringify({ segment_len2_cap: segc, want: 0.5, star6_cap: equilibrium(st).cap, want6: Math.pow(4, -1/6),
      altstar_n3_cap: equilibrium(alt).cap, wantAlt: Math.pow((1 + Math.pow(0.62, 3)) / 4, 1/3), HH_cap: equilibrium(HH.map(z => [cx(0,0), z])).cap }); })()`));
} else if (mode === "stills") {
  mkdirSync(join(here, "build/stills"), { recursive: true });
  for (const t of arg.split(",").map(Number)) { writeFileSync(join(here, `build/stills/t${t.toFixed(1).padStart(5, "0")}.jpg`), await shot(t)); }
  console.log("stills done");
} else {
  const fps = Number(arg || 30), N = Math.ceil(TL.total * fps), out = join(here, "spacetime-hedgehog.mp4");
  const ff = spawn(FFMPEG, ["-y", "-loglevel", "error", "-f", "image2pipe", "-framerate", String(fps), "-c:v", "mjpeg", "-i", "-",
    "-i", join(here, "build/narration.wav"), "-map", "0:v", "-map", "1:a", "-c:v", "libx264", "-preset", "medium", "-crf", "20", "-vf", "scale=in_range=pc:out_range=tv,format=yuv420p", "-color_range", "tv",
    "-r", String(fps), "-c:a", "aac", "-b:a", "160k", "-ar", "48000", "-t", TL.total.toFixed(3), "-movflags", "+faststart", out], { stdio: ["pipe", "inherit", "inherit"] });
  const t0 = Date.now();
  for (let f = 0; f < N; f++) {
    const buf = await shot(f / fps);
    if (!ff.stdin.write(buf)) await new Promise((r) => ff.stdin.once("drain", r));
    if (f % 300 === 0) console.log(`frame ${f}/${N}  ${((Date.now() - t0) / 1000).toFixed(0)} s`);
  }
  ff.stdin.end(); await new Promise((r) => ff.on("close", r));
  console.log("wrote", out, "in", ((Date.now() - t0) / 1000).toFixed(0), "s");
}
ws.close(); chrome.kill();
process.exit(0);
