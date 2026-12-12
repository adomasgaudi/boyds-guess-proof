// Pass/fail checks for post draft 5 (nothing is played aloud: the file is only probed and decoded).
// Usage: node check.mjs <mp4> <timeline.json>   (FFMPEG / FFPROBE = paths)
import { readFileSync } from "node:fs";
import { execFileSync, spawnSync } from "node:child_process";
import { join, dirname } from "node:path";
import { fileURLToPath } from "node:url";
const here = dirname(fileURLToPath(import.meta.url));
const [mp4, tlPath] = process.argv.slice(2);
const ffmpeg = process.env.FFMPEG || "ffmpeg", ffprobe = process.env.FFPROBE || "ffprobe";
const rows = []; const ok = (name, pass, detail) => { rows.push({ name, pass, detail }); };

// 1. streams and durations
const pr = JSON.parse(execFileSync(ffprobe, ["-v", "error", "-show_streams", "-show_format", "-of", "json", mp4]).toString());
const v = pr.streams.find((s) => s.codec_type === "video"), a = pr.streams.find((s) => s.codec_type === "audio");
const dur = Number(pr.format.duration);
ok("Video and audio streams", !!v && !!a && v.codec_name === "h264" && a.codec_name === "aac", `${v?.codec_name} ${v?.width}x${v?.height} ${v?.r_frame_rate}; ${a?.codec_name} ${a?.sample_rate} Hz ${a?.channels} ch`);
ok("Length 60–90 s", dur >= 60 && dur <= 90, `${dur.toFixed(2)} s`);
ok("Audio and video end together", Math.abs(Number(v.duration) - Number(a.duration)) < 0.25, `video ${Number(v.duration).toFixed(2)} s, audio ${Number(a.duration).toFixed(2)} s`);

// 2. decodes to the end without errors (what a player does, minus the speakers)
const dec = spawnSync(ffmpeg, ["-v", "error", "-i", mp4, "-f", "null", "-"], { encoding: "utf8" });
const decOut = spawnSync(ffmpeg, ["-v", "info", "-i", mp4, "-map", "0:v", "-f", "null", "-"], { encoding: "utf8" }).stderr;
const frames = Number((decOut.match(/frame=\s*(\d+)/g) || []).pop()?.match(/\d+/)[0]);
ok("Decodes to the end, no errors", dec.status === 0 && !dec.stderr.trim(), `exit ${dec.status}; ${frames} video frames decoded (expected ≈ ${Math.round(dur * 30)})`);

// 3. has sound, and sound where the narration is
const vd = spawnSync(ffmpeg, ["-v", "info", "-i", mp4, "-map", "0:a", "-af", "volumedetect,silencedetect=noise=-45dB:d=1.5", "-f", "null", "-"], { encoding: "utf8" }).stderr;
const mean = Number(vd.match(/mean_volume: (-?[\d.]+)/)?.[1]), max = Number(vd.match(/max_volume: (-?[\d.]+)/)?.[1]);
ok("Has sound (levels)", mean > -35 && max < -0.1, `mean ${mean} dB, max ${max} dB`);
const sil = [...vd.matchAll(/silence_start: ([\d.]+)[\s\S]*?silence_end: ([\d.]+)/g)].map((m) => [Number(m[1]), Number(m[2])]);
const tail = [...vd.matchAll(/silence_start: ([\d.]+)/g)].map((m) => Number(m[1]));
const tl = JSON.parse(readFileSync(tlPath, "utf8"));
const inSpeech = sil.filter(([s, e]) => tl.lines.some((l) => s < l.end - 0.2 && e > l.start + 0.2));
ok("No silence ≥ 1.5 s inside any narration line", inSpeech.length === 0, `silences ≥ 1.5 s: ${sil.map(([s, e]) => `${s.toFixed(1)}–${e.toFixed(1)}`).join(", ") || "none closed"}; open tail from ${tail.filter((t) => !sil.some(([s]) => s === t)).map((t) => t.toFixed(1)).join(", ") || "–"} s (closing card)`);

// 4. narration matches the fact table (required honesty phrases, numbers only from the table, no superseded headline)
const nar = JSON.parse(readFileSync(join(here, "narration.json"), "utf8"));
const said = nar.scenes.flatMap((s) => s.lines.map((l) => l.cap)).join(" ");
const must = ["theirs", "refereed yet", "not a referee report", "claim", "no specialist has checked it", "unfinished", "withdrawn", "Lean", "0.378", "double"];
const miss = must.filter((m) => !said.includes(m));
ok("Narration carries every honesty phrase", miss.length === 0, miss.length ? `missing: ${miss.join(", ")}` : must.join(" · "));
const nums = said.match(/\d+(\.\d+)?/g) || [], allowed = ["2", "4", "1", "0.378", "2019", "1/", "n"];
const bad = nums.filter((n) => !["2", "4", "1", "0.378", "2019"].includes(n));
// user's correction: mathematics only, nothing about the user, Claude, AI agents, tokens or cost (voice, captions, on-screen text, post text)
const FORBID = /\b(Claude|AI|agents?|prompt|tokens?|cost|subscription|Adomas|I|my|me)\b|€/;
const drawn = JSON.parse(readFileSync(process.env.DRAWN, "utf8")).join(" | ");
const saidVoice = nar.scenes.flatMap((s) => s.lines.map((l) => l.say)).join(" ");
ok("Numbers in the narration all in the fact table", bad.length === 0, `numbers: ${[...new Set(nums)].join(", ")}${bad.length ? `; not in table: ${bad.join(", ")}` : ""}`);
ok("No superseded constant presented in the narration", !/0\.211|0\.281|0\.2228/.test(said), "0.2114, 0.2812, 0.2228 absent from the voice and captions");

// 5. post text is short
const md = readFileSync(join(here, "..", "POST-DRAFT-5.md"), "utf8");
const body = md.split("## The post")[1].split("---")[0].split("\n").filter((l) => l.trim() && !l.startsWith("[video"));
const words = body.join(" ").split(/\s+/).filter(Boolean).length;
for (const [name, txt] of [["voice", saidVoice], ["captions", said], ["on-screen text", drawn], ["post text", body.join(" ")]]) { const m = txt.match(new RegExp(FORBID.source, "g")); ok(`Mathematics only: ${name}`, !m, m ? `found: ${[...new Set(m)].join(", ")}` : "no user, Claude, AI, agents, prompt, tokens or cost"); }
ok("Post text short (≤ 100 words, ≤ 5 lines)", words <= 100 && body.length <= 5, `${words} words in ${body.length} lines`);
ok("Post text has exactly one link", (body.join(" ").match(/https?:\/\//g) || []).length === 1, body.join(" ").match(/https?:\/\/\S+/g).join(" "));

for (const r of rows) console.log(`${r.pass ? "PASS" : "FAIL"}\t${r.name}\t${r.detail}`);
process.exitCode = rows.every((r) => r.pass) ? 0 : 1;
