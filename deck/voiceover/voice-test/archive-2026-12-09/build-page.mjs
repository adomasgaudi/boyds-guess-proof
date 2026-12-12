// Builds index.html from lines.json, clips/ and the notes below. Plays nothing.
import { readFileSync, writeFileSync, statSync } from "node:fs";
const lines = JSON.parse(readFileSync("lines.json", "utf8"));
const esc = (s) => String(s).replace(/&/g, "&amp;").replace(/</g, "&lt;").replace(/>/g, "&gt;");
const dur = (f) => { const b = readFileSync(f); return (b.readUInt32LE(40) / b.readUInt32LE(28)).toFixed(1); };
const KOK = "All names said right (lexicon).";
const PIP_NAMES = {
  L1: "Wrong: SKIN-zel, ZASS-en-house (should be SHIN-tsel, TSAHS-en-house).",
  L2: "OK: MAH-ler measure.",
  L3: "Wrong: DIM-i-trov (should be di-MEE-trov). Log of the house of alpha OK.",
  L4: "OK: Gödel (GUR-del), Lean.",
  L5: "Wrong: DYOO-ben-in (should be doo-BEE-nin); conjugates said as the verb, con-ju-GATES.",
  L6: "Wrong: KRONK-er (should be KRO-neck-er); conjugate as the verb; linking r in alpha-r-is.",
  L7: "OK: arcsine, square root of lambda.",
  L8: "OK: lambda over lambda minus one (comma gives the pause).",
};
const kokNotes = (extra) => ({
  L1: KOK + " SHIN-tsel TSAHS-en-house.", L2: "OK: MAH-ler measure.", L3: "OK: di-MEE-trov; one quarter of log two." , L4: "OK: Gödel as GUR-del, Lean.",
  L5: "OK: doo-BEE-nin; conjugates as the noun.", L6: "OK: KRO-neck-er (lexicon; plain Kokoro says KRONK-er).", L7: "OK: arcsine, square root of lambda.", L8: "OK: lambda over lambda minus one." + (extra || ""),
});
const voices = [
  { id: "kokoro-af_heart", name: "Kokoro af_heart (baseline)", who: "Woman, US", engine: "Kokoro-82M v1.0, kokoro-js q8", lic: "Apache-2.0 (weights and code)", where: "Local", speed: "~3× slower than real time on this shared CPU (about 17 s per 5 s line)",
    score: "8/8", verdict: "Best overall. Kokoro's top-graded voice; with our lexicon every test word is right.", notes: kokNotes() },
  { id: "kokoro-am_michael", name: "Kokoro am_michael", who: "Man, US", engine: "Kokoro-82M v1.0", lic: "Apache-2.0", where: "Local", speed: "same as af_heart",
    score: "8/8", verdict: "Same words as af_heart (same phonemes); a male alternative. Kokoro grades this voice lower than af_heart.", notes: kokNotes() },
  { id: "kokoro-bf_emma", name: "Kokoro bf_emma", who: "Woman, UK", engine: "Kokoro-82M v1.0", lic: "Apache-2.0", where: "Local", speed: "same as af_heart",
    score: "8/8", verdict: "Words right, but she is fed US phonemes (our lexicon is US), so some vowels sound American in a British voice.", notes: kokNotes(" Note: US vowels (ROW-shee-oh, KWOR-der) in a British voice.") },
  { id: "kokoro-bm_george", name: "Kokoro bm_george", who: "Man, UK", engine: "Kokoro-82M v1.0", lic: "Apache-2.0", where: "Local", speed: "same as af_heart",
    score: "8/8", verdict: "Words right; same US-vowel mismatch as bf_emma. Kokoro grades this voice lowest of the four.", notes: kokNotes(" Note: US vowels in a British voice.") },
  { id: "piper-en_GB-cori-high", name: "Piper en_GB-cori-high", who: "Woman, UK", engine: "Piper 2023.11.14-2 (Windows exe)", lic: "Piper MIT; voice public domain", where: "Local", speed: "~4× faster than real time",
    score: "4/8", verdict: "Fast and clear, but no lexicon hook in this build: four of eight lines have a wrong name or the verb 'conjugate'. Fixable only by respelling words in the text.", notes: PIP_NAMES },
  { id: "piper-en_US-norman-medium", name: "Piper en_US-norman-medium", who: "Man, US", engine: "Piper 2023.11.14-2", lic: "Piper MIT; voice public domain", where: "Local", speed: "~4× faster than real time",
    score: "4/8", verdict: "Same errors as cori. This Piper build also hands him British phonemes (e.g. 'one' as WON), so the accent wobbles.", notes: { ...PIP_NAMES, L8: "OK words; 'one' said as WON (British phonemes in a US voice)." } },
];
const skipped = [
  ["edge-tts (Microsoft Edge neural voices)", "Online, no key, but an unofficial use of the Edge read-aloud service. Not run: its Python install was stopped during this task."],
  ["Coqui XTTS-v2", "Needs Python + PyTorch (several GB). Weights under the Coqui Public Model Licence: non-commercial only."],
  ["F5-TTS", "Needs Python + PyTorch. Code MIT, but the released weights are CC BY-NC: non-commercial only."],
  ["StyleTTS2, MeloTTS, Chatterbox, Parler-TTS", "Free licences (MIT / Apache), but all need Python + PyTorch and GBs of models; too heavy for this shared CPU tonight. None has a maths mode, so they would need the same lexicon work."],
  ["Google Cloud TTS / Gemini TTS free tiers, Azure neural voices", "Needs your sign-up (account and API key; Azure asks for a card)."],
];
let h = `<!doctype html><html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><title>Voice Test</title>
<style>
:root{--bg:#fafaf7;--fg:#1d1d1f;--fg2:#55555a;--line:#e3e3e0;--card:#fff;--ok:#1f7a3a;--bad:#b3261e;--acc:#2a5bd7}
@media (prefers-color-scheme:dark){:root{--bg:#141416;--fg:#ececee;--fg2:#a4a4aa;--line:#2c2c30;--card:#1c1c1f;--ok:#6fcf8b;--bad:#ff8a80;--acc:#8ab0ff}}
body{margin:0;background:var(--bg);color:var(--fg);font:15px/1.5 system-ui,sans-serif}
main{max-width:1100px;margin:0 auto;padding:24px 16px 80px}
h1{font-size:24px;margin:0 0 4px}p.sub{color:var(--fg2);margin:0 0 20px}
.voice{background:var(--card);border:1px solid var(--line);border-radius:10px;padding:16px;margin:0 0 18px}
.vh{display:flex;flex-wrap:wrap;gap:6px 18px;align-items:baseline}.vh h2{font-size:18px;margin:0}
.rank{font-weight:700;color:var(--acc)}.meta{color:var(--fg2);font-size:13px}.score{font-weight:700}
.verdict{margin:6px 0 10px}
table{width:100%;border-collapse:collapse;font-size:14px}td{border-top:1px solid var(--line);padding:6px 6px;vertical-align:top}
td.l{width:34%}td.a{width:250px}audio{width:240px;height:32px}
.ok{color:var(--ok)}.bad{color:var(--bad)}
.lines{font-size:14px}.skip td{font-size:14px}
@media (max-width:700px){td.l,td.a{width:auto;display:block}tr{display:block;border-top:1px solid var(--line)}td{border:0}}
</style></head><body><main>
<h1>Free voices for maths narration</h1>
<p class="sub">Same eight test lines in every voice, ranked by maths pronunciation first. Nothing autoplays. Clips are MP3 (WAV as fallback). Built ${new Date().toLocaleString("en-GB",{timeZone:"Europe/Vilnius"})} Vilnius.
Pronunciation notes come from the phonemes each engine was given (saved next to the clips), not from listening: no sound was played on this PC.</p>
<h2 style="font-size:17px">Test lines</h2><ol class="lines">${lines.map((l) => `<li><b>${esc(l.focus)}</b>: ${esc(l.text)}</li>`).join("")}</ol>`;
voices.forEach((v, i) => {
  h += `<section class="voice"><div class="vh"><span class="rank">#${i + 1}</span><h2>${esc(v.name)}</h2><span class="meta">${esc(v.who)} · ${esc(v.engine)} · ${esc(v.where)}</span></div>
<div class="meta">Licence: ${esc(v.lic)} · Speed: ${esc(v.speed)} · Lines right: <span class="score">${v.score}</span></div>
<p class="verdict">${esc(v.verdict)}</p><table>`;
  for (const l of lines) {
    const f = `clips/${v.id}/${l.id}.wav`, n = v.notes[l.id], cls = /^Wrong/.test(n) ? "bad" : "ok";
    h += `<tr><td class="l"><b>${l.id}</b> ${esc(l.focus)}</td><td class="a"><audio controls preload="metadata"><source src="${f.replace(/.wav$/, '.mp3')}" type="audio/mpeg"><source src="${f}" type="audio/wav"></audio> <span class="meta">${dur(f)} s</span></td><td class="${cls}">${esc(n)}</td></tr>`;
  }
  h += `</table></section>`;
});
h += `<section class="voice skip"><h2 style="font-size:18px;margin:0 0 8px">Not tested, and why</h2><table>${skipped.map(([a, b]) => `<tr><td class="l"><b>${esc(a)}</b></td><td>${esc(b)}</td></tr>`).join("")}</table></section>
<p class="meta">Kokoro clips use the spoken-maths lexicon from <code>../math-test/lexicon.json</code> plus <code>lexicon-extra.json</code> (Kronecker, conjugate). Re-render: <code>node render-kokoro.mjs &lt;voice&gt;</code>; page: <code>node build-page.mjs</code>. Checks: <code>CHECK.md</code>.</p>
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
console.log(JSON.stringify(voices.map((v) => [v.id, v.lic])));
