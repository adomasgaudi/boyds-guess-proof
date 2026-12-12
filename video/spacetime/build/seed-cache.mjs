// one-off: slice build/narration.wav into per-line cache files keyed like tts.mjs
import { readFileSync, writeFileSync, mkdirSync } from "node:fs"; import { createHash } from "node:crypto";
const wav = readFileSync("build/narration.wav"), SR = 24000, pcm = new Int16Array(wav.buffer, wav.byteOffset + 44, (wav.length - 44) / 2);
const tl = JSON.parse(readFileSync("build/timeline.json", "utf8")), ph = readFileSync("build/phonemes.txt", "utf8").trim().split("\n").map((l) => l.split("\t")[2]);
mkdirSync("build/cache", { recursive: true });
tl.lines.forEach((l, i) => { const s0 = Math.round(l.start * SR), s1 = s0 + Math.round((l.end - l.start) * SR); const a = new Float32Array(s1 - s0); for (let k = 0; k < a.length; k++) a[k] = pcm[s0 + k] / 32767;
  const key = createHash("sha1").update(ph[i] + "|af_heart|1").digest("hex").slice(0, 16); writeFileSync(`build/cache/${key}.f32`, Buffer.from(a.buffer)); });
console.log("seeded", tl.lines.length);
