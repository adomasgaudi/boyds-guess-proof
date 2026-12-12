// Inspect spacetime-hedgehog.mp4 without playing it: streams, durations, loudness, sync of speech with
// build/timeline.json (silence detection), and frame grabs (full size + phone size 854x480).
// Usage: node check-video.mjs   (ffmpeg/ffprobe on PATH or FFMPEG/FFPROBE env)
import { execFileSync } from "node:child_process";
import { readFileSync, mkdirSync } from "node:fs";
const FF = process.env.FFMPEG || "ffmpeg", FP = process.env.FFPROBE || "ffprobe", V = "spacetime-hedgehog.mp4";
const out = [];
const pass = (ok, name, detail) => { out.push(`${ok ? "PASS" : "FAIL"}\t${name}\t${detail}`); };
const probe = JSON.parse(execFileSync(FP, ["-v", "error", "-show_streams", "-show_format", "-of", "json", V]).toString());
const vs = probe.streams.find((s) => s.codec_type === "video"), as = probe.streams.find((s) => s.codec_type === "audio");
const tl = JSON.parse(readFileSync("build/timeline.json", "utf8"));
pass(!!vs && vs.codec_name === "h264" && vs.width === 1920 && vs.height === 1080, "video stream", `${vs?.codec_name} ${vs?.width}x${vs?.height} ${vs?.r_frame_rate} ${vs?.pix_fmt}`);
pass(!!as && as.codec_name === "aac", "audio stream", `${as?.codec_name} ${as?.sample_rate} Hz ${as?.channels} ch`);
const dv = +vs.duration, da = +as.duration, df = +probe.format.duration;
pass(Math.abs(dv - tl.total) < 0.1 && Math.abs(da - tl.total) < 0.1, "durations match narration", `video ${dv.toFixed(3)} s, audio ${da.toFixed(3)} s, container ${df.toFixed(3)} s, narration ${tl.total} s`);
pass(df >= 360 && df <= 480, "length 6-8 min", `${(df / 60).toFixed(2)} min`);
// decode whole file: proves it plays to the end without errors
let err = ""; try { execFileSync(FF, ["-v", "error", "-i", V, "-f", "null", "-"], { stdio: ["ignore", "ignore", "pipe"] }); } catch (e) { err = String(e.stderr || e); }
pass(err.trim() === "", "full decode to the end, no errors", err.trim() ? err.slice(0, 300) : "0 decode errors");
const nb = execFileSync(FP, ["-v", "error", "-count_frames", "-select_streams", "v:0", "-show_entries", "stream=nb_read_frames", "-of", "csv=p=0", V]).toString().trim().replace(/,/g, "");
pass(Math.abs(+nb - Math.ceil(tl.total * 30)) <= 2, "frame count", `${nb} frames (expected ${Math.ceil(tl.total * 30)})`);
// loudness
// ffmpeg writes filter logs to stderr; capture via spawnSync instead
const { spawnSync } = await import("node:child_process");
const vr = spawnSync(FF, ["-hide_banner", "-nostats", "-i", V, "-vn", "-af", "volumedetect", "-f", "null", "-"], { encoding: "utf8" }).stderr;
const mean = +(/mean_volume: (-?[\d.]+)/.exec(vr) || [])[1], max = +(/max_volume: (-?[\d.]+)/.exec(vr) || [])[1];
pass(mean > -35 && max < 0, "sound present, not clipped", `mean ${mean} dB, max ${max} dB`);
// sync: speech onsets in the encoded file vs line starts in the timeline
const sr = spawnSync(FF, ["-hide_banner", "-nostats", "-i", V, "-vn", "-af", "silencedetect=noise=-40dB:d=0.3", "-f", "null", "-"], { encoding: "utf8" }).stderr;
const ends = [...sr.matchAll(/silence_end: ([\d.]+)/g)].map((m) => +m[1]);
let worst = 0, matched = 0;
for (const l of tl.lines) { const near = ends.reduce((b, e) => (Math.abs(e - l.start) < Math.abs(b - l.start) ? e : b), Infinity); const d = Math.abs(near - l.start); if (d < 0.35) { matched++; worst = Math.max(worst, d); } }
pass(matched >= tl.lines.length - 3 && worst < 0.15, "speech onsets match timeline (sync)", `${matched}/${tl.lines.length} line starts found within 0.35 s of a speech onset; worst offset ${(worst * 1000).toFixed(0)} ms`);
// grabs
mkdirSync("build/grabs", { recursive: true });
const times = (process.env.GRABS || "").split(",").filter(Boolean).map(Number);
for (const t of times) {
  execFileSync(FF, ["-y", "-v", "error", "-ss", String(t), "-i", V, "-frames:v", "1", `build/grabs/full_${String(t).padStart(3, "0")}.jpg`]);
  execFileSync(FF, ["-y", "-v", "error", "-ss", String(t), "-i", V, "-frames:v", "1", "-vf", "scale=854:480", `build/grabs/phone_${String(t).padStart(3, "0")}.jpg`]);
}
console.log(out.join("\n")); console.log(out.every((l) => l.startsWith("PASS")) ? "ALL PASS" : "SOME FAIL");
