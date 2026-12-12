// Math-speech test renders with Kokoro (silent: writes WAVs, plays nothing).
// Usage: node render.mjs [voice=af_heart] [speed=0.95]
// For each pN.orig.txt and pN.spoken.txt it writes:
//   pN.A-orig.wav      original text, exactly as the current pipeline sends it (split.js subs, plain Kokoro)
//   pN.B-spoken.wav    spoken-math rewrite, plain Kokoro (inline [x](/ipa/) markers reduced to their text)
//   pN.C-spoken-lex.wav  spoken-math rewrite + pronunciation lexicon (lexicon.json) + inline [x](/ipa/) overrides,
//                      injected at the phoneme level (kokoro-js 1.2.1 has no override syntax of its own)
// plus <name>.phonemes.txt (what the model was actually given) and a summary in results.tsv.
import { readFileSync, writeFileSync, readdirSync } from "node:fs";
import { join, dirname } from "node:path";
import { homedir } from "node:os";
import { pathToFileURL, fileURLToPath } from "node:url";

const here = dirname(fileURLToPath(import.meta.url));
const [voice = "af_heart", speedArg = "0.95"] = process.argv.slice(2);
const speed = Number(speedArg);
const nm = join(process.env.KOKORO_DIR || join(homedir(), ".claude", "kokoro-tts"), "node_modules");
const { env } = await import(pathToFileURL(join(nm, "@huggingface/transformers/dist/transformers.node.mjs")).href);
env.allowRemoteModels = false;
const { KokoroTTS, TextSplitterStream } = await import(pathToFileURL(join(nm, "kokoro-js/dist/kokoro.js")).href);
const { phonemize } = await import(pathToFileURL(join(nm, "phonemizer/dist/phonemizer.js")).href);
if (process.env.DRY) { globalThis.__dry = true; }
const tts = process.env.DRY ? null : await KokoroTTS.from_pretrained("onnx-community/Kokoro-82M-v1.0-ONNX", { dtype: "q8", device: "cpu" });

const SR = 24000, gapMs = 420;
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

// The same pronunciation subs as split.js (what the current pipeline sends).
const subs = [[/Łukasiewicz/g, 'Wookashevitch'], [/Hájek/g, 'Hi-yek'], [/↦/g, ' goes to '], [/−/g, ' minus '], [/×/g, ' times '],
  [/·/g, ' times '], [/√/g, 'root '], [/²/g, ' squared'], [/½/g, ' one half'], [/¾/g, ' three quarters'], [/≠/g, ' is not '],
  [/…/g, ', and so on'], [/’/g, "'"], [/“|”/g, '"'], [/—|–/g, ', '], [/ {2,}/g, ' ']];
const current = (t) => { subs.forEach(([a, b]) => { t = t.replace(a, b); }); return t.trim(); };
const plain = (t) => t.replace(/\[([^\]]+)\]\(\/[^)]*\/\)/g, "$1");

const lex = JSON.parse(readFileSync(join(here, "lexicon.json"), "utf8")); delete lex._note;
const PUNCT = /(\s*[;:,.!?¡¿—…"«»“”(){}\[\]]+\s*)+/g;   // kokoro-js passes punctuation through unphonemized
async function phonemesFor(sentence) {
  // 1) inline overrides and lexicon words become fixed IPA pieces; 2) everything else goes through espeak as kokoro-js does.
  const pieces = []; let rest = sentence;
  const words = Object.keys(lex).sort((a, b) => b.length - a.length).map((w) => w.replace(/[.*+?^${}()|[\]\\]/g, "\\$&"));
  const re = new RegExp(`\\[([^\\]]+)\\]\\(/([^)]*)/\\)|\\b(${words.join("|")})('s)?\\b`, "g");
  let last = 0, m;
  while ((m = re.exec(rest))) {
    if (m.index > last) pieces.push({ text: rest.slice(last, m.index) });
    pieces.push({ ipa: m[2] ?? lex[m[3]] + (m[4] ? "z" : "") });
    last = m.index + m[0].length;
  }
  if (last < rest.length) pieces.push({ text: rest.slice(last) });
  let out = "";
  for (const p of pieces) {
    if (p.ipa !== undefined) { out += p.ipa; continue; }
    // Years as kokoro-js says them ("2019" -> "20 19"), since its own normaliser is bypassed here.
    const text = p.text.replace(/\b(1[1-9]|20)(\d)(\d)\b/g, (m, a, b, c) => b === "0" ? (c === "0" ? `${a} hundred` : `${a} oh ${c}`) : `${a} ${b}${c}`);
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

async function render(text, mode) {
  const splitter = new TextSplitterStream(); splitter.push(text); splitter.close();
  const parts = [silence(350)], phon = [];
  if (mode === "plain") {
    for await (const { audio, phonemes } of tts.stream(splitter, { voice, speed })) { parts.push(trim(new Float32Array(audio.audio)), silence(gapMs)); phon.push(phonemes); }
  } else {
    for (const s of [...splitter]) {
      const ph = await phonemesFor(s);
      const { input_ids } = tts.tokenizer(ph, { truncation: true });
      const audio = await tts.generate_from_ids(input_ids, { voice, speed });
      parts.push(trim(new Float32Array(audio.audio)), silence(gapMs)); phon.push(ph);
    }
  }
  parts.push(silence(500));
  const n = parts.reduce((a, p) => a + p.length, 0), out = new Float32Array(n);
  let o = 0; for (const p of parts) { out.set(p, o); o += p.length; }
  return { wav: wav16(level(out)), secs: n / SR, phon: phon.join("\n") };
}

if (process.env.DRY) { for (const f of readdirSync(here).filter((f) => /.spoken.txt$/.test(f)).sort()) { const sp = new TextSplitterStream(); sp.push(readFileSync(join(here, f), "utf8")); sp.close(); for (const x of [...sp]) console.log(await phonemesFor(x)); } process.exit(0); }
const rows = [["clip", "seconds", "words", "words_per_min", "text_sent"]];
const ids = readdirSync(here).filter((f) => /^p\d+\.orig\.txt$/.test(f)).map((f) => f.split(".")[0]).sort();
for (const id of ids) {
  const orig = readFileSync(join(here, `${id}.orig.txt`), "utf8"), spoken = readFileSync(join(here, `${id}.spoken.txt`), "utf8");
  for (const [name, text, mode] of [[`${id}.A-orig`, current(orig), "plain"], [`${id}.B-spoken`, plain(spoken).trim(), "plain"], [`${id}.C-spoken-lex`, spoken.trim(), "lex"]]) {
    const r = await render(text, mode);
    writeFileSync(join(here, name + ".wav"), r.wav);
    writeFileSync(join(here, name + ".phonemes.txt"), r.phon + "\n");
    const words = plain(text).split(/\s+/).filter(Boolean).length;
    rows.push([name, r.secs.toFixed(1), words, (words / (r.secs / 60)).toFixed(0), text.replace(/\s+/g, " ")]);
    console.log(name, r.secs.toFixed(1), "s");
  }
}
writeFileSync(join(here, "results.tsv"), rows.map((r) => r.join("\t")).join("\n") + "\n");
