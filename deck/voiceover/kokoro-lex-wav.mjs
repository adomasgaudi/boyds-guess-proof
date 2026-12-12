// Kokoro clips with the pronunciation lexicon applied at the phoneme level (method from math-test/render.mjs).
// Silent: writes WAVs, plays nothing. Usage: node kokoro-lex-wav.mjs <clipsDir> [voice=af_heart] [speed=0.95] [extraLexicon.json]
// Also writes <id>.times.json: the start time (s) of every sentence, for timing slide animations to the voice.
// Reads <clipsDir>/ids.txt and <id>.tts.txt (from split.js, but give it the UNsubstituted text: names are handled here).
// Writes <id>.wav (24 kHz 16-bit, levelled to -18 dBFS speech RMS, 0.42 s between sentences) and <id>.phonemes.txt.
// DRY=1: only print the phonemes.
import { readFileSync, writeFileSync, existsSync } from "node:fs";
import { join, dirname } from "node:path";
import { homedir } from "node:os";
import { pathToFileURL, fileURLToPath } from "node:url";
const here = dirname(fileURLToPath(import.meta.url));
const [clipsDir, voice = "af_heart", speedArg = "0.95", extraLex] = process.argv.slice(2);
const speed = Number(speedArg);
const nm = join(process.env.KOKORO_DIR || join(homedir(), ".claude", "kokoro-tts"), "node_modules");
const { env } = await import(pathToFileURL(join(nm, "@huggingface/transformers/dist/transformers.node.mjs")).href);
env.allowRemoteModels = false;
const { KokoroTTS, TextSplitterStream } = await import(pathToFileURL(join(nm, "kokoro-js/dist/kokoro.js")).href);
const { phonemize } = await import(pathToFileURL(join(nm, "phonemizer/dist/phonemizer.js")).href);
const tts = process.env.DRY ? null : await KokoroTTS.from_pretrained("onnx-community/Kokoro-82M-v1.0-ONNX", { dtype: "q8", device: "cpu" });
const SR = 24000, gapMs = Number(process.env.GAP_MS || 420); // GAP_MS: pause between sentences
const silence = (ms) => new Float32Array(Math.round((SR * ms) / 1000));
function trim(a) { const thr = 0.01, pad = Math.round(SR * 0.06); let s = 0, e = a.length - 1;
  while (s < a.length && Math.abs(a[s]) < thr) s++; while (e > s && Math.abs(a[e]) < thr) e--;
  return a.subarray(Math.max(0, s - pad), Math.min(a.length, e + pad + 1)); }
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
const lex = JSON.parse(readFileSync(join(here, "math-test", "lexicon.json"), "utf8"));
if (extraLex) Object.assign(lex, JSON.parse(readFileSync(extraLex, "utf8")));
for (const k of Object.keys(lex)) if (k.startsWith("_")) delete lex[k];
const PUNCT = /(\s*[;:,.!?¡¿—…"«»“”(){}\[\]]+\s*)+/g;
async function phonemesFor(sentence) {
  const pieces = []; const words = Object.keys(lex).sort((a, b) => b.length - a.length).map((w) => w.replace(/[.*+?^${}()|[\]\\]/g, "\\$&"));
  const re = new RegExp(`\\[([^\\]]+)\\]\\(/([^)]*)/\\)|(?<![\\p{L}])(${words.join("|")})('s)?(?![\\p{L}])`, "gu");
  let last = 0, m;
  while ((m = re.exec(sentence))) { if (m.index > last) pieces.push({ text: sentence.slice(last, m.index) });
    { const w = m[2] ?? lex[m[3]]; pieces.push({ ipa: w + (m[4] ? (/(s|z|ʃ|ʒ|tʃ|dʒ)$/.test(w) ? "ɪz" : "z") : "") }); } last = m.index + m[0].length; }
  if (last < sentence.length) pieces.push({ text: sentence.slice(last) });
  let out = "";
  for (const p of pieces) {
    if (p.ipa !== undefined) { out += p.ipa; continue; }
    const say = async (seg) => { if (!seg.trim()) return seg.length ? " " : "";
      return (/^\s/.test(seg) ? " " : "") + (await phonemize(seg.trim(), "en-us")).join(" ") + (/\s$/.test(seg) ? " " : ""); };
    let i = 0;
    for (const mm of p.text.matchAll(PUNCT)) { if (mm.index > i) out += await say(p.text.slice(i, mm.index)); out += mm[0]; i = mm.index + mm[0].length; }
    if (i < p.text.length) out += await say(p.text.slice(i));
  }
  return out.replace(/ʲ/g, "j").replace(/r/g, "ɹ").replace(/x/g, "k").replace(/ɬ/g, "l").replace(/ {2,}/g, " ").trim();
}
const ids = readFileSync(join(clipsDir, "ids.txt"), "utf8").split(/\r?\n/).filter(Boolean);
for (const id of ids) {
  const text = readFileSync(join(clipsDir, `${id}.tts.txt`), "utf8").trim();
  const splitter = new TextSplitterStream(); splitter.push(text); splitter.close();
  const parts = [silence(350)], phon = [], times = []; let at = 350 / 1000;
  for (const s of [...splitter]) {
    const ph = await phonemesFor(s); phon.push(ph);
    if (tts) { const { input_ids } = tts.tokenizer(ph, { truncation: true });
      const audio = await tts.generate_from_ids(input_ids, { voice, speed }); const a = trim(new Float32Array(audio.audio)); times.push({ start: +at.toFixed(2), text: s }); at += a.length / SR + gapMs / 1000; parts.push(a, silence(gapMs)); }
  }
  writeFileSync(join(clipsDir, `${id}.phonemes.txt`), phon.join("\n") + "\n");
  if (!tts) { console.log(id, phon.join(" | ")); continue; }
  parts.push(silence(500));
  const n = parts.reduce((a, p) => a + p.length, 0), out = new Float32Array(n); let o = 0; for (const p of parts) { out.set(p, o); o += p.length; }
  level(out); let pk = 0; for (const x of out) pk = Math.max(pk, Math.abs(x));
  writeFileSync(join(clipsDir, `${id}.wav`), wav16(out));
  writeFileSync(join(clipsDir, `${id}.times.json`), JSON.stringify({ total: +(n / SR).toFixed(2), sentences: times }));
  const words = text.split(/\s+/).length;
  console.log(id, (n / SR).toFixed(1) + " s", Math.round(words / (n / SR / 60)) + " wpm", "peak " + (20 * Math.log10(pk)).toFixed(1) + " dBFS");
}
