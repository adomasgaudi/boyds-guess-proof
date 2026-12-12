// Piper renders for the voice test (silent: writes WAVs, plays nothing).
// Usage: node render-piper.mjs <model> <mode>
//   mode text : piper.exe 2023.11.14-2 reads the spoken script as plain text (its own espeak, no lexicon)
//   mode raw  : piper.exe reads the WRITTEN notation as pasted (control: what happens with no conversion)
//   mode lex  : the same Piper voice model, run from Node with onnxruntime, fed OUR phonemes (espeak "en" + lexicon).
//               piper.exe has no phoneme input, but the .onnx model takes phoneme ids, so the lexicon hook is ours.
// Writes clips/piper-<model>[-raw|-lex]/<id>.wav + phonemes.json.
import { readFileSync, writeFileSync, mkdirSync, existsSync } from "node:fs";
import { join, dirname } from "node:path";
import { homedir } from "node:os";
import { spawnSync } from "node:child_process";
import { pathToFileURL, fileURLToPath } from "node:url";
import { NM, spokenToPhonemes, loadLexicon, plain, dropped } from "./tts-lib.mjs";
const here = dirname(fileURLToPath(import.meta.url));
const [model = "en_GB-cori-high", mode = "text"] = process.argv.slice(2);
const VT = join(homedir(), ".claude", "voice-tools");
const onnx = join(VT, "piper-voices", `${model}.onnx`), cfg = JSON.parse(readFileSync(onnx + ".json", "utf8"));
const SR = cfg.audio.sample_rate, idmap = cfg.phoneme_id_map;
const lines = JSON.parse(readFileSync(join(here, "lines.json"), "utf8"));
const dir = join(here, "clips", `piper-${model}${mode === "text" ? "" : "-" + mode}`); mkdirSync(dir, { recursive: true });
const ph = {};
// Written notation as someone would paste it (HTML layout turned back into plain characters).
export const writtenPlain = (w) => w.replace(/<span class="house">(.*?)<\/span>/g, "house($1)")
  .replace(/<span class="binom"><span>(.*?)<\/span><span>(.*?)<\/span><\/span>/g, "($1 choose $2)")
  .replace(/<sup>(.*?)<\/sup>/g, "^{$1}").replace(/<sub>(.*?)<\/sub>/g, "_{$1}").replace(/<[^>]+>/g, "")
  .replace(/&gt;/g, ">").replace(/&lt;/g, "<").replace(/&amp;/g, "&").replace(/\s+/g, " ").trim();
function wav16(s) { const b = Buffer.alloc(44 + s.length * 2);
  b.write("RIFF", 0); b.writeUInt32LE(36 + s.length * 2, 4); b.write("WAVE", 8); b.write("fmt ", 12); b.writeUInt32LE(16, 16);
  b.writeUInt16LE(1, 20); b.writeUInt16LE(1, 22); b.writeUInt32LE(SR, 24); b.writeUInt32LE(SR * 2, 28); b.writeUInt16LE(2, 32); b.writeUInt16LE(16, 34);
  b.write("data", 36); b.writeUInt32LE(s.length * 2, 40);
  for (let i = 0; i < s.length; i++) b.writeInt16LE(Math.round(Math.max(-1, Math.min(1, s[i])) * 32767), 44 + i * 2); return b; }

if (mode === "text" || mode === "raw") {
  const exe = join(VT, "piper", "piper", "piper.exe");
  for (const l of lines) {
    const input = mode === "raw" ? writtenPlain(l.written) : plain(l.spoken), f = join(dir, `${l.id}.wav`);
    const r = spawnSync(exe, ["-m", onnx, "--debug", "-f", f], { input, encoding: "utf8" });
    if (r.status !== 0) throw new Error(r.stderr);
    // --debug prints "Converting N phoneme(s) to ids: <phonemes>" for each sentence (on stderr).
    const p = [...(r.stderr + r.stdout).matchAll(/Converting \d+ phoneme\(s\) to ids: (.*)/g)].map((m) => m[1].trim()).join(" ");
    ph[l.id] = { lang: cfg.espeak.voice, input, phonemes: p };
    console.log(model, mode, l.id, p.slice(0, 60));
  }
} else {
  const ort = await import(pathToFileURL(join(NM, "onnxruntime-node/dist/index.js")).href);
  const sess = await ort.InferenceSession.create(onnx);
  const lex = loadLexicon(), vocab = new Set(Object.keys(idmap));
  const { noise_scale, length_scale, noise_w } = cfg.inference;
  for (const l of lines) {
    // Piper's own front end uses raw espeak output: no kokoro-js fixes.
    const p = await spokenToPhonemes(l.spoken, { lang: cfg.espeak.voice, lex, fix: (s) => s });
    const parts = p.split(/(?<=[.!?])\s+/).filter(Boolean), chunks = [];
    for (const s of parts) {
      const ids = [...idmap["^"], ...idmap["_"]];
      for (const c of s) if (idmap[c]) ids.push(...idmap[c], ...idmap["_"]);
      ids.push(...idmap["$"]);
      const feeds = { input: new ort.Tensor("int64", BigInt64Array.from(ids.map(BigInt)), [1, ids.length]),
        input_lengths: new ort.Tensor("int64", BigInt64Array.from([BigInt(ids.length)]), [1]),
        scales: new ort.Tensor("float32", Float32Array.from([noise_scale, length_scale, noise_w]), [3]) };
      const out = await sess.run(feeds); const a = out[sess.outputNames[0]].data;
      chunks.push(Float32Array.from(a), new Float32Array(Math.round(SR * 0.2)));
    }
    const n = chunks.reduce((t, c) => t + c.length, 0), all = new Float32Array(n); let o = 0; for (const c of chunks) { all.set(c, o); o += c.length; }
    let peak = 0; for (const v of all) peak = Math.max(peak, Math.abs(v)); if (peak > 0.95) for (let i = 0; i < n; i++) all[i] *= 0.95 / peak;
    writeFileSync(join(dir, `${l.id}.wav`), wav16(all));
    ph[l.id] = { lang: cfg.espeak.voice, phonemes: p, dropped: dropped(p, vocab) };
    console.log(model, "lex", l.id, (n / SR).toFixed(1) + "s", ph[l.id].dropped.join(""));
  }
}
writeFileSync(join(dir, "phonemes.json"), JSON.stringify(ph, null, 1));
