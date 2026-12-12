// Kokoro neural TTS -> 16-bit mono WAV, one per slide. Silent: writes files, plays nothing.
// Usage: node kokoro-wav.mjs <clipsDir> [voice=af_heart] [speed=0.95]
//   reads <clipsDir>/ids.txt and <id>.tts.txt (from split.js), writes <id>.wav (24 kHz) and prints
//   "<id> <seconds> s, peak <dBFS>, rms <dBFS>" for each.
// Kokoro comes from the existing install in %USERPROFILE%\.claude\kokoro-tts (kokoro-js 1.2.1, model
// onnx-community/Kokoro-82M-v1.0-ONNX q8 cached in its node_modules; voices ship inside kokoro-js).
// Override with KOKORO_DIR. Remote downloads are switched off, so a missing file fails instead of fetching.
import { readFileSync, writeFileSync } from "node:fs";
import { join } from "node:path";
import { homedir } from "node:os";
import { pathToFileURL } from "node:url";

const [clipsDir, voice = "af_heart", speedArg = "0.95"] = process.argv.slice(2);
if (!clipsDir) { console.error("usage: node kokoro-wav.mjs <clipsDir> [voice] [speed]"); process.exit(1); }
const speed = Number(speedArg);
const KOKORO_DIR = process.env.KOKORO_DIR || join(homedir(), ".claude", "kokoro-tts");
const nm = join(KOKORO_DIR, "node_modules");
const SR = 24000;
const silence = (ms) => new Float32Array(Math.round((SR * ms) / 1000));
const gapMs = Number(process.env.GAP_MS || 420); // pause between sentences
function trim(a) {
  const thr = 0.01, pad = Math.round(SR * 0.06);
  let s = 0, e = a.length - 1;
  while (s < a.length && Math.abs(a[s]) < thr) s++;
  while (e > s && Math.abs(a[e]) < thr) e--;
  return a.subarray(Math.max(0, s - pad), Math.min(a.length, e + pad + 1));
}
const db = (x) => (20 * Math.log10(Math.max(x, 1e-9))).toFixed(1);

function wav16(samples) {
  const buf = Buffer.alloc(44 + samples.length * 2);
  buf.write("RIFF", 0); buf.writeUInt32LE(36 + samples.length * 2, 4); buf.write("WAVE", 8);
  buf.write("fmt ", 12); buf.writeUInt32LE(16, 16); buf.writeUInt16LE(1, 20); buf.writeUInt16LE(1, 22);
  buf.writeUInt32LE(SR, 24); buf.writeUInt32LE(SR * 2, 28); buf.writeUInt16LE(2, 32); buf.writeUInt16LE(16, 34);
  buf.write("data", 36); buf.writeUInt32LE(samples.length * 2, 40);
  for (let i = 0; i < samples.length; i++) buf.writeInt16LE(Math.round(Math.max(-1, Math.min(1, samples[i])) * 32767), 44 + i * 2);
  return buf;
}

// Loudness: scale so the speech (20 ms windows above -45 dBFS) sits at -18 dBFS RMS on every slide,
// then a soft limiter above 0.7 keeps rare peaks under 0.94 (-0.5 dBFS) instead of clipping them.
function speechRms(a) {
  const w = SR / 50; let e = 0, k = 0;
  for (let i = 0; i + w <= a.length; i += w) {
    let s = 0; for (let j = i; j < i + w; j++) s += a[j] * a[j];
    if (s / w > 10 ** -4.5) { e += s; k += w; }
  }
  return Math.sqrt(e / Math.max(k, 1));
}
function level(a) {
  const g = 10 ** (-18 / 20) / speechRms(a), t = 0.7;
  for (let i = 0; i < a.length; i++) {
    const x = a[i] * g, m = Math.abs(x);
    a[i] = m <= t ? x : Math.sign(x) * (t + (0.94 - t) * Math.tanh((m - t) / (0.94 - t)));
  }
  return a;
}
function report(a) {
  let peak = 0, clip = 0; for (const x of a) { peak = Math.max(peak, Math.abs(x)); if (Math.abs(x) >= 0.999) clip++; }
  return `speech rms ${db(speechRms(a))} dBFS, peak ${db(peak)} dBFS, clipped ${clip}`;
}
function readWav(f) {
  const b = readFileSync(f), n = (b.length - 44) / 2, a = new Float32Array(n);
  for (let i = 0; i < n; i++) a[i] = b.readInt16LE(44 + 2 * i) / 32768;
  return a;
}
if (process.env.LEVEL_ONLY) {   // re-level WAVs already rendered, without loading the model
  for (const id of readFileSync(join(clipsDir, "ids.txt"), "utf8").split(/\r?\n/).filter(Boolean)) {
    const w = level(readWav(join(clipsDir, id + ".wav")));
    writeFileSync(join(clipsDir, id + ".wav"), wav16(w));
    console.log(id, report(w));
  }
  process.exit(0);
}
const { env } = await import(pathToFileURL(join(nm, "@huggingface/transformers/dist/transformers.node.mjs")).href);
env.allowRemoteModels = false;
const { KokoroTTS, TextSplitterStream } = await import(pathToFileURL(join(nm, "kokoro-js/dist/kokoro.js")).href);
const tts = await KokoroTTS.from_pretrained("onnx-community/Kokoro-82M-v1.0-ONNX", { dtype: "q8", device: "cpu" });

const ids = readFileSync(join(clipsDir, "ids.txt"), "utf8").split(/\r?\n/).filter(Boolean);
const only = process.env.ONLY ? new Set(process.env.ONLY.split(",")) : null;
for (const id of ids) {
  if (only && !only.has(id)) continue;
  const text = readFileSync(join(clipsDir, id + ".tts.txt"), "utf8");
  // One sentence at a time: Kokoro truncates input past ~510 phoneme tokens.
  const splitter = new TextSplitterStream();
  splitter.push(text); splitter.close();
  const parts = [silence(350)];
  const phon = [];
  for await (const { audio, phonemes } of tts.stream(splitter, { voice, speed })) {
    // Kokoro pads each sentence with ~0.4 s of near-silence at both ends, so sentence gaps came out ~1 s.
    // Trim each sentence to 60 ms either side of its speech, then add one fixed pause.
    parts.push(trim(new Float32Array(audio.audio)), silence(gapMs));
    phon.push(phonemes);
  }
  parts.push(silence(500));
  const n = parts.reduce((a, p) => a + p.length, 0);
  const out = new Float32Array(n);
  let o = 0; for (const p of parts) { out.set(p, o); o += p.length; }
  writeFileSync(join(clipsDir, id + ".wav"), wav16(level(out)));
  writeFileSync(join(clipsDir, id + ".phonemes.txt"), phon.join("\n"));
  console.log(`${id} ${(n / SR).toFixed(1)} s, ${report(out)}`);
}
