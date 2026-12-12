// Kokoro narration for Lehmer v3 (copied from ../lehmer/tts.mjs; silent: writes WAV files, plays nothing).
// Usage: node tts.mjs <outDir> [voice=af_heart] [speed=1.0]
// Reads narration.json next to this file. Writes <outDir>/narration.wav (whole track, 24 kHz mono 16-bit),
// <outDir>/timeline.json (start/end of every line, scene boundaries, total), <outDir>/phonemes.txt.
// Pronunciation: deck/voiceover/math-test/lexicon.json + inline [text](/ipa/) overrides, injected at the phoneme
// level exactly as deck/voiceover/math-test/render.mjs does (kokoro-js 1.2.1 has no override syntax).
import { readFileSync, writeFileSync, mkdirSync, existsSync } from "node:fs";
import { createHash } from "node:crypto";
import { join, dirname } from "node:path";
import { homedir } from "node:os";
import { pathToFileURL, fileURLToPath } from "node:url";

const here = dirname(fileURLToPath(import.meta.url));
const [outDir, voice = "af_heart", speedArg = "1.0"] = process.argv.slice(2);
const speed = Number(speedArg);
mkdirSync(outDir, { recursive: true });
const nm = join(process.env.KOKORO_DIR || join(homedir(), ".claude", "kokoro-tts"), "node_modules");
const { env } = await import(pathToFileURL(join(nm, "@huggingface/transformers/dist/transformers.node.mjs")).href);
env.allowRemoteModels = false;
const { KokoroTTS } = await import(pathToFileURL(join(nm, "kokoro-js/dist/kokoro.js")).href);
const { phonemize } = await import(pathToFileURL(join(nm, "phonemizer/dist/phonemizer.js")).href);
const tts = await KokoroTTS.from_pretrained("onnx-community/Kokoro-82M-v1.0-ONNX", { dtype: "q8", device: "cpu" });

const SR = 24000;
const LEAD = 1.0, LINE_GAP = 0.7, SCENE_GAP = 1.8, TAIL = 8.0; // seconds; TAIL = closing card
const silence = (s) => new Float32Array(Math.round(SR * s));
function trim(a) { const thr = 0.01, pad = Math.round(SR * 0.05); let s = 0, e = a.length - 1;
  while (s < a.length && Math.abs(a[s]) < thr) s++; while (e > s && Math.abs(a[e]) < thr) e--;
  return a.slice(Math.max(0, s - pad), Math.min(a.length, e + pad + 1)); }
function speechRms(a) { const w = SR / 50; let e = 0, k = 0;
  for (let i = 0; i + w <= a.length; i += w) { let s = 0; for (let j = i; j < i + w; j++) s += a[j] * a[j]; if (s / w > 10 ** -4.5) { e += s; k += w; } }
  return Math.sqrt(e / Math.max(k, 1)); }
function level(a) { const g = 10 ** (-18 / 20) / speechRms(a), t = 0.7;
  for (let i = 0; i < a.length; i++) { const x = a[i] * g, m = Math.abs(x); a[i] = m <= t ? x : Math.sign(x) * (t + (0.94 - t) * Math.tanh((m - t) / (0.94 - t))); } return a; }
function wav16(s) { const b = Buffer.alloc(44 + s.length * 2);
  b.write("RIFF", 0); b.writeUInt32LE(36 + s.length * 2, 4); b.write("WAVE", 8); b.write("fmt ", 12); b.writeUInt32LE(16, 16);
  b.writeUInt16LE(1, 20); b.writeUInt16LE(1, 22); b.writeUInt32LE(SR, 24); b.writeUInt32LE(SR * 2, 28); b.writeUInt16LE(2, 32); b.writeUInt16LE(16, 34);
  b.write("data", 36); b.writeUInt32LE(s.length * 2, 40);
  for (let i = 0; i < s.length; i++) b.writeInt16LE(Math.round(Math.max(-1, Math.min(1, s[i])) * 32767), 44 + i * 2); return b; }

const lex = JSON.parse(readFileSync(join(here, "../../deck/voiceover/math-test/lexicon.json"), "utf8")); delete lex._note;
const PUNCT = /(\s*[;:,.!?¡¿—…"«»“”(){}\[\]]+\s*)+/g;
async function phonemesFor(sentence) {
  const pieces = [];
  const words = Object.keys(lex).sort((a, b) => b.length - a.length).map((w) => w.replace(/[.*+?^${}()|[\]\\]/g, "\\$&"));
  const re = new RegExp(`\\[([^\\]]+)\\]\\(/([^)]*)/\\)|\\b(${words.join("|")})('s)?\\b`, "g");
  let last = 0, m;
  while ((m = re.exec(sentence))) {
    if (m.index > last) pieces.push({ text: sentence.slice(last, m.index) });
    pieces.push({ ipa: m[2] ?? lex[m[3]] + (m[4] ? "z" : "") });
    last = m.index + m[0].length;
  }
  if (last < sentence.length) pieces.push({ text: sentence.slice(last) });
  let out = "";
  for (const p of pieces) {
    if (p.ipa !== undefined) { out += p.ipa; continue; }
    const text = p.text.replace(/\b(1[1-9]|20)(\d)(\d)\b/g, (m, a, b, c) => b === "0" ? (c === "0" ? `${a} hundred` : `${a} ${b === "0" ? "oh" : ""} ${c}`) : `${a} ${b}${c}`)
      .replace(/\b2019\b/g, "twenty nineteen");
    const say = async (seg) => { if (!seg.trim()) return seg.length ? " " : "";
      return (/^\s/.test(seg) ? " " : "") + (await phonemize(seg.trim(), "en-us")).join(" ") + (/\s$/.test(seg) ? " " : ""); };
    let i = 0;
    for (const mm of text.matchAll(PUNCT)) {
      if (mm.index > i) out += await say(text.slice(i, mm.index));
      out += mm[0]; i = mm.index + mm[0].length;
    }
    if (i < text.length) out += await say(text.slice(i));
  }
  return out.replace(/ʲ/g, "j").replace(/r/g, "ɹ").replace(/x/g, "k").replace(/ɬ/g, "l").replace(/ {2,}/g, " ").trim();
}

const nar = JSON.parse(readFileSync(join(here, "narration.json"), "utf8"));
const parts = [silence(LEAD)]; let t = LEAD; const timeline = { scenes: [], lines: [] }; const phon = [];
for (const [si, sc] of nar.scenes.entries()) {
  if (si > 0) { parts.push(silence(SCENE_GAP)); t += SCENE_GAP; }
  const sceneStart = Math.max(0, t - (si > 0 ? SCENE_GAP / 2 : LEAD));
  for (const [li, ln] of sc.lines.entries()) {
    if (li > 0) { parts.push(silence(LINE_GAP)); t += LINE_GAP; }
    const ph = await phonemesFor(ln.say);
    // per-line cache keyed on voice, speed and the exact phoneme string
    const key = createHash("sha1").update(voice + "|" + speed + "|" + ph).digest("hex").slice(0, 16);
    const cf = join(outDir, "cache", key + ".f32"); mkdirSync(join(outDir, "cache"), { recursive: true });
    let a;
    if (existsSync(cf)) { const b = readFileSync(cf); a = new Float32Array(b.buffer, b.byteOffset, b.length / 4).slice(); }
    else { const { input_ids } = tts.tokenizer(ph, { truncation: true });
      const audio = await tts.generate_from_ids(input_ids, { voice, speed });
      a = level(trim(new Float32Array(audio.audio))); writeFileSync(cf, Buffer.from(a.buffer)); }
    parts.push(a);
    const d = a.length / SR;
    timeline.lines.push({ scene: sc.id, start: +t.toFixed(3), end: +(t + d).toFixed(3), cap: ln.cap });
    phon.push(`${sc.id}.${li}\t${d.toFixed(2)}s\t${ph}`);
    console.log(sc.id, li, d.toFixed(2), "s");
    t += d;
    if (ln.hold) { parts.push(silence(ln.hold)); t += ln.hold; } // a held beat: prediction pauses, or time after a hard idea
  }
  timeline.scenes.push({ id: sc.id, start: +sceneStart.toFixed(3) });
}
parts.push(silence(TAIL)); t += TAIL;
timeline.scenes.push({ id: "end", start: +(t - TAIL + 0.3).toFixed(3) });
timeline.total = +t.toFixed(3);
const n = parts.reduce((a, p) => a + p.length, 0), out = new Float32Array(n);
let o = 0; for (const p of parts) { out.set(p, o); o += p.length; }
writeFileSync(join(outDir, "narration.wav"), wav16(out));
writeFileSync(join(outDir, "timeline.json"), JSON.stringify(timeline, null, 1));
writeFileSync(join(outDir, "phonemes.txt"), phon.join("\n") + "\n");
console.log("total", t.toFixed(2), "s");
