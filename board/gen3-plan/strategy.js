try { require(require('path').join(__dirname, '../ds/hook.js')); } catch (e) { console.warn('design-system hook not loaded: ' + e.message); } // LiMA + Marks & Channels pass on every .dc.html written (board/DESIGN-SYSTEM-MAP.md)
// Strategy.dc.html — RESULTS: what we know. Live lead first, then the settled Gödel-phase outcomes.
const { C, L, MONO, a, f, eyebrow, stamp, mark, legend, deckLinks, page, hedgehog, constantLine } = require('./lib');
const NOW = process.argv[2] || '18:40';
const W = 1200, H = +process.argv[3] || 1764;

// Live lead: what is proved, observed and open (explore/TWO-LENGTH-PROOF.md, SN-ATTEMPT-PRELIM.md, DIMITROV-CONSTANT-CHECK.md, PRIOR-ART-2.md)
const lead = [
  ['proved', 'If Conjecture A holds, the constant 0.2228 follows with no other gap', 'checked independently', 'DIMITROV-CONSTANT-CHECK §3'],
  ['proved', 'Conjecture A for one long and one short spike (n = 1), any angle', 'proved here', 'TWO-LENGTH-PROOF Thm 1'],
  ['proved', 'Conjecture A when the 2n directions form a regular 2n-gon, any choice of long spikes; more generally along a "profile path"', 'proved here', 'TWO-LENGTH-PROOF Thm 3–4'],
  ['proved', 'Conjecture A for every n-fold symmetric hedgehog, at any angle between long and short spikes', 'proved here, first pass; not yet checked by a second agent', 'SN-ATTEMPT-PRELIM Prop 2'],
  ['proved', 'Obstruction: the standard tool (Dubinin\'s dissymmetrization) cannot reach the configurations that matter', 'proved here', 'TWO-LENGTH-PROOF Thm 5'],
  ['proved', 'Conjecture A is equivalent to one inequality about points on a circle, (S<sub>n</sub>)', 'proved here', 'TWO-LENGTH-PROOF §7; PRELIM §1'],
  ['observed', 'The alternating star is a strict local maximum (n = 2 … 6)', 'computed only', 'SN-ATTEMPT-PRELIM'],
  ['observed', 'No counterexample: n ≤ 4 every order; n = 5, 6 sampled (search finishing)', 'computed only', 'DIMITROV-CONSTANT-CHECK §2'],
  ['open', '<b>The general case: arbitrary spike directions.</b> Needs a way to let short spikes slide toward long ones', 'the gap where both attempts stop', 'TWO-LENGTH-PROOF verdict'],
  ['open', 'Is it new? Not found in print, but two Dubinin sources are unread', 'cited search, medium confidence', 'PRIOR-ART-2'],
];
const leadRows = lead
  .map(([k, t, lab, src]) => `<div style="display: grid; grid-template-columns: 20px minmax(0, 1fr) 210px 200px; column-gap: 12px; align-items: center; min-height: 30px; border-bottom: 1px solid ${C.rule}${k === 'open' ? `; background: ${C.paleBlue}` : ''}">${mark[k]}<span style="font-size: 14px; line-height: 19px">${t}</span><span style="font-size: 12px; line-height: 16px; color: ${k === 'open' ? C.blue : C.muted}">${lab}</span><span style="font-size: 12px; line-height: 16px; text-align: right">${f(src)}</span></div>`)
  .join('');

// Earlier outcomes (Gödel and self-reference phase, 15:41–17:07). Unchanged since 16:57; summarized from the 24 rows of the earlier frame.
const groups = [
  ['New to this project, checked', C.ink, 'done', [
    ['Liar in the Mandelbrot set: doubled liar is z² + c', 'known in other words: ' + a(L.grim, 'Grim 1993')],
    ['Product liar theorem, checked in Lean', f('ProductLiar.lean')],
    ['Hidden liar in every affine paradox', f('LehmerParadox.lean')],
    ['Monodromy and paradox are orthogonal', f('math/COVER.md Thm 3.1')],
    ['n-fold liar has monodromy group Sₙ', f('MANDELBROT-LIAR §3')],
  ]],
  ['True, but known in other words', C.muted, 'observed', [
    ['Circle-valued truth restates revision theory', f('math/CORE.md')],
    ['Statically S¹ adds only divisibility (ℚ/ℤ)', f('math/CORE.md')],
    ['Lawvere: Gödel\'s diagonal lemma never sees truth values', f('math/LAWVERE.md')],
    ['Covering reading: real but thin', f('math/COVER.md')],
    ['"Least chaotic paradox" = Lehmer\'s problem, relabelled', f('LEHMER-PARADOX Thm B')],
    ['Review reconciled: 21 fixed, 0 rejected', f('review/')],
    ['Mandelbrot picture rated 2/10 for a dynamicist', f('MANDELBROT-LIAR')],
    ['Mandelbrot liar prior art found', f('PRIOR-ART-1')],
  ]],
  ['Dead ends and no-gos', C.grey, 'dead', [
    ['No escape from Gödel in any logic (the original question)', f('math/CORE.md Thm 6.1')],
    ['Circle quantifier (O-4) is the Kleene one', f('math/O4.md')],
    ['Rotation liar is trivial', f('CORE Thm 2.1')],
    ['"Nothing beyond FOUR" refuted', f('CORE Thm 3.3')],
    ['Dimitrov in Lean: ' + a(L.mlgraham, 'already done by others'), f('dimitrov/STATUS.md')],
    ['Weyl bound from GRH: hard step public', f('WEYL-FEASIBILITY')],
    ['Killed: multilinear extension, half-negation, Yablo on a circle', f('EXPLORE-1 §6')],
  ]],
  ['Still open from that phase', C.blue, 'open', [
    ['Branch points in the modulus direction', f('PRIOR-ART-1 Dir. 2')],
    ['In-range branch points: full criterion', f('MANDELBROT-LIAR §4')],
    ['Berry phase of the liar (speculative)', f('EXPLORE-1 §4')],
    ['O-4 residual unknown U-1', f('math/O4.md §7')],
  ]],
];
const maxN = Math.max(...groups.map((g) => g[3].length));
const groupCols = groups
  .map(([name, col, mk, items]) => `<div style="display: flex; flex-direction: column; gap: 6px; min-width: 0">
<div style="display: flex; align-items: center; gap: 8px">${mark[mk]}<span style="font-size: 14px; font-weight: 600">${name}</span><span style="font-family: ${MONO}; font-size: 12px; color: ${C.muted}">${items.length}</span></div>
<div style="height: 8px; width: ${(items.length / maxN) * 100}%; background: ${col}"></div>
${items.map(([t, s]) => `<div style="display: flex; flex-direction: column; padding: 4px 0; border-bottom: 1px solid ${C.rule}"><span style="font-size: 13px; line-height: 18px">${t}</span><span style="font-size: 11px; line-height: 15px">${s}</span></div>`).join('')}
</div>`)
  .join('');

const body = `
${stamp(NOW, `${f('explore/TWO-LENGTH-PROOF.md')} (18:15), ${f('explore/SN-ATTEMPT-PRELIM.md')} (18:24), ${f('explore/DIMITROV-CONSTANT-CHECK.md')} (17:56, search still finishing), ${f('explore/PRIOR-ART-2.md')} (17:54), ${f('explore/DIMITROV-CONSTANT.md')} (17:35), ${f('FINDINGS.md')} F243–F264; earlier outcomes from ${f('math/')}, ${f('explore/')}, ${f('review/')} (unchanged since 17:07). Project files are local, so they are named, not linked.`)}
<div style="display: flex; flex-direction: column; gap: 8px">${eyebrow('RESULTS · what we know')}
<h1 style="margin: 0; font-size: 28px; line-height: 35px; font-weight: 600">No theorem that matters yet. The live lead is a conjecture.</h1>
<p style="margin: 0; font-size: 16px; line-height: 24px; color: ${C.muted}; max-width: 1000px">Best finished result: the liar inside the Mandelbrot set, checked in Lean, but already known in other words. Our own best findings rate S1 I1 on the log scales in ${f('FINDINGS.md')} (a Riemann-level result is S3 I5).</p></div>

<div style="display: flex; flex-direction: column; gap: 12px; padding: 20px 24px; border: 2px solid ${C.blue}; border-radius: 8px; background: #ffffff">
${eyebrow('THE LIVE LEAD · DIMITROV\'S CONSTANT · CONJECTURE, NOT PROVED', C.blue)}
<div style="display: flex; gap: 24px; align-items: center">
${hedgehog({ size: 150, n: 4, b: 0.6 })}
<div style="display: flex; flex-direction: column; gap: 8px; min-width: 0">
<span style="font-size: 17px; line-height: 25px"><b>Conjecture A.</b> Draw n spikes of length ≤ a and n of length ≤ b from one point, in any directions. Then the set's capacity is at most ((aⁿ + bⁿ)/4)<sup>1/n</sup>.</span>
<span style="font-size: 14px; line-height: 21px; color: ${C.muted}">Picture: the alternating star (black = long, blue = short), where the bound is exactly attained. ${a(L.dimitrov, 'Dimitrov (2019)')} used one length for all spikes and got (log 2)/4 = 0.1733. Using both lengths would give ½·log((√17 − 1)/2) = 0.2228. Capacity tools come from Dubinin: ${a(L.dubinin84, '1984 paper')}, ${a(L.dubinin94, '1994 survey')}.</span>
</div></div>
${constantLine({ width: W - 96 - 52 })}
${legend([['proved', 'proved'], ['observed', 'computed only'], ['open', 'open']])}
<div style="display: flex; flex-direction: column">${leadRows}</div>
</div>

<div style="display: flex; flex-direction: column; gap: 10px">${eyebrow('EARLIER OUTCOMES · the Gödel and self-reference phase, 15:41–17:07 · settled · bar length = number of outcomes')}
<div style="display: grid; grid-template-columns: repeat(4, minmax(0, 1fr)); gap: 24px">${groupCols}</div></div>

${deckLinks('EXPLAINED IN · the decks cover the earlier phase; post draft 2 (page 5) and the paper cover the live lead')}
`;

process.stdout.write(page({ title: 'Results', w: W, h: H, body }));
