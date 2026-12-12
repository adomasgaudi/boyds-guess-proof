// Kokoro renders for the voice test (silent: writes WAVs, plays nothing).
// Usage: node render-kokoro.mjs <voice> [speed=0.95]  -> clips/kokoro-<voice>/L1.wav ...
// Uses the spoken-math lexicon path (C) from ../math-test/render.mjs, plus a few extra words in lexicon-extra.json.
import { readFileSync, writeFileSync, mkdirSync } from "node:fs";
import { join, dirname } from "node:path";
import { homedir } from "node:os";
import { pathToFileURL, fileURLToPath } from "node:url";
const here = dirname(fileURLToPath(import.meta.url));
const [voice = "af_heart", speedArg = "0.95"] = process.argv.slice(2);
const speed = Number(speedArg);
const nm = join(process.env.KOKORO_DIR || join(homedir(), ".claude", "kokoro-tts"), "node_modules");
const { env } = await import(pathToFileURL(join(nm, "@huggingface/transformers/dist/transformers.node.mjs")).href);
env.allowRemoteModels = false;
const { KokoroTTS } = await import(pathToFileURL(join(nm, "kokoro-js/dist/kokoro.js")).href);
const { phonemize } = await import(pathToFileURL(join(nm, "phonemizer/dist/phonemizer.js")).href);
const SR = 24000;
const silence = (ms) => new Float32Array(Math.round((SR * ms) / 1000));
function trim(a) { const thr = 0.01, pad = Math.round(SR * 0.06); let s = 0, e = a.length - 1;
  while (s < a.length && Math.abs(a[s]) < thr) s++; while (e > s && Math.abs(a[e]) < thr) e--;
  return a.subarray(Math.max(0, s - pad), Math.min(a.length, e + pad + 1)); }
function wav16(s) { const b = Buffer.alloc(44 + s.length * 2);
  b.write("RIFF", 0); b.writeUInt32LE(36 + s.length * 2, 4); b.write("WAVE", 8); b.write("fmt ", 12); b.writeUInt32LE(16, 16);
  b.writeUInt16LE(1, 20); b.writeUInt16LE(1, 22); b.writeUInt32LE(SR, 24); b.writeUInt32LE(SR * 2, 28); b.writeUInt16LE(2, 32); b.writeUInt16LE(16, 34);
  b.write("data", 36); b.writeUInt32LE(s.length * 2, 40);
  for (let i = 0; i < s.length; i++) b.writeInt16LE(Math.round(Math.max(-1, Math.min(1, s[i])) * 32767), 44 + i * 2); return b; }
const lex = { ...JSON.parse(readFileSync(join(here, "../math-test/lexicon.json"), "utf8")), ...JSON.parse(readFileSync(join(here, "lexicon-extra.json"), "utf8")) };
delete lex._note;
const PUNCT = /(\s*[;:,.!?¡¿—–…"«»“”(){}\[\]]+\s*)+/g;
async function phonemesFor(sentence) {
  const words = Object.keys(lex).sort((a, b) => b.length - a.length);
  const re = new RegExp(`(?<![\p{L}])(${words.join("|")})('s)?(?![\p{L}])`, "gu");
  const pieces = []; let last = 0, m;
  while ((m = re.exec(sentence))) { if (m.index > last) pieces.push({ text: sentence.slice(last, m.index) }); pieces.push({ ipa: lex[m[1]] + (m[2] ? "z" : "") }); last = m.index + m[0].length; }
  if (last < sentence.length) pieces.push({ text: sentence.slice(last) });
  let out = "";
  const say = async (seg) => { if (!seg.trim()) return seg.length ? " " : "";
    return (/^\s/.test(seg) ? " " : "") + (await phonemize(seg.trim(), "en-us")).join(" ") + (/\s$/.test(seg) ? " " : ""); };
  for (const p of pieces) {
    if (p.ipa !== undefined) { out += p.ipa; continue; }
    let i = 0;
    for (const mm of p.text.matchAll(PUNCT)) { if (mm.index > i) out += await say(p.text.slice(i, mm.index)); out += mm[0].replace(/[–—]/g, " "); i = mm.index + mm[0].length; }
    if (i < p.text.length) out += await say(p.text.slice(i));
  }
  return out.replace(/ʲ/g, "j").replace(/r/g, "ɹ").replace(/x/g, "k").replace(/ɬ/g, "l").replace(/ {2,}/g, " ").trim();
}
const lines = JSON.parse(readFileSync(join(here, "lines.json"), "utf8"));
if (process.env.DRY) { for (const l of lines) console.log(l.id, await phonemesFor(l.text)); process.exit(0); }
const tts = await KokoroTTS.from_pretrained("onnx-community/Kokoro-82M-v1.0-ONNX", { dtype: "q8", device: "cpu" });
const dir = join(here, "clips", `kokoro-${voice}`); mkdirSync(dir, { recursive: true });
const ph = [];
for (const l of lines) {
  const p = await phonemesFor(l.text); ph.push(`${l.id}\t${p}`);
  const { input_ids } = tts.tokenizer(p, { truncation: true });
  const audio = await tts.generate_from_ids(input_ids, { voice, speed });
  const a = trim(new Float32Array(audio.audio)); const out = new Float32Array(a.length + SR * 0.4); out.set(a, Math.round(SR * 0.2));
  writeFileSync(join(dir, `${l.id}.wav`), wav16(out)); console.log(voice, l.id, (out.length / SR).toFixed(1) + "s");
}
writeFileSync(join(dir, "phonemes.txt"), ph.join("\n") + "\n");
