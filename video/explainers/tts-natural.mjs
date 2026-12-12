// Narration with the voice shoot-out winner (deck/voiceover/voice-natural/narrate.py: Kokoro af_heart via the official
// Python package, one synthesis call per line so prosody flows, pauses capped). Converts its timeline to build/timeline.json.
// Usage: node tts-natural.mjs [python=<venv python>]   Writes build/narration.wav, build/timeline.json, build/words.json
import { readFileSync, writeFileSync, mkdirSync } from "node:fs";
import { spawnSync } from "node:child_process";
import { join, dirname } from "node:path";
import { fileURLToPath } from "node:url";
const here = dirname(fileURLToPath(import.meta.url)), b = join(here, "build"); mkdirSync(b, { recursive: true });
const PY = process.argv[2] || process.env.TTS_PY || "C:/Users/fresh prince/AppData/Local/Temp/claude/s/447231614840/scratchpad/voice/venv/Scripts/python.exe";
const LINE_GAP = Number(process.env.LINE_GAP ?? 0.45), SCENE_GAP = Number(process.env.SCENE_GAP ?? 0.9), TAIL = 2.5;
const nar = JSON.parse(readFileSync(join(here, "narration.json"), "utf8")), paras = [], owner = [];
nar.scenes.forEach((s, si) => s.lines.forEach((l, li) => {
  const say = l.say.replace(/\b(ours|Ours)\b/g, (m) => `[${m}](/ˈWɹz/)`);
  paras.push({ text: say, gap_after: li === s.lines.length - 1 ? SCENE_GAP : LINE_GAP }); owner.push(s.id); }));
writeFileSync(join(b, "tts-script.json"), JSON.stringify(paras, null, 1));
const r = spawnSync(PY, [join(here, "../../deck/voiceover/voice-natural/narrate.py"), join(b, "tts-script.json"), join(b, "narration"), ...(process.env.TTS_ARGS || "").split(" ").filter(Boolean)], { stdio: "inherit" });
if (r.status) process.exit(r.status);
const tl = JSON.parse(readFileSync(join(b, "narration.timeline.json"), "utf8"));
const out = { scenes: [], lines: [] }; let last = null;
tl.paragraphs.forEach((p, i) => { if (owner[i] !== last) { out.scenes.push({ id: owner[i], start: +(i ? (tl.paragraphs[i - 1].end + p.start) / 2 : 0).toFixed(3) }); last = owner[i]; }
  out.lines.push({ scene: owner[i], start: p.start, end: p.end, words: p.sentences.flatMap(s => s.words) }); });
out.total = +(tl.total + TAIL).toFixed(3); out.scenes.push({ id: "end", start: +(tl.total + 0.3).toFixed(3) });
// pad the WAV with the tail silence
spawnSync("ffmpeg", ["-y", "-loglevel", "error", "-i", join(b, "narration.wav"), "-af", `apad=pad_dur=${TAIL}`, join(b, "narration-padded.wav")]);
spawnSync("ffmpeg", ["-y", "-loglevel", "error", "-i", join(b, "narration-padded.wav"), join(b, "narration.wav")]);
writeFileSync(join(b, "timeline.json"), JSON.stringify(out));
console.log("total", out.total, "lines", out.lines.length, "wpm in paragraphs", tl.wpm_in_paragraphs);
