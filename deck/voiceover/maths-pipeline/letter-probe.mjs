// How long Kokoro holds a letter vowel, espeak spelling (ˈeɪ) vs misaki spelling (ˈA). Writes nothing, plays nothing.
import { join } from "node:path"; import { pathToFileURL } from "node:url"; import { NM } from "../voice-test/tts-lib.mjs";
const { env } = await import(pathToFileURL(join(NM, "@huggingface/transformers/dist/transformers.node.mjs")).href); env.allowRemoteModels = false;
const { KokoroTTS } = await import(pathToFileURL(join(NM, "kokoro-js/dist/kokoro.js")).href);
const tts = await KokoroTTS.from_pretrained("onnx-community/Kokoro-82M-v1.0-ONNX", { dtype: "q8", device: "cpu" });
const voiced = (a) => { let n = 0; const w = 480; for (let i = 0; i + w <= a.length; i += w) { let s = 0; for (let j = i; j < i + w; j++) s += a[j] * a[j]; if (Math.sqrt(s / w) > 0.01) n++; } return n * 20; };
for (const [label, ph] of [["article", "ænd ə ɪz nˈɑt ˈikwəl tə bˈi."], ["ˈeɪ", "ænd ˈeɪ ɪz nˈɑt ˈikwəl tə bˈi."], ["ˈA", "ænd ˈA ɪz nˈɑt ˈikwəl tə bˈi."],
  ["ˈAː", "ænd ˈAː ɪz nˈɑt ˈikwəl tə bˈi."], ["ˈeːɪ", "ænd ˈeːɪ ɪz nˈɑt ˈikwəl tə bˈi."], ["ˈeɪː", "ænd ˈeɪː ɪz nˈɑt ˈikwəl tə bˈi."], ["ˈA,", "ænd ˈA, ɪz nˈɑt ˈikwəl tə bˈi."], ["ˈAːː", "ænd ˈAːː ɪz nˈɑt ˈikwəl tə bˈi."]]) {
  const r = []; for (const sp of [0.82, 0.95]) { const { input_ids } = tts.tokenizer(ph); const a = await tts.generate_from_ids(input_ids, { voice: "af_heart", speed: sp }); r.push(voiced(new Float32Array(a.audio))); }
  console.log(label.padEnd(24), r.join(" / "), "ms voiced (speed .82 / .95)");
}
