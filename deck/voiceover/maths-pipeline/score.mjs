// Checks every maths-pipeline clip without listening: phonemes given, what a recogniser heard, letters heard AS letters,
// pace and pauses. Baseline = the 10 Dec hard-test Kokoro af_heart clips. Writes scores.json. Plays nothing.
import { readFileSync, writeFileSync, existsSync } from "node:fs";
import { createRequire } from "node:module";
// Same normalisation as ../voice-test/score.mjs (copied: importing that file runs it).
const norm = (s) => s.replace(/A/g, "eɪ").replace(/I/g, "aɪ").replace(/W/g, "aʊ").replace(/Y/g, "ɔɪ").replace(/O/g, "oʊ").replace(/Q/g, "əʊ").replace(/[ːˌ]/g, "").replace(/ɚ/g, "əɹ").replace(/ɐ/g, "ə").replace(/ᵻ/g, "ɪ").replace(/ɾ/g, "t")
  .replace(/r/g, "ɹ").replace(/g/g, "ɡ").replace(/a(?![ɪʊ])/g, "æ").replace(/ʤ/g, "dʒ").replace(/ʧ/g, "tʃ").replace(/\s+/g, " ").trim();
const gaps = createRequire(import.meta.url)("../voice-test/gaps.cjs");
const old = JSON.parse(readFileSync("../voice-test/lines.json", "utf8"));
const oldPh = JSON.parse(readFileSync("../voice-test/clips/kokoro-af_heart/phonemes.json", "utf8"));
const PIPES = ["M1-sre-raw", "M2-lecturer-chunked", "M3-lecturer-onepass", "M4-lecturer-uk", "M5-lecturer-misaki"];
const NUM = { 0: "zero", 1: "one", 2: "two", 3: "three", 4: "four" };
const words = (s) => s.normalize("NFC").toLowerCase().replace(/π/g, " pi ").replace(/\b(\d)\b/g, (m, d) => NUM[d] || d)
  .replace(/naught/g, "nought").replace(/[^a-z' ]+/g, " ").split(/\s+/).filter(Boolean);
const lev = (a, b) => { const d = Array.from({ length: a.length + 1 }, (_, i) => [i]); for (let j = 1; j <= b.length; j++) d[0][j] = j;
  for (let i = 1; i <= a.length; i++) for (let j = 1; j <= b.length; j++) d[i][j] = Math.min(d[i - 1][j] + 1, d[i][j - 1] + 1, d[i - 1][j - 1] + (a[i - 1] === b[j - 1] ? 0 : 1));
  return d[a.length][b.length]; };
// Letters the recogniser wrote as letters: in quotes ("a"), or a capital single letter that is not the pronoun I.
// (A weak signal: the recogniser's own spelling habits decide it. Shown, not used for the verdict.)
const lettersHeard = (heard) => (heard.match(/["'][A-Za-z]["']|\b[A-HJ-Z]\b/g) || []).length;
const rate = (f, ph) => { const g = gaps(f); const n = norm(ph).replace(/[ˈ ,.;:!?]/g, "").length; return { dur: g.dur, speech: g.speech, pauses: g.pauses.length, rate: +(n / g.speech).toFixed(1) }; };

const out = { pipes: {}, baseline: {} };
for (const p of ["baseline", ...PIPES]) {
  const J = p === "baseline" ? null : JSON.parse(readFileSync(`clips/${p}/lines.json`, "utf8"));
  const res = {};
  for (const l of old) {
    let wav, ph, intended, lettersWanted;
    if (p === "baseline") { wav = `../voice-test/clips/kokoro-af_heart/${l.id}.wav`; ph = oldPh[l.id].phonemes; intended = l.spoken.replace(/\[([^\]]+)\]\(\/[^)]*\/\)/g, "$1"); }
    else { if (!J[l.id]) continue; wav = `clips/${p}/${l.id}.wav`; ph = J[l.id].chunks.map((c) => c.phonemes).join(" "); intended = J[l.id].chunks.map((c) => c.script).join(" ").replace(/\[([^\]]+)\]\(\/[^)]*\/\)/g, "$1"); }
    // Letters the formula needs said as letters: same count for every pipeline (from the lecturer SRE tokens).
    const ref = JSON.parse(readFileSync("clips/M2-lecturer-chunked/lines.json", "utf8"))[l.id];
    lettersWanted = ref ? ref.sre.join(" ").match(/⟦[^⟧]+⟧/g)?.length || 0 : 0;
    const txtF = p === "baseline" ? wav + ".txt" : wav + ".txt";
    const heard = existsSync(txtF) ? readFileSync(txtF, "utf8").replace(/\s+/g, " ").trim() : "";
    const iw = words(intended), hw = words(heard);
    const checks = l.checks.map((c) => new RegExp(c.re.replace(/a(?![ɪʊ])/g, "æ"), "u").test(norm(ph)));
    res[l.id] = { intended, heard, wer: +(lev(iw, hw) / iw.length).toFixed(3), lettersWanted,
      lettersHeard: lettersHeard(heard),
      oldChecks: { pass: checks.filter(Boolean).length, total: checks.length, fail: l.checks.filter((c, i) => !checks[i]).map((c) => c.t) }, ...rate(wav, ph) };
  }
  if (p === "baseline") out.baseline = res; else out.pipes[p] = res;
}
writeFileSync("scores.json", JSON.stringify(out, null, 1));
const maths = ["F1", "F2", "F3", "F4", "F5", "N1", "N2", "N3", "N4", "G1", "G2"];
for (const [p, r] of [["baseline", out.baseline], ...Object.entries(out.pipes)]) {
  const m = maths.filter((id) => r[id]); const sum = (k) => m.reduce((s, id) => s + (r[id][k] || 0), 0);
  console.log(p.padEnd(22), "WER", (m.reduce((s, id) => s + r[id].wer, 0) / m.length).toFixed(3), "letters heard", sum("lettersHeard") + "/" + sum("lettersWanted"),
    "rate", (m.reduce((s, id) => s + r[id].rate, 0) / m.length).toFixed(1), "pauses", sum("pauses"), "secs", sum("dur").toFixed(0),
    "oldchecks", sum2(r, m));
}
function sum2(r, m) { let a = 0, b = 0; for (const id of m) { a += r[id].oldChecks.pass; b += r[id].oldChecks.total; } return a + "/" + b; }
const prose = ["W1", "W2", "P1", "P2", "P3"];
for (const [p, r] of [["baseline", out.baseline], ...Object.entries(out.pipes)]) { const m = prose.filter((id) => r[id]); if (m.length) console.log("prose", p.padEnd(22), "WER", (m.reduce((s, id) => s + r[id].wer, 0) / m.length).toFixed(3)); }
for (const p of Object.keys(out.pipes)) for (const id of maths) { const x = out.pipes[p][id]; if (x?.oldChecks.fail.length) console.log("  ", p, id, x.oldChecks.fail.join(", ")); }
