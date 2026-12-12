// Kokoro shoot-out: node kokoro-shoot.mjs <outRoot> <setupsJson>
// setup: {id, voice, speed, chunk: "sentence"|"paragraph", gap (s, between sentence chunks), misaki: bool}
import { readFileSync, writeFileSync, mkdirSync } from "node:fs";
import { join } from "node:path"; import { homedir } from "node:os"; import { pathToFileURL } from "node:url";
const [outRoot, setupsFile] = process.argv.slice(2);
const paras = JSON.parse(readFileSync(new URL("./paragraphs.json", import.meta.url), "utf8"));
const setups = JSON.parse(readFileSync(setupsFile, "utf8"));
const nm = join(homedir(), ".claude", "kokoro-tts", "node_modules");
const { env } = await import(pathToFileURL(join(nm, "@huggingface/transformers/dist/transformers.node.mjs")).href);
env.allowRemoteModels = false;
const { KokoroTTS } = await import(pathToFileURL(join(nm, "kokoro-js/dist/kokoro.js")).href);
const { phonemize } = await import(pathToFileURL(join(nm, "phonemizer/dist/phonemizer.js")).href);
const tts = await KokoroTTS.from_pretrained("onnx-community/Kokoro-82M-v1.0-ONNX", { dtype: "q8", device: "cpu" });
const SR = 24000;
const PUNCT = /(\s*[;:,.!?¡¿—…"«»“”(){}\[\]]+\s*)+/g;
const toMisaki = (p, lang) => p.replace(/eɪ/g, "A").replace(/aɪ/g, "I").replace(/aʊ/g, "W").replace(/ɔɪ/g, "Y")
  .replace(lang === "en-us" ? /oʊ/g : /əʊ/g, lang === "en-us" ? "O" : "Q").replace(/dʒ/g, "ʤ").replace(/tʃ/g, "ʧ");
async function phon(text, lang) {
  let out = "", i = 0;
  const say = async (s) => s.trim() ? (/^\s/.test(s) ? " " : "") + (await phonemize(s.trim(), lang)).join(" ") + (/\s$/.test(s) ? " " : "") : (s.length ? " " : "");
  text = text.replace(/[‘’]/g, "'");
  for (const m of text.matchAll(PUNCT)) { if (m.index > i) out += await say(text.slice(i, m.index)); out += m[0]; i = m.index + m[0].length; }
  if (i < text.length) out += await say(text.slice(i));
  return out.replace(/ʲ/g, "j").replace(/r/g, "ɹ").replace(/x/g, "k").replace(/ɬ/g, "l").replace(/ z(?=[;:,.!?—… ]|$)/g, "z").replace(/ {2,}/g, " ").trim();
}
function trim(a) { const thr = 0.01, pad = Math.round(SR * 0.03); let s = 0, e = a.length - 1;
  while (s < a.length && Math.abs(a[s]) < thr) s++; while (e > s && Math.abs(a[e]) < thr) e--;
  return a.slice(Math.max(0, s - pad), Math.min(a.length, e + pad + 1)); }
function wav16(s) { const b = Buffer.alloc(44 + s.length * 2);
  b.write("RIFF", 0); b.writeUInt32LE(36 + s.length * 2, 4); b.write("WAVE", 8); b.write("fmt ", 12); b.writeUInt32LE(16, 16);
  b.writeUInt16LE(1, 20); b.writeUInt16LE(1, 22); b.writeUInt32LE(SR, 24); b.writeUInt32LE(SR * 2, 28); b.writeUInt16LE(2, 32); b.writeUInt16LE(16, 34);
  b.write("data", 36); b.writeUInt32LE(s.length * 2, 40);
  let pk = 0; for (const x of s) pk = Math.max(pk, Math.abs(x)); const g = pk > 0 ? 0.89 / pk : 1;
  for (let i = 0; i < s.length; i++) b.writeInt16LE(Math.round(Math.max(-1, Math.min(1, s[i] * g)) * 32767), 44 + i * 2); return b; }
const splitSent = (p) => p.match(/[^.!?]+[.!?]+/g).map((s) => s.trim());
for (const st of setups) {
  const lang = st.voice.startsWith("b") ? "en" : "en-us"; const dir = join(outRoot, st.id); mkdirSync(dir, { recursive: true });
  const info = { ...st, engine: "kokoro-js 1.2.1 (Kokoro-82M v1.0 q8 ONNX, CPU)", paragraphs: [] };
  for (const [pi, p] of paras.entries()) {
    const chunks = st.chunk === "paragraph" ? [p] : splitSent(p);
    const parts = [], t0 = performance.now(); let maxTok = 0;
    for (const [ci, c] of chunks.entries()) {
      let ph = await phon(c, lang); if (st.misaki) ph = toMisaki(ph, lang);
      const { input_ids } = tts.tokenizer(ph, { truncation: true }); maxTok = Math.max(maxTok, input_ids.dims.at(-1));
      if (input_ids.dims.at(-1) >= 510) throw new Error(`${st.id} P${pi + 1} chunk ${ci} too long`);
      const a = trim(new Float32Array((await tts.generate_from_ids(input_ids, { voice: st.voice, speed: st.speed })).audio));
      if (ci > 0) parts.push(new Float32Array(Math.round(SR * st.gap))); parts.push(a);
    }
    const synth = (performance.now() - t0) / 1000;
    const n = parts.reduce((s, x) => s + x.length, 0), out = new Float32Array(n + Math.round(SR * 0.3)); let o = Math.round(SR * 0.15);
    for (const x of parts) { out.set(x, o); o += x.length; }
    writeFileSync(join(dir, `P${pi + 1}.wav`), wav16(out));
    info.paragraphs.push({ p: pi + 1, synth_s: +synth.toFixed(2), maxTokens: maxTok, chunks: chunks.length });
    console.log(st.id, `P${pi + 1}`, (out.length / SR).toFixed(2) + "s", "synth", synth.toFixed(2), "tok", maxTok);
  }
  writeFileSync(join(dir, "setup.json"), JSON.stringify(info, null, 1));
}
