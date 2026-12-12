// Sentence embeddings of every prompt, computed locally (all-MiniLM-L6-v2, fp32, mean pooling, unit length). Nothing is uploaded.
// Usage: node embed.mjs <path to node_modules/@huggingface/transformers entry> > emb.json
import { createRequire } from "module"; import { pathToFileURL } from "url";
const require = createRequire(import.meta.url);
const { pipeline, env } = await import(pathToFileURL(process.argv[2]).href);
const { L, SKIP } = require("./labels-v2.js");
const P = require("../prompts-raw-v2.json").prompts;
export const clean = (t) => t.replace(/^\[pasted\] /, "").replace(/^Spoken on a voice call, by a caller who may not know of the latest messages above:\s*/, "").trim();
const ids = P.map((_, i) => i).filter((i) => !SKIP.includes(i));
const f = await pipeline("feature-extraction", "Xenova/all-MiniLM-L6-v2", { dtype: "fp32" });
const out = { model: "Xenova/all-MiniLM-L6-v2 (fp32, mean pooling, normalised)", ids, text: [], label: [] };
for (const i of ids) {
  const t = clean(P[i].text) || "(screenshot)";
  const a = await f(t, { pooling: "mean", normalize: true });
  const b = await f(L[i][1].replace(" - ", ": ") + ". " + t, { pooling: "mean", normalize: true });
  out.text.push(Array.from(a.data, (x) => +x.toFixed(7))); out.label.push(Array.from(b.data, (x) => +x.toFixed(7)));
}
console.log(JSON.stringify(out));
