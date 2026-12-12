// Builds index.html from lines.json, scores.json, pronunciations.json and clips/. Plays nothing.
import { readFileSync, writeFileSync } from "node:fs";
import { mathsSection } from "../maths-pipeline/section.mjs";
const lines = JSON.parse(readFileSync("lines.json", "utf8"));
const S = JSON.parse(readFileSync("scores.json", "utf8"));
const P = JSON.parse(readFileSync("pronunciations.json", "utf8"));
const esc = (s) => String(s).replace(/&/g, "&amp;").replace(/</g, "&lt;").replace(/>/g, "&gt;").replace(/"/g, "&quot;");
const dur = (f) => { const b = readFileSync(f); return (b.readUInt32LE(40) / b.readUInt32LE(28)).toFixed(1); };
const writtenPlain = (w) => w.replace(/<span class="house">(.*?)<\/span>/g, "house($1)")
  .replace(/<span class="binom"><span>(.*?)<\/span><span>(.*?)<\/span><\/span>/g, "($1 choose $2)")
  .replace(/<sup>(.*?)<\/sup>/g, "^{$1}").replace(/<sub>(.*?)<\/sub>/g, "_{$1}").replace(/<[^>]+>/g, "")
  .replace(/&gt;/g, ">").replace(/&lt;/g, "<").replace(/&amp;/g, "&").replace(/\s+/g, " ").trim();

// How each line's notation became words (rules in ../MATH-TTS.md, "Notation to speech").
const HOW = {
  F1: "house(α) → “the house of alpha”; ≥ → “is greater than or equal to”; ¼ → “one quarter of”; the comma after “n” closes the product so log does not swallow it.",
  F2: "|z|² → “the modulus of z, squared” (comma = bracket); z̄ → “z bar”; e^{iπ} → “e, to the i pi”; the letter i gets a phoneme mark [i](/ˈaɪ/) so it is never read as the word “I” run into the next word.",
  F3: "∫₀^ρ → “the integral from zero to rho, of …”; 2/s → “two over s”; arcsin s → “the arcsine of s”; ds → “d s” (two letters).",
  F4: "Σₖ → “the sum over k, of”; Mₖ → “M sub k”; a/λ → “over lambda”; θ₀ → “theta nought”; ^{3/2} → “to the power three halves”.",
  F5: "x³, x² → “x cubed”, “x squared”; 2^{1/(4n)} → “two, to the power one over four n” (comma before “to the power” marks where the base ends).",
  N1: "f: A → B → “f maps A to B”; ℤ, ℂ → “the integers, Z”, “the complex numbers, C” (name first, letter second); ∘ → “composed with”; n! → “n factorial”; binomial → “n choose k”.",
  N2: "lim inf, lim sup, sup → said as written (“lim inf”, “lim sup”, “soup”); aₙ → “a sub n”; ≡ … (mod p) → “is congruent to …, mod p”; the letter a gets [a](/ˈeɪ/), otherwise it is the article “uh”.",
  N3: "⊂ → “is a subset of”; ∀ → “for every”; ∃ → “there exists”; ≠ → “is not equal to”; ≈ → “is approximately”; ∈ → “is an element of”; letter a marked [a](/ˈeɪ/).",
  N4: "∂f/∂x → “partial f, by partial x”; ∇f → “nabla f” plus a gloss; ‖v‖ → “the norm of v”; x̄ → “x bar”.",
  G1: "Greek letters by their English names; the lexicon fixes xi (espeak says “Roman eleven”), mu, nu, eta, zeta and theta.",
  G2: "Capitals → “capital …”; ℵ₀ → “aleph null” (clearer than “aleph nought”, which a recogniser heard as “all if not”).",
  W1: "No notation: rare words. Lexicon entries for every one (espeak alone says “blæshk”, “SES-kwi-lin-ear”).",
  W2: "En dashes between names (Schur–Siegel–Smyth) are read as a run of names, not “dash”. Lexicon for Schur, Siegel, Pisot, Wronskian, Teichmüller, transfinite.",
  P1: "Names only. All from the lexicon; without it espeak says SKIN-zel, ZASS-en-house, DUFF-ris-noy, CHAM-fee, MIG-not.",
  P2: "Names only. Without the lexicon espeak says DIM-i-trov, WY-er-strass, LODGE-a-syoo-iks, ER-doz.",
  P3: "Names only. Without the lexicon espeak says GROTH-en-dyke, NO-ther (with th), KRONK-er, RINE.",
};
const V = [
  { id: "kokoro-af_heart", name: "Kokoro af_heart", who: "Woman, US", how: "Kokoro-82M v1.0 (kokoro-js q8) + our lexicon, en-us", lic: "Apache-2.0" },
  { id: "kokoro-bf_emma", name: "Kokoro bf_emma", who: "Woman, UK", how: "Kokoro + our lexicon, now with UK phonemes (en-gb)", lic: "Apache-2.0" },
  { id: "kokoro-bm_george", name: "Kokoro bm_george", who: "Man, UK", how: "Kokoro + our lexicon, UK phonemes", lic: "Apache-2.0" },
  { id: "kokoro-am_michael", name: "Kokoro am_michael", who: "Man, US", how: "Kokoro + our lexicon, en-us", lic: "Apache-2.0" },
  { id: "kokoro-af_bella", name: "Kokoro af_bella (new)", who: "Woman, US", how: "Kokoro + our lexicon, en-us; Kokoro's 2nd-best graded voice", lic: "Apache-2.0" },
  { id: "piper-en_GB-cori-high-lex", name: "Piper cori + our lexicon (new)", who: "Woman, UK", how: "Piper voice model run from Node with our phonemes (piper.exe has no phoneme input)", lic: "MIT; voice public domain" },
  { id: "piper-en_US-norman-medium-lex", name: "Piper norman + our lexicon (new)", who: "Man, US", how: "as above", lic: "MIT; voice public domain" },
  { id: "piper-en_GB-cori-high", name: "Piper cori", who: "Woman, UK", how: "piper.exe 2023.11.14-2 reading the spoken script; its own espeak, no lexicon", lic: "MIT; voice public domain" },
  { id: "piper-en_US-norman-medium", name: "Piper norman", who: "Man, US", how: "piper.exe reading the spoken script; no lexicon", lic: "MIT; voice public domain" },
  { id: "piper-en_GB-cori-high-raw", name: "Control: raw notation", who: "Piper cori", how: "piper.exe given the WRITTEN notation as pasted, no conversion at all", lic: "MIT; voice public domain" },
];
const B = S.baselines;
const tick = (ok) => ok ? `<span class="ok" aria-label="right">✓</span>` : `<span class="bad" aria-label="wrong">✗</span>`;
const fmtSpoken = (s) => esc(s).replace(/\[([^\]]+)\]\(\/([^)]*)\/\)/g, (m, t, ipa) => `<mark title="phoneme mark /${ipa}/">${t}<small>/${ipa}/</small></mark>`);

// Things no automatic check can settle: computed misses + fixed items per line.
const EAR = {
  F2: "Whether “i” and “pi” come out as two clear syllables, not “eye-pie” run together.",
  F3: "Whether “d s” sounds like two letters (not “dee-ess” as one word).",
  N2: "Whether [a] is heard as the letter A (phonemes say ˈeɪ; a recogniser cannot tell letter from article).",
  N3: "Same letter-A question; length (14–17 s) is right for the words, not a stall.",
  G1: "Pauses between letters: Kokoro leaves no silence over 0.25 s anywhere in the 21-letter list (Piper leaves several), so the letters may run together.",
  G2: "Capital xi vs capital psi: the recogniser wrote “psi” for xi in 4 of 5 Kokoro voices, even after the change to /zaɪ/.",
  W1: "“dissymmetrization”: the recogniser heard “dissimitization” (the -tr- may be swallowed); “monodromy” heard as “menodrome” (af_heart) and “monogamy” (am_michael).",
  P1: "Every name: a recogniser cannot spell rare names, so its text is shown but not scored. Listen for stress.",
  P2: "Same: names are shown, not scored.",
  P3: "Same: names are shown, not scored. Smyth and Lehmer targets are themselves unconfirmed.",
};

const rank = V.map((v) => ({ ...v, s: S.engines[v.id] }));
let h = `<!doctype html><html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><title>Voice Test</title>
<style>
:root{--bg:#fafaf7;--fg:#1d1d1f;--fg2:#55555a;--line:#e3e3e0;--card:#fff;--ok:#1f7a3a;--bad:#b3261e;--acc:#2a5bd7;--mark:#fff1b8;--soft:#f2f2ee}
@media (prefers-color-scheme:dark){:root:not([data-theme=light]){--bg:#141416;--fg:#ececee;--fg2:#a4a4aa;--line:#2c2c30;--card:#1c1c1f;--ok:#6fcf8b;--bad:#ff8a80;--acc:#8ab0ff;--mark:#4a3f12;--soft:#232327}}
:root[data-theme=dark]{--bg:#141416;--fg:#ececee;--fg2:#a4a4aa;--line:#2c2c30;--card:#1c1c1f;--ok:#6fcf8b;--bad:#ff8a80;--acc:#8ab0ff;--mark:#4a3f12;--soft:#232327}
*{box-sizing:border-box;min-width:0}
body{margin:0;background:var(--bg);color:var(--fg);font:15px/1.5 system-ui,sans-serif;overflow-x:clip}
main{max-width:1120px;margin:0 auto;padding:24px 16px 80px}
h1{font-size:26px;margin:0 0 4px}h2{font-size:19px;margin:30px 0 8px}p.sub{color:var(--fg2);margin:0 0 16px;max-width:75ch}
.card{background:var(--card);border:1px solid var(--line);border-radius:10px;padding:16px;margin:0 0 18px}
.meta{color:var(--fg2);font-size:13px}.ok{color:var(--ok);font-weight:700}.bad{color:var(--bad);font-weight:700}
table{width:100%;border-collapse:collapse;font-size:14px}th{text-align:left;font-size:12px;color:var(--fg2);font-weight:600;padding:4px 6px}
td{border-top:1px solid var(--line);padding:6px;vertical-align:top}
.num{font-variant-numeric:tabular-nums;white-space:nowrap}
.lh{display:flex;flex-wrap:wrap;gap:4px 14px;align-items:baseline}.lh h3{margin:0;font-size:17px}
.pair{display:grid;grid-template-columns:1fr 1fr;gap:12px;margin:10px 0}
.box{background:var(--soft);border-radius:8px;padding:10px 12px}.box b{display:block;font-size:12px;color:var(--fg2);font-weight:600;margin-bottom:4px}
.math{font:22px/1.6 "Cambria Math","STIX Two Math","Latin Modern Math",Cambria,Georgia,serif}
.house{border:1.5px solid currentColor;border-bottom:0;padding:0 2px;margin:0 1px}
.binom{display:inline-flex;flex-direction:column;line-height:1;vertical-align:middle;font-size:.8em;border-left:1.5px solid;border-right:1.5px solid;border-radius:40%/50%;padding:0 6px}
mark{background:var(--mark);color:inherit;border-radius:3px;padding:0 2px}mark small{font-size:11px;color:var(--fg2);margin-left:2px}
.chips{display:flex;flex-wrap:wrap;gap:4px 6px;margin:6px 0 10px}.chip{font-size:12.5px;border:1px solid var(--line);border-radius:99px;padding:1px 8px}
.ipa{font-family:"Charis SIL","Doulos SIL","Gentium Plus","Segoe UI",system-ui,sans-serif}
audio{width:230px;height:32px;max-width:100%}td.clip{min-width:246px}
.asr{font-style:italic}.ear{border-left:3px solid var(--acc);padding:4px 10px;margin:8px 0 0;font-size:14px}
details summary{cursor:pointer;color:var(--acc)}.pz{color:var(--acc);font-weight:700}
@media (max-width:760px){.pair{grid-template-columns:1fr}.voices td{display:block;border:0;padding:3px 6px}.voices tr{display:block;border-top:1px solid var(--line);padding:6px 0}.voices th{display:none}}
</style></head><body><main><p class="meta" style="margin:0 0 12px"><a href="../index.html" style="color:var(--acc)">← Links</a></p>
<h1>Free voices for maths narration: the hard test</h1>
<p class="sub">16 lines of formulas, notation, Greek and Hebrew letters, rare maths words and rare names, in 10 free voice setups. Each line shows the written notation, the script we send to the voice, and how one became the other. Nothing autoplays; clips are MP3 with WAV fallback. Built ${new Date().toLocaleString("en-GB", { timeZone: "Europe/Vilnius" })} Vilnius. No sound was played on this PC: every verdict comes from two machine checks, listed below, and the page says where only your ear can decide.</p>

<p class="meta"><a href="#maths" style="color:var(--acc)">Jump to the new maths pipeline</a> · <a href="#first-run" style="color:var(--acc)">the first run of the test</a></p>
${mathsSection()}
<h2 id="first-run" style="font-size:22px;margin-top:40px">The hard test as first run (10 Dec, morning)</h2>
<div class="card"><h2 style="margin-top:0">Result</h2>
<p><b>The lexicon decides, the voice model second.</b> Plain espeak (the pronouncer inside Kokoro and Piper) gets ${B["espeak-en-us"].pass}/${B["espeak-en-us"].total} checks right on its own (US) and ${B["espeak-en-gb"].pass}/${B["espeak-en-gb"].total} (UK); with our lexicon and conversion rules the phonemes are ${B["lex-en-us"].pass}/${B["lex-en-us"].total}. Feeding the notation in raw gets ${S.engines["piper-en_GB-cori-high-raw"].pass}/95 (“ℤ” is read “letter two one two four”).</p>
<p><b>Kokoro carries the right phonemes through to the sound; Piper does not.</b> A speech recogniser listening to the clips found the expected words in 53–55 of 58 scoreable places for every Kokoro voice, but only 38–42 for Piper, and giving Piper our phonemes did not help (38–40): its small models mangle sequences they were not trained on (“Blaschke” heard as “re-blish her”).</p>
<p><b>Pick:</b> Kokoro af_heart stays the default; bf_emma and bm_george are now equally good for a British voice (the UK-phoneme fix). The 1–2 point gaps between Kokoro voices are inside the recogniser's own noise.</p>
<table><thead><tr><th>Voice setup</th><th>Phonemes given (95 checks)</th><th>Recogniser heard (58 checks)</th><th>Licence</th></tr></thead><tbody>
${rank.map((v) => `<tr><td><b>${esc(v.name)}</b><div class="meta">${esc(v.who)} · ${esc(v.how)}</div></td><td class="num">${v.s.pass}/${v.s.total}</td><td class="num">${v.s.asr.pass}/${v.s.asr.total}</td><td class="meta">${esc(v.lic)}</td></tr>`).join("")}
<tr><td><b>espeak alone, US / UK</b><div class="meta">the built-in pronouncer with no lexicon and no phoneme marks (text only, no audio)</div></td><td class="num">${B["espeak-en-us"].pass} / ${B["espeak-en-gb"].pass}</td><td class="meta">n/a</td><td class="meta">GPL-3.0</td></tr>
</tbody></table></div>

<div class="card"><h2 style="margin-top:0">How it was checked</h2>
<ol>
<li><b>Phonemes given.</b> Every engine's exact phoneme string is saved next to its clips (<code>phonemes.json</code>). Each line has 3–12 checks; each check is a pattern for the sound that matters (stress on di-MEE-trov, ʃ at the end of Erdős, ks/z in xi …), tested against that string. This proves what the voice was asked to say, not what it said.</li>
<li><b>Recogniser round trip.</b> whisper.cpp (small.en, no hints) transcribed every clip; a check passes if its word appears. Rare names are shown but not scored: a recogniser spells them freely (it wrote “Shinsel, Sassenhaus, Dobrovolsky” for Kokoro, which is the right sound).</li>
<li><b>Sanity.</b> Speaking rate per clip (phonemes per second of voiced audio) to catch stalls or cut-offs; Kokoro's tokenizer checked for dropped symbols (none).</li>
</ol>
<p class="meta">Expected forms come from the pronunciation table at the bottom (IPA from Wikipedia/Wiktionary where they have it, otherwise derived from the name's language and marked so).</p></div>
<h2>The 16 lines</h2>`;

for (const l of lines) {
  h += `<section class="card" id="${l.id}"><div class="lh"><h3>${l.id} · ${esc(l.group)}</h3><span class="meta">${esc(l.focus)}</span></div>
<div class="pair"><div class="box"><b>Written</b><div class="math">${l.written}</div></div><div class="box"><b>Spoken script (sent to the voice)</b>${fmtSpoken(l.spoken)}</div></div>
<p class="meta" style="margin:0"><b>Conversion:</b> ${esc(HOW[l.id] || "")}</p>
<div class="chips">${l.checks.map((c) => `<span class="chip">${esc(c.t)}: <span class="ipa">${esc(c.want)}</span></span>`).join("")}</div>
<table class="voices"><thead><tr><th>Voice</th><th>Clip</th><th>Phonemes</th><th>What the recogniser wrote</th></tr></thead><tbody>`;
  for (const v of V) {
    const s = S.engines[v.id], f = `clips/${v.id}/${l.id}.wav`;
    const pb = s.byLine[l.id], ab = s.asr.byLine[l.id];
    const pFails = l.checks.filter((c, i) => !pb[i]).map((c) => c.t);
    const aFails = l.checks.filter((c, i) => ab[i] === false).map((c) => c.t);
    const nA = ab.filter((x) => x !== null).length;
    h += `<tr><td><b>${esc(v.name)}</b>${v.id.endsWith("-raw") ? `<div class="meta">given: ${esc(writtenPlain(l.written))}</div>` : ""}</td>
<td class="clip"><audio controls preload="metadata"><source src="${f.replace(/\.wav$/, ".mp3")}" type="audio/mpeg"><source src="${f}" type="audio/wav"></audio> <span class="meta num">${dur(f)} s</span></td>
<td class="num">${tick(!pFails.length)} ${pb.filter(Boolean).length}/${pb.length}${pFails.length ? `<div class="meta">wrong: ${esc(pFails.join(", "))}</div>` : ""}</td>
<td><span class="asr">${esc(s.asr.text[l.id] || "(nothing)")}</span>${nA ? `<div class="meta">${tick(!aFails.length)} ${nA - aFails.length}/${nA}${aFails.length ? " · not heard: " + esc(aFails.join(", ")) : ""}</div>` : `<div class="meta">names: not scored</div>`}</td></tr>`;
  }
  h += `</tbody></table>${EAR[l.id] ? `<p class="ear"><b>Needs your ear:</b> ${esc(EAR[l.id])}</p>` : ""}</section>`;
}

h += `<h2>Expected pronunciations</h2><div class="card"><p class="meta">“Say” is the form our narration uses (US; the lexicon derives UK). “Derived” means no IPA was found on Wikipedia or Wiktionary (read 10 Dec 2026), so we worked it out from the language's spelling rules; it has not been checked against a recording.</p>
<table><thead><tr><th>Word</th><th>Say</th><th>In its own language</th><th>Source</th></tr></thead><tbody>${P.rows.map(([w, say, nat, src, note]) => `<tr><td><b>${esc(w)}</b>${note ? `<div class="meta">${esc(note)}</div>` : ""}</td><td class="ipa">${esc(say)}</td><td class="ipa meta">${esc(nat)}</td><td class="meta">${src.startsWith("http") ? `<a href="${esc(src)}" target="_blank" rel="noopener" style="color:var(--acc)">${esc(decodeURIComponent(src.replace(/^https:\/\/en\.(wikipedia|wiktionary)\.org\/wiki\//, (m, s) => s === "wikipedia" ? "Wikipedia: " : "Wiktionary: ")).replace(/_/g, " "))}</a>` : "derived"}</td></tr>`).join("")}</tbody></table></div>

<h2>What changed in our pipeline</h2><div class="card"><ul>
<li><b>Bug fixed: articles read as letters.</b> The old renderer phonemized the words between lexicon names one piece at a time, so “a” standing alone became the letter “ay” and “the” became stressed. Now lexicon words are swapped for a placeholder and the whole phrase is phonemized in one go.</li>
<li><b>Bug fixed: UK voices got US phonemes.</b> bf_emma and bm_george are now fed en-gb phonemes and a UK form of the lexicon, as kokoro-js itself does.</li>
<li><b>Bug fixed: lexicon word boundaries.</b> A <code>\\p{L}</code> written inside a JS template string lost its backslash, so the boundary test was wrong for names starting with Ł, É and similar.</li>
<li><b>Lexicon grew from 10 to 69 entries</b> (all names here, Greek letters, rare words) and <b>MATH-TTS.md has a new notation-to-speech table</b>: the rules used in the scripts above, including phoneme marks for single letters a and i, “aleph null”, “soup” for sup, and comma-as-bracket.</li>
<li><b>New hook: Piper with our lexicon.</b> piper.exe cannot take phonemes, but its .onnx voice can; render-piper.mjs feeds it our phoneme ids. It works, but the recogniser shows Piper cannot say the rare sequences well, so it does not beat Kokoro.</li>
</ul></div>

<h2>Not tested, and why</h2><div class="card"><table>
${[
  ["Kitten TTS, Supertonic, MeloTTS, StyleTTS2, Chatterbox, Parler", "Free licences, but all need Python + PyTorch (GBs) and use the same espeak front end, so they would need this same lexicon; Supertonic and Chatterbox repositories are archived. Kokoro already passes the phoneme checks; the open question is the ear, not the engine."],
  ["Coqui XTTS-v2, F5-TTS", "Released weights are non-commercial only."],
  ["edge-tts", "Unofficial use of Microsoft's Edge read-aloud service; left out (official sources only)."],
  ["Gemini TTS, Azure (Math domain), Google Chirp", "Need your sign-up and API key; not free-and-local."],
].map(([a, b]) => `<tr><td><b>${esc(a)}</b></td><td>${esc(b)}</td></tr>`).join("")}
</table></div>
<p class="meta">Files: <code>lines.json</code> (lines, checks), <code>lexicon.json</code>, <code>pronunciations.json</code>, <code>scores.json</code>, <code>clips/&lt;voice&gt;/phonemes.json</code> and <code>*.wav.txt</code> (recogniser text). Re-run: <code>node render-kokoro.mjs &lt;voice&gt;</code>, <code>node render-piper.mjs &lt;model&gt; text|lex|raw</code>, whisper-cli over clips, <code>node score.mjs</code>, <code>node build-page.mjs</code>. Yesterday's easy 8-line test: <code>archive-2026-12-09/</code>.</p>
</main><script>
{/* MP3 first, WAV second. If the host blocks direct media loads, fetch the file and play it from a blob URL. */
for (const a of document.querySelectorAll('audio')) {
  const srcs = [...a.querySelectorAll('source')], last = srcs[srcs.length - 1];
  if (!last) continue;
  last.addEventListener('error', async () => {
    for (const s of srcs) {
      try { const r = await fetch(s.getAttribute('src')); if (!r.ok) continue;
        const b = await r.blob(); a.src = URL.createObjectURL(new Blob([b], { type: s.type })); a.load(); return; } catch (e) {}
    }
  });
}}
</script></body></html>`;
writeFileSync("index.html", h);
console.log("index.html", (h.length / 1024).toFixed(0) + " KB", lines.length, "lines ×", V.length, "voices");
