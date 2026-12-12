// Notes frames of Timeline, Strategy, Lean: stale sentences replaced with tonight's facts (FACTS.md); ValueSpaces restamped (sources unchanged).
const L = require('./lib');
const t = process.argv[2] || L.now();
const B = s => `<b style="color: #f2f2f2">${s}</b>`;
const upd = `Updated ${t} Vilnius time, 8 Dec 2026 by “Board - Update All” (sources: board/update-all/FACTS.md).`;

let n = 'Timeline-notes.dc.html', h = L.load(n);
h = L.rep(h, [
  ['The current bet is a <b style="color: #f2f2f2">conjecture</b> (Conjecture A) that would improve', 'The bet since 17:35 was a ' + B('conjecture') + ' (Conjecture A) that would improve'],
  ['by 29%. It is unproved: two proof attempts settled special cases and got stuck at the same step.', 'by 29%. It is still unproved. Since 18:43 the lead became ' + B('Theorem J') + ' (ours, now checked in Lean), and at 19:22 two outside preprints were found that already double the constant (not ours). Dubinin’s own exercise, the first open case of Conjecture A, resisted two attacks tonight.'],
  ['no deck covers the Dimitrov lead yet; post draft 2 (page 5) does, and the paper is being rebuilt around it', 'decks “Theorem J, simply” and “How it fits, tonight” cover the Dimitrov lead; post draft 5 (page 5) is the current post draft; the paper (page 6) is recentred on Theorem J'],
  ['Explanations moved here from that frame at 18:49 Vilnius time, 8 Dec 2026, so the frame shows only the tool. Nothing was rewritten.', 'Explanations moved here from that frame at 18:49 Vilnius time, 8 Dec 2026. ' + upd + ' Event times are the save times of the files named in each row.'],
], n);
L.save(n, h);

n = 'Strategy-notes.dc.html'; h = L.load(n);
h = L.rep(h, [
  ['Best finished result: the liar inside the Mandelbrot set, checked in Lean, but already known in other words.', 'Best result of ours tonight: ' + B('Theorem J') + ', checked in Lean (statement frozen by its own prover; no human check). First-phase result: the liar inside the Mandelbrot set, checked in Lean, but already known in other words. The headline improvement of Dimitrov’s constant is ' + B('not ours') + ': two unrefereed November 2026 preprints (He; shou).'],
  ['the decks cover the earlier phase; post draft 2 (page 5) and the paper cover the live lead', 'decks “Theorem J, simply” and “How it fits, tonight” cover the live lead; post draft 5 (page 5) and the paper (page 6) too'],
  ['Explanations moved here from that frame at 18:49 Vilnius time, 8 Dec 2026, so the frame shows only the tool. Nothing was rewritten.', 'Explanations moved here from that frame at 18:49 Vilnius time, 8 Dec 2026. ' + upd + ' Number line: diamonds are other people’s results, circles ours; 0.2812 and 0.3096 are the classical non-reciprocal bounds (Smyth; Dubickas, as cited in FINDINGS F331).'],
], n);
L.save(n, h);

n = 'Lean-notes.dc.html'; h = L.load(n);
h = L.rep(h, [
  ['Headline: the liar inside the Mandelbrot family, checked in Lean.', 'Headline tonight: ' + B('Theorem J') + ' (ours) and ' + B('He’s inequality') + ' (not ours, our check) are checked in Lean. First-phase headline: the liar inside the Mandelbrot family, checked in Lean.'],
  ["Lean and the live lead (Dimitrov's constant): not used yet, on purpose.", "Lean and the live lead (Dimitrov's constant): in use since 20:20."],
  ['That proof never defines capacity; it uses an explicit construction for one spike length. A Lean version of the improvement would need a new two-length construction, and only after Conjecture A is proved on paper.', 'We vendor 10 of its 86 files (Apache-2.0, credited in each file) and built Theorem J on top of them. The doubled constant still needs Theorem R and the reciprocal leg in Lean (lean/THEOREM-J-LEG.md closing plan). Orange dashed marks in the frame = not ours.'],
  ['No Lean file changed since 16:59.', upd + ' Lean files changed at 20:54 (He leg) and 22:06 (Theorem J leg).'],
], n);
L.save(n, h);

n = 'ValueSpaces.dc.html'; h = L.load(n);
h = L.rep(h, [['<b style="color: #0b0b0c">Updated 18:35 Vilnius time, 8 Dec 2026</b>', `<b style="color: #0b0b0c">Checked ${t} Vilnius time, 8 Dec 2026 (sources unchanged since 16:38)</b>`]], n);
L.save(n, h);
for (const [f, a, b] of [['Timeline-notes.dc.html', 740, 840], ['Strategy-notes.dc.html', 800, 900], ['Lean-notes.dc.html', 780, 870]]) {
  let x = require('fs').readFileSync(require('path').join(L.OUT, f), 'utf8');
  x = L.setHeight(x, a, b, f); L.save(f, x);
}
