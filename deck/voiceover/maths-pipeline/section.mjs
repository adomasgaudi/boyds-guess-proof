// HTML for the "Maths pipeline" section of the voice-test page (imported by ../voice-test/build-page.mjs). Plays nothing.
import { readFileSync } from "node:fs";
import { join, dirname } from "node:path";
import { fileURLToPath } from "node:url";
import { LECTURER_RULES, CLEARSPEAK } from "./pipeline.mjs";
const here = dirname(fileURLToPath(import.meta.url));
const J = (f) => JSON.parse(readFileSync(join(here, f), "utf8"));
const esc = (s) => String(s).replace(/&/g, "&amp;").replace(/</g, "&lt;").replace(/>/g, "&gt;").replace(/"/g, "&quot;");
const PIPES = [
  { id: "M5-lecturer-misaki", name: "M5 · recommended", who: "Kokoro af_heart (US woman)", how: "SRE ClearSpeak + lecturer rules; formulas at 0.82 speed, cut into phrases with real pauses; phonemes in Kokoro's own alphabet (misaki)" },
  { id: "M2-lecturer-chunked", name: "M2", who: "Kokoro af_heart", how: "as M5, but phonemes in espeak's alphabet (what kokoro-js sends by default)" },
  { id: "M3-lecturer-onepass", name: "M3", who: "Kokoro af_heart", how: "same words as M2, each sentence in one breath at 0.86; pauses only as commas" },
  { id: "M4-lecturer-uk", name: "M4", who: "Kokoro bm_george (UK man)", how: "as M2 with a British voice: zed, nought" },
  { id: "M1-sre-raw", name: "M1 · engine alone", who: "Kokoro af_heart", how: "SRE ClearSpeak wording with no lecturer rules (letters still forced, pauses kept): what a screen reader would say" },
];
const EAR = {
  F1: "Whether “n times log of the house of alpha” reads as one unit before the pause.",
  F2: "“e to the i pi”: two letters then pi, not “eye-pie”.",
  F3: "Whether the closing “d s” is heard as two letters (the recogniser wrote “ds”, which is right).",
  F4: "“of m of capital M sub k”: two m's, does the word “capital” make the difference clear?",
  N1: "“n choose k”: in M1, M2, M3 and M5 the recogniser heard the letter n as “and” (“and choose K”); only the slower UK voice (M4) came through as “n choose k”. The phonemes say ˈɛn; your ear decides whether it is too short.",
  N2: "The letter a (“and, a is congruent to b”): a short breath now comes before it. In the chunked pipelines the recogniser wrote a capital A (letter), in the one-breath M3 a lower-case a.",
  N3: "Letter a at the start of “a is not equal to b”; and “the integers is a subset of…” (grammar kept simple on purpose: say if you prefer “Z is a subset of Q”).",
  N4: "“by partial x”: the recogniser wrote “bipartial” in M2/M5, so the pause may sit in the wrong place.",
  G1: "eta: the recogniser wrote “theta” for eta in M5. Listen whether η and θ are distinct.",
  G2: "xi vs psi (M4 heard psi as xi).",
};
export function mathsSection() {
  const S = J("scores.json"), L = J("lines-tex.json"), old = JSON.parse(readFileSync(join(here, "..", "voice-test", "lines.json"), "utf8"));
  const maths = ["F1", "F2", "F3", "F4", "F5", "N1", "N2", "N3", "N4", "G1", "G2"];
  const agg = (r) => { const m = maths.filter((id) => r[id]); const s = (k) => m.reduce((a, id) => a + r[id][k], 0);
    return { wer: (100 * m.reduce((a, id) => a + r[id].wer, 0) / m.length).toFixed(1), rate: (s("rate") / m.length).toFixed(1), pauses: s("pauses"), secs: s("dur").toFixed(0),
      checks: `${m.reduce((a, id) => a + r[id].oldChecks.pass, 0)}/${m.reduce((a, id) => a + r[id].oldChecks.total, 0)}` }; };
  const rows = [{ id: "baseline", name: "Before (10 Dec hard test)", who: "Kokoro af_heart", how: "hand-written spoken script, one call per line, speed 0.95, letters a and i marked", r: S.baseline }, ...PIPES.map((p) => ({ ...p, r: S.pipes[p.id] }))];
  const fmtScript = (chunks) => chunks.map((c) => esc(c.script).replace(/\[([^\]]+)\]\(\/([^)]*)\/\)/g, (m, t, ipa) => `<mark title="said as the letter /${ipa}/">${t}</mark>`)
    + (c.pauseAfter >= 250 ? ` <span class="pz" title="${c.pauseAfter} ms pause">‖</span> ` : " ")).join("");
  let h = `<section class="card" id="maths" style="border-left:4px solid var(--acc)"><h2 style="margin-top:0">Maths pipeline (new, 10 Dec)</h2>
<p><b>What changed.</b> The words are no longer written by hand. Each line is written once as LaTeX, as on a slide. A maths speech engine (Speech Rule Engine, the one inside MathJax and screen readers, ClearSpeak rules) turns the formula into words with its structure marked. A layer of ${LECTURER_RULES.length} “lecturer” rules then changes screen-reader wording into the way mathematicians say it (“n choose k”, not “the 2 by 1 column matrix n k”; “a is congruent to b, mod p”; “the soup of S”; “theta nought”). Every variable is forced to its <i>letter name</i> by phonemes (a → /eɪ/, never the article), formulas are spoken slower (0.82 against 0.95 for prose), and cut into phrases with real pauses where the structure breaks. You do not have to supply rules: the engine knows the notation, and the lecturer rules are listed below so you can strike any you dislike.</p>
<p><b>Pick: M5.</b> It is the only new pipeline that keeps the recogniser's error as low as before on the 11 formula lines (${agg(S.pipes["M5-lecturer-misaki"]).wer} % of words wrong, against ${agg(S.baseline).wer} % before: the same within noise; ${agg(S.pipes["M2-lecturer-chunked"]).wer} % for the same words in espeak's alphabet) while being about 15 % slower per sound, pausing ${agg(S.pipes["M5-lecturer-misaki"]).pauses} times instead of ${agg(S.baseline).pauses}, and forcing every variable to its letter name. The words themselves now come from the engine, not from hand-written scripts. The one change between M2 and M5 is a finding of this test: Kokoro was trained on its own phoneme alphabet (misaki, one symbol per diphthong: A = eɪ, I = aɪ, O = oʊ), while kokoro-js sends espeak's two-symbol spelling; translating back helped.</p>
<table><thead><tr><th>Pipeline</th><th>Words wrong (recogniser, 11 formula lines)</th><th>Sounds per second</th><th>Pauses &gt; 0.25 s</th><th>Length</th><th>Old phoneme checks</th></tr></thead><tbody>
${rows.map((p) => { const a = agg(p.r); return `<tr><td><b>${esc(p.name)}</b><div class="meta">${esc(p.who)} · ${esc(p.how)}</div></td><td class="num">${a.wer} %</td><td class="num">${a.rate}</td><td class="num">${a.pauses}</td><td class="num">${a.secs} s</td><td class="num">${a.checks}</td></tr>`; }).join("")}
</tbody></table>
<p class="meta">Words wrong: whisper.cpp transcript against the words we intended (lower is better; “ds” for “d s” counts as wrong, so F3 is never 0). Sounds per second: phonemes over voiced time (lower = slower). Old phoneme checks: the 51 checks from the first test that still apply; the misses are wording on purpose (we now say “the rational numbers”, not “Q”; no “gradient” gloss after nabla). The letter-vs-article question cannot be settled by a machine: a recogniser guesses capitals from context. That is the first thing for your ear.</p>
<details><summary>The ${LECTURER_RULES.length} lecturer rules (what the screen-reader engine says → what we say)</summary><table><tbody>${LECTURER_RULES.filter((r) => r[2]).map((r) => `<tr><td class="meta"><code>${esc(String(r[0]).slice(1, 70))}</code></td><td>${esc(r[2])}</td></tr>`).join("")}</tbody></table>
<p class="meta">Engine settings: ClearSpeak, preferences <code>${esc(CLEARSPEAK)}</code>; SSML output; letters from <code>&lt;say-as interpret-as="character"&gt;</code>; pauses from <code>&lt;break&gt;</code> × 1.2. Phrases never end on a small word (of, to, by, times…), because Kokoro stresses the last word of a phrase (“lim inf ov”).</p></details>
</section>`;
  for (const o of old) {
    const id = o.id, m5 = S.pipes["M5-lecturer-misaki"][id]; const ch = J("clips/M5-lecturer-misaki/lines.json")[id], raw = J("clips/M2-lecturer-chunked/lines.json")[id];
    const sreRaw = maths.includes(id) ? J("clips/M1-sre-raw/lines.json")[id].sre.join(" · ").replace(/⟦\^?(\S+?)⟧/g, "$1").replace(/‖\d+‖/g, "‖") : "";
    h += `<section class="card" id="m-${id}"><div class="lh"><h3>${id} · maths pipeline</h3><span class="meta">${esc(o.focus)}</span></div>
<div class="pair"><div class="box"><b>Written</b><div class="math">${o.written}</div><div class="meta" style="margin-top:4px">LaTeX: <code>${esc(L[id])}</code></div></div>
<div class="box"><b>Spoken script (M5; ‖ = pause, highlighted = said as a letter)</b>${fmtScript(ch.chunks)}${sreRaw ? `<div class="meta" style="margin-top:6px">Screen-reader engine alone said: ${esc(sreRaw)}</div>` : `<div class="meta" style="margin-top:6px">No formula: prose path (lexicon), same in every pipeline.</div>`}</div></div>
<table class="voices"><thead><tr><th>Pipeline</th><th>Clip</th><th>What the recogniser wrote</th></tr></thead><tbody>`;
    for (const p of PIPES) { const r = S.pipes[p.id][id]; if (!r) continue;
      h += `<tr><td><b>${esc(p.name)}</b><div class="meta">${esc(p.who)}</div></td><td class="clip"><audio controls preload="none"><source src="maths-clips/${p.id}/${id}.mp3" type="audio/mpeg"></audio> <span class="meta num">${r.dur.toFixed(1)} s</span></td><td><span class="asr">${esc(r.heard)}</span><div class="meta">${(100 * r.wer).toFixed(0)} % words differ · ${r.pauses} pauses</div></td></tr>`; }
    h += `<tr><td><b>Before</b><div class="meta">10 Dec, af_heart</div></td><td class="clip"><audio controls preload="none"><source src="clips/kokoro-af_heart/${id}.mp3" type="audio/mpeg"><source src="clips/kokoro-af_heart/${id}.wav" type="audio/wav"></audio> <span class="meta num">${S.baseline[id].dur.toFixed(1)} s</span></td><td><span class="asr">${esc(S.baseline[id].heard)}</span></td></tr>`;
    h += `</tbody></table>${EAR[id] ? `<p class="ear"><b>Needs your ear:</b> ${esc(EAR[id])}</p>` : ""}</section>`;
  }
  return h;
}
