// Kokoro renders for the voice test (silent: writes WAVs, plays nothing).
// Usage: node render-kokoro.mjs <voice> [firstId] [lastId] [speed=0.95]  -> clips/kokoro-<voice>/<id>.wav + phonemes.json
// US voices (a*) get en-us espeak + the US lexicon; UK voices (b*) get en-gb ("en") espeak + the UK lexicon,
// as kokoro-js itself does (fixed: the 9 Dec test fed UK voices US phonemes).
import { readFileSync, writeFileSync, mkdirSync, existsSync } from "node:fs";
import { join, dirname } from "node:path";
import { pathToFileURL, fileURLToPath } from "node:url";
import { NM, spokenToPhonemes, loadLexicon, dropped } from "./tts-lib.mjs";
const here = dirname(fileURLToPath(import.meta.url));
const [voice = "af_heart", first, lastId, speedArg = "0.95"] = process.argv.slice(2);
const speed = Number(speedArg), lang = voice[0] === "b" ? "en" : "en-us";
const { env } = await import(pathToFileURL(join(NM, "@huggingface/transformers/dist/transformers.node.mjs")).href);
env.allowRemoteModels = false;
const { KokoroTTS } = await import(pathToFileURL(join(NM, "kokoro-js/dist/kokoro.js")).href);
const SR = 24000;
function trim(a) { const thr = 0.01, pad = Math.round(SR * 0.06); let s = 0, e = a.length - 1;
  while (s < a.length && Math.abs(a[s]) < thr) s++; while (e > s && Math.abs(a[e]) < thr) e--;
  return a.subarray(Math.max(0, s - pad), Math.min(a.length, e + pad + 1)); }
export function wav16(s, sr) { const b = Buffer.alloc(44 + s.length * 2);
  b.write("RIFF", 0); b.writeUInt32LE(36 + s.length * 2, 4); b.write("WAVE", 8); b.write("fmt ", 12); b.writeUInt32LE(16, 16);
  b.writeUInt16LE(1, 20); b.writeUInt16LE(1, 22); b.writeUInt32LE(sr, 24); b.writeUInt32LE(sr * 2, 28); b.writeUInt16LE(2, 32); b.writeUInt16LE(16, 34);
  b.write("data", 36); b.writeUInt32LE(s.length * 2, 40);
  for (let i = 0; i < s.length; i++) b.writeInt16LE(Math.round(Math.max(-1, Math.min(1, s[i])) * 32767), 44 + i * 2); return b; }
const lex = loadLexicon();
let lines = JSON.parse(readFileSync(join(here, "lines.json"), "utf8"));
if (first) { const a = lines.findIndex((l) => l.id === first), b = lines.findIndex((l) => l.id === (lastId || first)); lines = lines.slice(a, b + 1); }
const tok = JSON.parse(readFileSync(join(NM, "@huggingface/transformers/.cache/onnx-community/Kokoro-82M-v1.0-ONNX/tokenizer.json"), "utf8"));
const vocab = new Set(Object.keys(tok.model.vocab));
const tts = await KokoroTTS.from_pretrained("onnx-community/Kokoro-82M-v1.0-ONNX", { dtype: "q8", device: "cpu" });
const dir = join(here, "clips", `kokoro-${voice}`); mkdirSync(dir, { recursive: true });
const pf = join(dir, "phonemes.json"); const ph = existsSync(pf) ? JSON.parse(readFileSync(pf, "utf8")) : {};
for (const l of lines) {
  const p = await spokenToPhonemes(l.spoken, { lang, lex });
  ph[l.id] = { lang, phonemes: p, dropped: dropped(p, vocab) };
  const { input_ids } = tts.tokenizer(p, { truncation: true });
  if (input_ids.dims.at(-1) >= 510) ph[l.id].truncated = true;
  const audio = await tts.generate_from_ids(input_ids, { voice, speed });
  const a = trim(new Float32Array(audio.audio)); const out = new Float32Array(a.length + SR * 0.4); out.set(a, Math.round(SR * 0.2));
  writeFileSync(join(dir, `${l.id}.wav`), wav16(out, SR)); console.log(voice, l.id, (out.length / SR).toFixed(1) + "s", ph[l.id].dropped.join("") || "");
  writeFileSync(pf, JSON.stringify(ph, null, 1));
}
