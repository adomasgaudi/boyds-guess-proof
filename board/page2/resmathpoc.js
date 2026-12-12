try { require(require('path').join(__dirname, '../ds/hook.js')); } catch (e) { console.warn('design-system hook not loaded: ' + e.message); } // LiMA + Marks & Channels pass on every .dc.html written (board/DESIGN-SYSTEM-MAP.md)
const L = require('./lib');
const { C, md, section, stamp, head, legend, pill, frame } = L;
const T = process.argv[2] || '18:40';

const mk = (k, s) => {
  const b = `display: block; width: ${s}px; height: ${s}px; box-sizing: border-box;`;
  return k === 'F' ? b + `background: ${C.ink};` : k === 'C' ? b + `background: ${C.paper}; border: 2px solid ${C.ink};` : b + `background: ${C.grey};`;
};
const WRH = "https://en.wikipedia.org/wiki/Alp%C3%B6ge's_proof_of_the_Riemann_hypothesis";
const ev = [
  ['10-06', 'F', 24, 'OpenAI posts 722 AI manuscripts on ~372 open problems', 'the original "mathpocalypse" · about half with Lean · [Wikipedia](https://en.wikipedia.org/wiki/OpenAI_bulk_release_of_mathematical_papers)'],
  ['10-07', 'F', 16, '3 withdrawn, 14 revised · boycott call by the AHM', 'a sign error broke one argument · [Retraction Watch](https://retractionwatch.com/2026/10/08/openai-withdraws-preprints-722-manuscripts-unsolved-math-problems/)'],
  ['10-15', 'F', 16, 'Lean ships verified kernels', '`lake check --paranoid` · we have it in v4.36.0'],
  ['10-26', 'C', 12, 'More OpenAI claims: local smoothing, Yang–Mills existence', '[Wikipedia list](https://en.wikipedia.org/wiki/List_of_mathematical_discoveries_made_with_artificial_intelligence)'],
  ['11-20', 'F', 28, 'Alpöge + Claude release a ~17 M-line Lean proof of RH', 'GRH only for Dirichlet L-functions · [SciAm](https://www.scientificamerican.com/article/anthropic-mathematician-claims-to-prove-riemann-hypothesis-most-famous-problem-in-all-of-math/)'],
  ['11-21', 'F', 28, 'Lean FRO + Mathlib certify statement and proof', 'comparator + several kernels · [TNW](https://thenextweb.com/news/lean-mathlib-certify-riemann-hypothesis-proof-alpoge-claude) · [Sutherland](https://math.mit.edu/~drew/grh/)'],
  ['11-27', 'C', 16, 'Schiller audit: "not a certification of the claimed proof"', 'degenerate witnesses? open · [arXiv 2611.37492](https://arxiv.org/abs/2611.37492)'],
  ['12-02', 'C', 16, 'Anthropic: invariant subspace problem, negative answer', 'no outside expert verdict · [Interesting Engineering](https://interestingengineering.com/culture/claude-counterexample-hilbert-space-invariant-subspace-problem)'],
  ['12-03', 'C', 12, 'DeepMind + Pagano: Cohen–Lenstra 5-torsion', 'Lean not public · [Crypto Briefing](https://cryptobriefing.com/google-deepmind-cohen-lenstra-conjecture-gemini-4/)'],
  ['12-04', 'C', 20, 'OpenAI: smooth 4D Poincaré disproved', 'outside build checks existence of one exotic S⁴ only · [TNW](https://thenextweb.com/news/openai-smooth-4d-poincare-conjecture-disproof)'],
  ['12-07', 'C', 20, 'Alpöge: abc and Vojta announced', 'statements only so far · [AI Weekly](https://aiweekly.co/alerts/anthropics-alpge-claims-claude-aided-abc-vojta-proofs)'],
  ['12-08', 'W', 12, 'CNN: "Did AI kill math?"', '[KEYT / CNN](https://keyt.com/news/national-world/cnn-other/2026/12/08/did-ai-kill-math-how-the-field-has-changed-forever/)'],
];
const timeline = `<div style="position: relative; display: flex; flex-direction: column">
<div style="position: absolute; left: 127px; top: 8px; bottom: 8px; width: 2px; background: #d8d6cf"></div>
${ev.map(([d, k, s, t, sub]) => `<div style="display: grid; grid-template-columns: 96px 64px minmax(0, 1fr); align-items: center; min-height: 48px; padding: 4px 0">
<span style="font-family: 'IBM Plex Mono', monospace; font-size: 13px; color: ${C.mute}">2026-${d}</span>
<div style="display: flex; justify-content: center"><span style="${mk(k, s)}"></span></div>
<div style="display: flex; flex-direction: column; gap: 2px; min-width: 0"><span style="font-size: ${s >= 24 ? 17 : 15}px; line-height: 22px;${s >= 24 ? ' font-weight: 600;' : ''}">${md(t)}</span><span style="font-size: 13px; line-height: 18px; color: ${C.mute}">${md(sub)}</span></div>
</div>`).join('\n')}
</div>`;

const col = (title, color, items, border) => `<div style="display: flex; flex-direction: column; gap: 8px; padding: 16px 18px; border: ${border}; border-radius: 6px"><span style="font-size: 12px; line-height: 16px; font-weight: 600; letter-spacing: 0.06em; color: ${color}">${title}</span>${items.map((t) => `<span style="font-size: 14px; line-height: 20px">${md(t)}</span>`).join('')}</div>`;
const verified = `<div style="display: grid; grid-template-columns: repeat(3, minmax(0, 1fr)); gap: 16px">
${col('FORMALLY CHECKED', C.ink, ['RH (Mathlib statement), many kernels', 'One exotic S⁴ exists (existence only)', 'RH: "trivial True predicate" question still open'], `2px solid ${C.ink}`)}
${col('CLAIMS ONLY', C.mute, ['Invariant subspace · Cohen–Lenstra · abc/Vojta · VP≠VNP · ω = 9/4 · Navier–Stokes ×2'], `2px solid ${C.mute}`)}
${col('PULLED BACK', C.vermDk, ['OpenAI October dump: 3 withdrawn, 14 revised', 'some Lean proved weaker statements'], `2px solid ${C.verm}`)}
</div>`;

const lessons = [
  ['Compiling is not enough: the statement is the risk', 'done', 'Challenge files + comparator; a changed statement is rejected (`lean/RUNLOG.md`)'],
  ['Report scope honestly, as Sutherland did for GRH', 'done', 'every claim labelled; Lean covers 13 statements only'],
  ['Multiple kernels are now normal practice', 'partly', '`lake check` PASS (49 min); `--paranoid` result not recorded yet'],
  ['Keep a short human write-up beside the Lean', 'done', '`explore/MANDELBROT-LIAR.md`, paper draft'],
  ['Check the AI-discoveries list before calling anything new', 'done', 'two prior-art passes; our best result turned out known (Grim 1993)'],
  ['Check solved status before picking a target', 'done', 'learned the hard way: two targets were already solved (see report 3)'],
];
const lessonsHtml = `<div style="display: flex; flex-direction: column">${lessons.map(([t, s, n]) => `<div style="display: grid; grid-template-columns: minmax(0, 1fr) 70px 430px; column-gap: 16px; align-items: center; min-height: 40px; border-bottom: 1px solid ${C.rule}"><span style="font-size: 15px; line-height: 21px">${md(t)}</span>${pill(s, s)}<span style="font-size: 13px; line-height: 18px; color: ${C.mute}">${md(n)}</span></div>`).join('')}</div>`;

const body = [
  stamp(T, '`research/MATHPOCALYPSE.md` (16:31; covers 2026-10-08 → 12-08), project status from `lean/RUNLOG.md` (17:56), `explore/PRIOR-ART-1.md`, `-2.md` (17:54). No news gathered after 16:31'),
  head('RESEARCH REPORT · 2 of 3', 'RH machine-checked · a 722-paper dump · a weekly flood of claims', 'In every big case the question was "is the statement the intended one?", not "does it compile?"'),
  section('TIMELINE · mark size = importance', legend([[mk('F', 14), 'fact'], [mk('C', 14), 'claim, unchecked'], [mk('W', 14), 'weak source']]) + timeline),
  section('WHAT IS ACTUALLY VERIFIED', verified),
  section('WHAT THIS PROJECT TOOK FROM IT · status at 18:30', lessonsHtml),
].join('\n');

process.stdout.write(frame({ title: 'Mathpocalypse', h: +(process.argv[3] || 1500), body, gap: 30 }));
