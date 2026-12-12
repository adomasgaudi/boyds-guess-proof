// Renders the 16 hard lines through one maths pipeline with Kokoro (silent: writes WAVs, plays nothing).
// Usage: node render.mjs <pipeline> [ids...]   pipelines: see P below.  -> clips/<pipeline>/<id>.wav + lines.json
import { readFileSync, writeFileSync, mkdirSync, existsSync } from "node:fs";
import { join, dirname } from "node:path";
import { pathToFileURL, fileURLToPath } from "node:url";
import { NM, spokenToPhonemes, loadLexicon, dropped } from "../voice-test/tts-lib.mjs";
import { lineToParts } from "./pipeline.mjs";
const here = dirname(fileURLToPath(import.meta.url));

export const P = {
  "M1-sre-raw": { voice: "af_heart", mode: "raw", chunked: true, mathSpeed: 0.85, proseSpeed: 0.95, desc: "Screen-reader engine alone: SRE ClearSpeak wording, letters forced, its pauses as real silences" },
  "M2-lecturer-chunked": { voice: "af_heart", mode: "lecturer", chunked: true, mathSpeed: 0.82, proseSpeed: 0.95, desc: "SRE + lecturer rules; formulas slower (0.82) and cut into phrases with real pauses" },
  "M3-lecturer-onepass": { voice: "af_heart", mode: "lecturer", chunked: false, speed: 0.86, desc: "Same words as M2, but each sentence in one breath; pauses become commas" },
  "M5-lecturer-misaki": { voice: "af_heart", mode: "lecturer", chunked: true, mathSpeed: 0.82, proseSpeed: 0.95, misaki: true, desc: "M2, with phonemes in Kokoro's own training alphabet (misaki: eɪ→A, aɪ→I, oʊ→O, dʒ→ʤ …)" },
  "M4-lecturer-uk": { voice: "bm_george", mode: "lecturer", chunked: true, mathSpeed: 0.82, proseSpeed: 0.95, desc: "M2 with a British male voice (zed, nought)" },
};
const name = process.argv[2], only = process.argv.slice(3);
const cfg = P[name]; if (!cfg) throw new Error("pipeline? " + Object.keys(P).join(" "));
const lang = cfg.voice[0] === "b" ? "en" : "en-us";
const SR = 24000;
const trim = (a) => { const thr = 0.01, pad = Math.round(SR * 0.04); let s = 0, e = a.length - 1;
  while (s < a.length && Math.abs(a[s]) < thr) s++; while (e > s && Math.abs(a[e]) < thr) e--;
  return a.subarray(Math.max(0, s - pad), Math.min(a.length, e + pad + 1)); };
const wav16 = (s) => { const b = Buffer.alloc(44 + s.length * 2);
  b.write("RIFF", 0); b.writeUInt32LE(36 + s.length * 2, 4); b.write("WAVE", 8); b.write("fmt ", 12); b.writeUInt32LE(16, 16);
  b.writeUInt16LE(1, 20); b.writeUInt16LE(1, 22); b.writeUInt32LE(SR, 24); b.writeUInt32LE(SR * 2, 28); b.writeUInt16LE(2, 32); b.writeUInt16LE(16, 34);
  b.write("data", 36); b.writeUInt32LE(s.length * 2, 40);
  for (let i = 0; i < s.length; i++) b.writeInt16LE(Math.round(Math.max(-1, Math.min(1, s[i])) * 32767), 44 + i * 2); return b; };

// Line -> chunks [{script, speed, pauseAfter}] (chunked) or one script (one pass).
// Kokoro v1.0 was trained on misaki phonemes, where diphthongs and affricates are ONE symbol each (A = eɪ, I = aɪ, O = oʊ,
// W = aʊ, Y = ɔɪ, Q = əʊ, ʤ, ʧ). kokoro-js feeds espeak's two-symbol spellings instead; this maps them back.
export const toMisaki = (p, lang) => p.replace(/eɪ/g, "A").replace(/aɪ/g, "I").replace(/aʊ/g, "W").replace(/ɔɪ/g, "Y")
  .replace(lang === "en-us" ? /oʊ/g : /əʊ/g, lang === "en-us" ? "O" : "Q").replace(/dʒ/g, "ʤ").replace(/tʃ/g, "ʧ");
export function plan(parts, cfg) {
  const chunks = []; let cur = null;
  const flush = (pause) => { if (cur && cur.script.trim()) { cur.pauseAfter = pause; chunks.push(cur); } cur = null; };
  parts.forEach((p, i) => {
    const speed = cfg.chunked ? (p.math ? cfg.mathSpeed : cfg.proseSpeed) : cfg.speed;
    const end = p.punct || "";
    const endPause = /[.;:]/.test(p.punct || "") ? 550 : p.punct === "," ? 320 : 180;
    const pieces = cfg.chunked ? p.text.split(/\s*‖(\d+)‖\s*/) : [p.text.replace(/\s*‖\d+‖\s*/g, ", ")];
    for (let k = 0; k < pieces.length; k += 2) {
      if (cfg.chunked && k > 0) flush(Math.round(Number(pieces[k - 1]) * 1.2));
      // A phrase carried over from the previous part (prose "And", "Its root") joins this one; the slower speed wins.
      cur ||= { script: "", speed }; cur.speed = Math.min(cur.speed, speed); cur.script += (cur.script ? " " : "") + pieces[k];
    }
    if (cur) cur.script += end;
    // Chunked: a part ends its phrase only at punctuation, or where a formula with inner pauses meets the next part.
    const next = parts[i + 1];
    const keepGoing = cfg.chunked ? !p.punct && !(p.math && /‖/.test(p.text) && next?.math) : !/[.;:]/.test(p.punct || "");
    if (!keepGoing || i === parts.length - 1) flush(endPause);
  });
  flush(0);
  // Never end a phrase on a small word ("lim inf of," / "times," / "equal to,"): Kokoro stresses the last word of a call
  // ("infov"), so such a phrase is joined to the next one and that pause is dropped.
  const WEAK = /\b(of|to|the|by|over|times|and|is|a|an|from|with|than|or|at|in|plus|minus|equals)[,]?$/i;
  for (let k = chunks.length - 2; k >= 0; k--) if (WEAK.test(chunks[k].script.trim()) && !/[.;:]$/.test(chunks[k].script.trim())) {
    const a = chunks[k], b = chunks.splice(k + 1, 1)[0];
    a.script = a.script.trim().replace(/,$/, "") + " " + b.script; a.speed = Math.min(a.speed, b.speed); a.pauseAfter = b.pauseAfter;
  }
  // Kokoro gives a phrase-final fall at the end of every call: end non-final pieces with a comma so they rise/continue.
  for (const c of chunks) c.script = c.script.replace(/\s+/g, " ").trim().replace(/[,]?$/, (m) => /[.!?;:]$/.test(c.script.trim()) ? "" : ",");
  if (chunks.length) chunks.at(-1).script = chunks.at(-1).script.replace(/,$/, ".");
  return chunks;
}

if (process.argv[1] && fileURLToPath(import.meta.url) === process.argv[1]) {
  const { env } = await import(pathToFileURL(join(NM, "@huggingface/transformers/dist/transformers.node.mjs")).href);
  env.allowRemoteModels = false;
  const { KokoroTTS } = await import(pathToFileURL(join(NM, "kokoro-js/dist/kokoro.js")).href);
  const lex = loadLexicon(join(here, "..", "voice-test", "lexicon.json"));
  const tok = JSON.parse(readFileSync(join(NM, "@huggingface/transformers/.cache/onnx-community/Kokoro-82M-v1.0-ONNX/tokenizer.json"), "utf8"));
  const vocab = new Set(Object.keys(tok.model.vocab));
  const tts = await KokoroTTS.from_pretrained("onnx-community/Kokoro-82M-v1.0-ONNX", { dtype: "q8", device: "cpu" });
  const L = JSON.parse(readFileSync(join(here, "lines-tex.json"), "utf8")); delete L._note;
  const dir = join(here, "clips", name); mkdirSync(dir, { recursive: true });
  const jf = join(dir, "lines.json"); const out = existsSync(jf) ? JSON.parse(readFileSync(jf, "utf8")) : {};
  for (const [id, src] of Object.entries(L)) {
    if (only.length && !only.includes(id)) continue;
    const parts = await lineToParts(src, { mode: cfg.mode, lang });
    const chunks = plan(parts, cfg); const audio = [new Float32Array(Math.round(SR * 0.2))];
    for (const c of chunks) {
      c.phonemes = await spokenToPhonemes(c.script, { lang, lex }); if (cfg.misaki) c.phonemes = toMisaki(c.phonemes, lang); c.dropped = dropped(c.phonemes, vocab);
      const { input_ids } = tts.tokenizer(c.phonemes, { truncation: true });
      const a = await tts.generate_from_ids(input_ids, { voice: cfg.voice, speed: c.speed });
      audio.push(trim(new Float32Array(a.audio)), new Float32Array(Math.round(SR * c.pauseAfter / 1000)));
    }
    audio.push(new Float32Array(Math.round(SR * 0.2)));
    const n = audio.reduce((s, a) => s + a.length, 0), all = new Float32Array(n); let o = 0; for (const a of audio) { all.set(a, o); o += a.length; }
    writeFileSync(join(dir, `${id}.wav`), wav16(all));
    out[id] = { src, sre: parts.filter((p) => p.math).map((p) => p.sre), chunks, seconds: +(n / SR).toFixed(2) };
    writeFileSync(jf, JSON.stringify(out, null, 1));
    console.log(name, id, (n / SR).toFixed(1) + "s", chunks.length + " chunks", chunks.flatMap((c) => c.dropped).join(""));
  }
}
