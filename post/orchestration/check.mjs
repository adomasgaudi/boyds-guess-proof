// Check loop for the orchestration post video. Nothing is played aloud: the MP4 is only probed and decoded.
// Usage: node check.mjs   (FFMPEG / FFPROBE = paths, PUPPETEER_DIR = folder whose node_modules has puppeteer-core)
// Also writes captions.srt from build/timeline.json. Prints one TSV row per check.
import { readFileSync, writeFileSync } from "node:fs";
import { execFileSync, spawnSync } from "node:child_process";
import { join, dirname } from "node:path";
import { createRequire } from "node:module";
import { pathToFileURL, fileURLToPath } from "node:url";
const here = dirname(fileURLToPath(import.meta.url));
const mp4 = join(here, "orchestration-post.mp4");
const tl = JSON.parse(readFileSync(join(here, "build/timeline.json"), "utf8"));
const nar = JSON.parse(readFileSync(join(here, "narration.json"), "utf8"));
const ffmpeg = process.env.FFMPEG || "ffmpeg", ffprobe = process.env.FFPROBE || "ffprobe";
const rows = []; const ok = (name, pass, detail) => rows.push({ name, pass, detail });

// captions.srt (for upload next to the video; LinkedIn plays muted by default)
const ts = (s) => { const ms = Math.round(s * 1000), h = Math.floor(ms / 3600000), m = Math.floor(ms / 60000) % 60, sec = Math.floor(ms / 1000) % 60;
  return `${String(h).padStart(2, "0")}:${String(m).padStart(2, "0")}:${String(sec).padStart(2, "0")},${String(ms % 1000).padStart(3, "0")}`; };
writeFileSync(join(here, "captions.srt"), tl.lines.map((l, i) => `${i + 1}\n${ts(l.start)} --> ${ts(l.end + 0.25)}\n${l.cap}\n`).join("\n"));

// 1. streams, length, A/V together
const pr = JSON.parse(execFileSync(ffprobe, ["-v", "error", "-show_streams", "-show_format", "-of", "json", mp4]).toString());
const v = pr.streams.find((s) => s.codec_type === "video"), a = pr.streams.find((s) => s.codec_type === "audio");
const dur = Number(pr.format.duration);
ok("Video and audio streams", v?.codec_name === "h264" && a?.codec_name === "aac", `${v?.codec_name} ${v?.width}x${v?.height} ${v?.r_frame_rate}; ${a?.codec_name} ${a?.sample_rate} Hz`);
ok("Length 90–120 s", dur >= 90 && dur <= 120, `${dur.toFixed(2)} s`);
ok("Audio and video end together", Math.abs(Number(v.duration) - Number(a.duration)) < 0.25, `video ${Number(v.duration).toFixed(2)} s, audio ${Number(a.duration).toFixed(2)} s`);

// 2. decodes to the end
const dec = spawnSync(ffmpeg, ["-v", "error", "-i", mp4, "-f", "null", "-"], { encoding: "utf8" });
const info = spawnSync(ffmpeg, ["-v", "info", "-i", mp4, "-map", "0:v", "-f", "null", "-"], { encoding: "utf8" }).stderr;
const frames = Number((info.match(/frame=\s*(\d+)/g) || []).pop()?.match(/\d+/)[0]);
const fps = eval(v.r_frame_rate);
ok("Decodes to the end, no errors", dec.status === 0 && !dec.stderr.trim() && Math.abs(frames - dur * fps) < fps, `exit ${dec.status}; ${frames} frames decoded, expected ≈ ${Math.round(dur * fps)}`);

// 3. sound: levels, and speech exactly where each narration line is (decoded PCM, 100 Hz RMS envelope)
const vd = spawnSync(ffmpeg, ["-v", "info", "-i", mp4, "-map", "0:a", "-af", "volumedetect", "-f", "null", "-"], { encoding: "utf8" }).stderr;
const mean = Number(vd.match(/mean_volume: (-?[\d.]+)/)?.[1]), max = Number(vd.match(/max_volume: (-?[\d.]+)/)?.[1]);
ok("Has sound (levels)", mean > -35 && max < -0.1, `mean ${mean} dB, max ${max} dB`);
const pcm = execFileSync(ffmpeg, ["-v", "error", "-i", mp4, "-map", "0:a", "-ac", "1", "-ar", "8000", "-f", "s16le", "-"], { maxBuffer: 1 << 28 });
const N = pcm.length / 2, env = [];
for (let i = 0; i + 80 <= N; i += 80) { let s = 0; for (let j = i; j < i + 80; j++) { const x = pcm.readInt16LE(j * 2) / 32768; s += x * x; } env.push(Math.sqrt(s / 80)); }
const dB = (r) => 20 * Math.log10(r + 1e-9);
const act = (t0, t1) => { const a = env.slice(Math.max(0, Math.round(t0 * 100)), Math.round(t1 * 100)); return a.filter((r) => dB(r) > -40).length / Math.max(1, a.length); };
const lineAct = tl.lines.map((l) => act(l.start + 0.1, l.end - 0.1));
const gaps = []; for (let i = 1; i < tl.lines.length; i++) gaps.push([tl.lines[i - 1].end + 0.08, tl.lines[i].start - 0.08]);
const gapAct = gaps.filter(([s, e]) => e - s > 0.15).map(([s, e]) => act(s, e));
ok("Speech inside every narration line (≥ 55 % of 10 ms windows above −40 dB)", lineAct.every((x) => x >= 0.55), `lowest line ${(Math.min(...lineAct) * 100).toFixed(0)} %, ${tl.lines.length} lines`);
ok("Quiet in the pauses between lines (sync: no speech where the timeline has none)", gapAct.every((x) => x <= 0.2), `loudest pause ${(Math.max(...gapAct) * 100).toFixed(0)} % of windows above −40 dB, ${gapAct.length} pauses`);

// 4. picture in sync: each slide is on screen while its narration plays (frame just before vs just after each scene start)
const frameAt = (t) => execFileSync(ffmpeg, ["-v", "error", "-ss", String(t), "-i", mp4, "-frames:v", "1", "-vf", "scale=108:108", "-f", "rawvideo", "-pix_fmt", "gray", "-"]);
const diff = (a, b) => { let s = 0; for (let i = 0; i < a.length; i++) s += Math.abs(a[i] - b[i]); return s / a.length; };
const sc = tl.scenes.filter((s) => s.id !== "end");
const sceneChange = sc.slice(1).map((s) => ({ id: s.id, d: diff(frameAt(s.start - 0.2), frameAt(s.start + 1.0)) }));
const firstLine = sc.map((s) => tl.lines.find((l) => l.scene === s.id)).filter(Boolean);
const lead = sc.slice(1).map((s) => +(firstLine.find((l) => l.scene === s.id).start - s.start).toFixed(2));
ok("Slide changes at every scene start", sceneChange.every((x) => x.d > 3), sceneChange.map((x) => `${x.id} ${x.d.toFixed(1)}`).join(", "));
ok("Each slide appears before its first spoken line (0–0.6 s)", lead.every((x) => x >= 0 && x <= 0.6), `leads ${lead.join(", ")} s`);
const lastLine = tl.lines[tl.lines.length - 1];
ok("Last line ends before the video ends", lastLine.end < dur - 1, `last line ends ${lastLine.end.toFixed(2)} s, video ${dur.toFixed(2)} s`);

// 5. voice: no digits; number words only "one"/"pair"
const said = nar.scenes.flatMap((s) => s.lines.map((l) => l.say)).join(" ");
const numWords = said.match(/\b(two|three|four|five|six|seven|eight|nine|ten|eleven|twelve|fifteen|twenty|thirty|hundred|thousand|first|second|third)\b/gi) || [];
ok("No numbers read aloud", !/\d/.test(said) && numWords.filter((w) => !/^first$/i.test(w)).length === 0, `digits: ${/\d/.test(said) ? "yes" : "none"}; number words: ${[...new Set(numWords)].join(", ") || "none"} ("first turn" kept: it is the rule)`);
ok("No token counts, no hype words", !/token|revolution|game.?chang|10x|incredible|insane|unlock/i.test(said + readFileSync(join(here, "POST.md"), "utf8").split("## Post text")[1]), "voice and post text");

// 6. slides readable at phone size: every visible text ≥ 30 px in the 1080 px frame (≥ 10.8 px on a 390 px wide phone), words per slide
const require = createRequire(join(process.env.PUPPETEER_DIR, "index.js"));
const puppeteer = require("puppeteer-core");
const browser = await puppeteer.launch({ executablePath: process.env.CHROME || "C:/Program Files/Google/Chrome/Application/chrome.exe", headless: true, args: ["--mute-audio"] });
const page = await browser.newPage(); await page.setViewport({ width: 1080, height: 1080 });
await page.goto(pathToFileURL(join(here, "slides.html")).href); await page.evaluate(() => document.fonts.ready);
const sl = await page.evaluate(() => [...document.querySelectorAll(".slide")].map((s) => {
  const texts = []; const w = document.createTreeWalker(s, NodeFilter.SHOW_TEXT);
  while (w.nextNode()) { const n = w.currentNode; if (!n.textContent.trim()) continue; const el = n.parentElement;
    texts.push({ t: n.textContent.trim(), px: parseFloat(getComputedStyle(el).fontSize) }); }
  const svg = [...s.querySelectorAll("svg text")].length;
  s.style.opacity = 1; const over = [...s.querySelectorAll("*")].filter((e) => { const r = e.getBoundingClientRect(); return r.width && (r.right > 1080 - 40 || r.bottom > 1080 - 20); }).map((e) => e.className || e.tagName);
  s.style.opacity = 0;
  return { id: s.id, min: Math.min(...texts.map((x) => x.px)), words: texts.filter((x) => !/^\d+ \/ \d+$/.test(x.t)).map((x) => x.t).join(" ").split(/\s+/).length, over };
}));
await browser.close();
ok("Text ≥ 30 px on every slide (phone ≥ 10.8 px)", sl.every((s) => s.min >= 30), sl.map((s) => `${s.id} ${s.min}`).join(", "));
const onScreen = Object.fromEntries(tl.scenes.map((s, i) => [s.id, (tl.scenes[i + 1]?.start ?? tl.total) - s.start])); onScreen.close = tl.total - tl.scenes.find((s) => s.id === "close").start;
ok("Short slides (≤ 60 words, and ≤ 3 words per second on screen: subtitle pace, 180 a minute)", sl.every((s) => s.words <= 60 && s.words <= 3 * onScreen[s.id]), sl.map((s) => `${s.id} ${s.words} w / ${onScreen[s.id].toFixed(0)} s`).join(", "));
ok("Nothing runs off the frame", sl.every((s) => s.over.length === 0), sl.filter((s) => s.over.length).map((s) => `${s.id}: ${s.over.join(" ")}`).join("; ") || "none");

// 7. post text short, one link
const post = readFileSync(join(here, "POST.md"), "utf8").split("## Post text")[1].split("\n---")[0].split("\n").filter((l) => l.trim() && !l.startsWith("[video"));
const words = post.join(" ").split(/\s+/).filter(Boolean).length;
ok("Post text short (≤ 80 words, ≤ 5 lines)", words <= 80 && post.length <= 5, `${words} words in ${post.length} lines`);
const links = post.join(" ").match(/https?:\/\/\S+|RESOURCES-LINK/g) || [];
ok("Post text has exactly one link (the resources page)", links.length === 1, `${links.join(" ")}${links[0] === "RESOURCES-LINK" ? " (placeholder until resources.html is published)" : ""}`);

for (const r of rows) console.log(`${r.pass ? "PASS" : "FAIL"}\t${r.name}\t${r.detail}`);
writeFileSync(join(here, "build/checks.tsv"), rows.map((r) => `${r.pass ? "PASS" : "FAIL"}\t${r.name}\t${r.detail}`).join("\n") + "\n");
process.exitCode = rows.every((r) => r.pass) ? 0 : 1;
