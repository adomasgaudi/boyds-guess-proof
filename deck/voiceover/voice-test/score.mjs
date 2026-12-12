// Scores every engine on every check in lines.json, from the phonemes each engine was GIVEN (not from listening).
// Writes scores.json. Usage: node score.mjs
import { readFileSync, writeFileSync, existsSync, readdirSync } from "node:fs";
import { createRequire } from "node:module";
const gaps = createRequire(import.meta.url)("./gaps.cjs");
const lines = JSON.parse(readFileSync("lines.json", "utf8"));
// Compare like with like: drop length marks and secondary stress, fold notational variants of the same sound.
export const norm = (s) => s.replace(/[ːˌ]/g, "").replace(/ɚ/g, "əɹ").replace(/ɐ/g, "ə").replace(/ᵻ/g, "ɪ").replace(/ɾ/g, "t")
  .replace(/r/g, "ɹ").replace(/g/g, "ɡ").replace(/a(?![ɪʊ])/g, "æ").replace(/\s+/g, " ").trim();
const engines = readdirSync("clips").filter((d) => existsSync(`clips/${d}/phonemes.json`));
const dry = JSON.parse(readFileSync("phonemes-dry.json", "utf8"));
const out = { engines: {}, baselines: {} };
const scoreSet = (getPh) => { const r = {}; let pass = 0, total = 0;
  for (const l of lines) { const p = norm(getPh(l.id) || ""); r[l.id] = l.checks.map((c) => { const ok = new RegExp(c.re.replace(/a(?![ɪʊ])/g, "æ"), "u").test(p); total++; if (ok) pass++; return ok; }); }
  return { pass, total, byLine: r }; };
for (const e of engines) {
  const ph = JSON.parse(readFileSync(`clips/${e}/phonemes.json`, "utf8"));
  const s = scoreSet((id) => ph[id]?.phonemes);
  s.audio = {}; for (const l of lines) { const f = `clips/${e}/${l.id}.wav`; if (existsSync(f)) s.audio[l.id] = { ...gaps(f), nph: norm(ph[l.id].phonemes).replace(/[ˈ ,.;:!?]/g, "").length, dropped: ph[l.id].dropped || [] }; }
  // Speech-rate sanity check (phonemes per second of voiced audio): a line far off this voice's median may be garbled or cut.
  const rates = Object.values(s.audio).map((a) => a.nph / a.speech).sort((a, b) => a - b), med = rates[rates.length >> 1];
  for (const a of Object.values(s.audio)) { a.rate = +(a.nph / a.speech).toFixed(1); a.rateFlag = a.rate > med * 1.35 || a.rate < med / 1.35; }
  s.medianRate = +med.toFixed(1);
  // Round trip: what a speech recogniser (whisper.cpp small.en, no prompt) wrote down from the AUDIO.
  // Only checks with a normal spelling have an `asr` pattern; names are shown, not scored (ASR spells rare names freely).
  s.asr = { pass: 0, total: 0, byLine: {}, text: {} };
  for (const l of lines) { const f = `clips/${e}/${l.id}.wav.txt`; const t = existsSync(f) ? readFileSync(f, "utf8").replace(/\s+/g, " ").trim() : "";
    s.asr.text[l.id] = t; const tt = t.normalize("NFC");
    s.asr.byLine[l.id] = l.checks.map((c) => { if (!c.asr) return null; const ok = new RegExp(c.asr, "iu").test(tt); s.asr.total++; if (ok) s.asr.pass++; return ok; }); }
  out.engines[e] = s;
}
for (const k of ["espeak-en-us", "espeak-en-gb", "lex-en-us", "lex-en-gb"]) out.baselines[k] = scoreSet((id) => dry[id][k]);
writeFileSync("scores.json", JSON.stringify(out, null, 1));
for (const [e, s] of Object.entries({ ...out.engines, ...out.baselines })) console.log(e.padEnd(32), `${s.pass}/${s.total}`, s.asr ? `asr ${s.asr.pass}/${s.asr.total}` : "",
  s.audio ? "rate " + s.medianRate + " flags: " + Object.entries(s.audio).filter(([, a]) => a.rateFlag || a.dropped.length).map(([id, a]) => id + "(" + a.rate + ")").join(" ") : "");
// Which checks fail where (for the notes)
const fails = {}; for (const [e, s] of Object.entries({ ...out.engines, ...out.baselines })) for (const l of lines) s.byLine[l.id].forEach((ok, i) => { if (!ok) (fails[`${l.id} ${l.checks[i].t}`] ||= []).push(e); });
for (const [k, v] of Object.entries(fails)) console.log("FAIL", k.padEnd(40), v.join(", "));
