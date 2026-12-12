try { require(require('path').join(__dirname, '../ds/hook.js')); } catch (e) { console.warn('design-system hook not loaded: ' + e.message); } // LiMA + Marks & Channels pass on every .dc.html written (board/DESIGN-SYSTEM-MAP.md)
const fs = require('fs');
const L = require('./lib');
const { C, md, esc, kicker, section, stamp, head, legend, box, decks, frame } = L;
const T = process.argv[2] || '18:45';
const U = JSON.parse(fs.readFileSync(__dirname + '/urls.json', 'utf8'));
const old = JSON.parse(fs.readFileSync(__dirname + '/math-rows.json', 'utf8'));

// status marks (shape = kind of evidence, value = strength)
const M = {
  lean: `width: 14px; height: 14px; background: ${C.ink}; box-shadow: 0 0 0 3px ${C.paper}, 0 0 0 5px ${C.blue};`,
  proved: `width: 14px; height: 14px; background: ${C.ink};`,
  computed: `width: 14px; height: 14px; background: ${C.grey};`,
  cited: `width: 14px; height: 14px; box-sizing: border-box; border: 2px solid ${C.mute};`,
  conj: `width: 14px; height: 14px; box-sizing: border-box; border: 2px solid ${C.ink}; border-radius: 50%;`,
  refuted: `width: 14px; height: 14px; background: ${C.verm};`,
  open: `width: 12px; height: 12px; border-radius: 50%; background: ${C.blue};`,
};
const LBL = { lean: 'checked in Lean', proved: 'proved here', computed: 'computed only', cited: 'cited / restatement', conj: 'conjecture', refuted: 'refuted', open: 'open' };
const mark = (k) => `<span style="display: block; ${M[k]}"></span>`;

const TAG = {
  substantive: `background: ${C.ink}; color: #fff;`, restatement: `background: ${C.grey}; color: ${C.ink};`,
  trivial: `background: ${C.rule}; color: ${C.mute};`, 'mis-specified': `background: ${C.paper}; color: ${C.vermDk}; border: 1px solid ${C.vermDk};`,
  'not reviewed': `background: transparent; color: ${C.mute}; border: 1px dashed ${C.grey};`,
};
const tag = (t) => t ? `<span style="justify-self: start; font-size: 11px; line-height: 15px; padding: 1px 6px; border-radius: 2px; ${TAG[t] || TAG['not reviewed']}">${esc(t)}</span>` : '<span></span>';
const row = (k, id, text, side, t) => `<div style="display: grid; grid-template-columns: 22px 120px minmax(0, 1fr) 90px 104px; column-gap: 10px; align-items: center; min-height: 36px; padding: 3px 0; border-bottom: 1px solid ${C.rule}">
${mark(k)}<span style="font-family: 'IBM Plex Mono', monospace; font-size: 12px; line-height: 16px; color: ${C.mute}">${esc(id)}</span><span style="font-size: 14px; line-height: 20px">${md(text)}</span><span style="font-size: 12px; line-height: 16px; color: ${C.mute}">${esc(side)}</span>${tag(t)}</div>`;
const group = (title, sub, rows) => `<div style="display: flex; flex-direction: column; gap: 4px">${kicker(title)}${sub ? `<span style="font-size: 13px; line-height: 19px; color: ${C.mute}">${md(sub)}</span>` : ''}<div style="display: flex; flex-direction: column">${rows.join('')}</div></div>`;

// ---- new results from explore/ (from board/page2/MATH-FACTS.md, 18:35) ----
const X = [
  { f: 'explore/MANDELBROT-LIAR.md', t: '16:52', sub: 'The liar said twice, with probabilities, is z² + c. True and machine-checked, but classical: known in other words ([Grim 1993](' + U.grim + ')).', rows: [
    ['lean', 'Thm A(2–3)', 'p ≤ 3/4: revision settles on the one consistent value; above 3/4 a 2-cycle.'],
    ['lean', 'Thm A(4)', 'p = 1: the Boolean 0,1 oscillation, basins split at 1/φ.'],
    ['lean', 'conj', 'x ↦ 1 − p x² is z² + c with c = −p: the liar sits in the Mandelbrot period-2 bulb.'],
    ['proved', 'Prop B', 'The n-fold liar x = 1 − p xⁿ has monodromy group Sₙ.'],
    ['proved', 'Prop C', 'Boolean revision cycles are never mildly attracting.'],
    ['refuted', 'Prop D "iff"', 'Holds for up to 4 occurrences, fails at 5 (counterexample).'],
  ] },
  { f: 'explore/LEHMER-PARADOX.md', t: '16:54', sub: 'One clean statement about paradoxes; the Lehmer side relabels known toral dynamics.', rows: [
    ['lean', 'Thm A (⇐)', 'An invariant integer vector with y·c = ½ forbids odd cycles and static values.'],
    ['proved', 'Thm A', 'Every affine paradox hides a liar, and has even cycles only.'],
    ['proved', 'Cor', 'A paradox\'s revision map is never hyperbolic.'],
    ['cited', 'D3, D5', 'Revision entropy = log Mahler measure; Lehmer ⇔ an entropy gap (Lind).'],
    ['proved', 'Thm B', 'A 10-sentence system with Lehmer\'s polynomial needs exactly 13 T-occurrences.'],
    ['lean', 'lehmer_identity', 'L(z) = (z+1)(z³−1)(z⁶−1) − z⁵. File not yet imported by the Lean root.'],
  ] },
  { f: 'explore/DIMITROV-CONSTANT.md + CHECK', t: '17:35, 17:56', sub: 'The live lead. [Dimitrov 2019](' + U.dimitrov + ') proves the constant (log 2)/4 from a Dubinin capacity bound that ignores shorter spikes.', rows: [
    ['proved', 'Verdict 1', 'The method gives exactly (log 2)/4; the loss is the max-length bound.'],
    ['conj', 'Conj A', 'n spikes ≤ a and n spikes ≤ b have capacity ≤ ((aⁿ + bⁿ)/4)^{1/n}.'],
    ['proved', 'A ⇒ 0.2228', 'If A holds, the constant rises to ½·log((√17 − 1)/2) = 0.2228 (+28.6%). Checked twice.'],
    ['computed', 'Check (2)', 'No counterexample to A for n = 1…6, exact method to 10⁻¹².'],
    ['conj', 'Conj B', 'Many lengths: 0.3096 in general, 0.4457 for reciprocal α.'],
  ] },
  { f: 'explore/TWO-LENGTH-PROOF.md', t: '18:15', sub: 'Proof attempt: Conjecture A proved on special families only.', rows: [
    ['proved', 'Thm 1', 'n = 1, any angle.'],
    ['proved', 'Thm 2', 'The alternating star attains the bound exactly.'],
    ['proved', 'Thm 3, 4', 'Directions on a regular 2n-gon; any "profile-path" configuration.'],
    ['proved', 'Thm 5', 'Obstruction: dissymmetrization cannot reach configurations near the extremal one.'],
  ] },
  { f: 'explore/SN-ATTEMPT-PRELIM.md', t: '18:24', sub: 'Reduces A to one inequality on a circle. The final `SN-ATTEMPT.md` is not written yet.', rows: [
    ['proved', 'Claim 1.2', 'Conj A ⇔ (Sₙ): the largest and the (n+1)-th largest arc peaks add up to ≥ 4.'],
    ['proved', 'Claim 1.3', 'Dimitrov needs only one corner of (Sₙ).'],
    ['proved', 'Cor 2.1', 'Every n-fold symmetric configuration satisfies A.'],
    ['computed', '2nd variation', 'The alternating star is a strict local maximum, n = 2…6.'],
    ['open', '(Sₙ), n ≥ 2', 'Non-symmetric configurations near the star: exactly the cases Dimitrov needs.'],
  ] },
];

// ---- counts by source, for the stacked bars ----
const kinds = ['lean', 'proved', 'computed', 'cited', 'conj', 'refuted', 'open'];
const fill = {
  lean: C.blue, proved: C.ink, computed: C.grey, cited: `repeating-linear-gradient(45deg, ${C.mute} 0 2px, ${C.paper} 2px 6px)`,
  conj: `repeating-linear-gradient(90deg, ${C.ink} 0 2px, ${C.paper} 2px 7px)`, refuted: C.verm, open: '#8fc3e3',
};
const mapOld = { proved: 'proved', cited: 'cited', conj: 'conj', refuted: 'refuted' };
const bars = [];
for (const s of old.sections) { const c = {}; s.rows.forEach((r) => { const k = mapOld[r[0]]; c[k] = (c[k] || 0) + 1; }); bars.push([s.sec.split(' ')[0], c]); }
for (const x of X) { const c = {}; x.rows.forEach((r) => { c[r[0]] = (c[r[0]] || 0) + 1; }); bars.push([x.f.replace(' + CHECK', '').replace('.md', ''), c]); }
const unit = 22;
const barHtml = bars.map(([n, c]) => `<div style="display: grid; grid-template-columns: 250px minmax(0, 1fr) 40px; align-items: center; column-gap: 12px; min-height: 24px"><span style="font-family: 'IBM Plex Mono', monospace; font-size: 12px; color: ${C.mute}">${esc(n)}</span><div style="display: flex; gap: 2px">${kinds.filter((k) => c[k]).map((k) => `<span title="${LBL[k]}" style="display: block; height: 16px; width: ${c[k] * unit - 2}px; background: ${fill[k]}"></span>`).join('')}</div><span style="font-family: 'IBM Plex Mono', monospace; font-size: 12px; color: ${C.mute}; text-align: right">${Object.values(c).reduce((a, b) => a + b, 0)}</span></div>`).join('');
const barLegend = legend(kinds.map((k) => [`width: 14px; height: 14px; background: ${fill[k]};`, LBL[k]]));
const total = bars.reduce((a, [, c]) => a + Object.values(c).reduce((x, y) => x + y, 0), 0);

// ---- the live lead: number line of constants ----
const lo = 0.15, hi = 0.46, W = 1000, x = (v) => Math.round(30 + (v - lo) / (hi - lo) * (W - 60));
const pts = [
  [0.1733, 'record · (log 2)/4', 'Dimitrov 2019, proved', 'solid'],
  [0.2228, 'if Conjecture A', 'all α · +28.6%', 'conj'],
  [0.3096, 'if Conjecture B', 'all α', 'conjB'],
  [0.4407, 'Pritsker', 'reciprocal α, proved', 'solid-s'],
  [0.4457, 'if A', 'reciprocal α', 'conj-s'],
];
const svg = `<svg width="${W}" height="150" viewBox="0 0 ${W} 150" xmlns="http://www.w3.org/2000/svg" style="display: block; font-family: Inter, sans-serif">
<line x1="30" y1="70" x2="${W - 30}" y2="70" stroke="${C.grey}" stroke-width="2"/>
${[0.15, 0.2, 0.25, 0.3, 0.35, 0.4, 0.45].map((v) => `<line x1="${x(v)}" y1="66" x2="${x(v)}" y2="74" stroke="${C.grey}"/><text x="${x(v)}" y="92" font-size="11" fill="${C.mute}" text-anchor="middle">${v.toFixed(2)}</text>`).join('')}
<line x1="${x(0.1733)}" y1="70" x2="${x(0.2228)}" y2="70" stroke="${C.blue}" stroke-width="6"/>
${pts.map(([v, a, b, k], i) => { const up = i % 2 === 0 || i === 3; const cx = x(v); const r = k.endsWith('-s') ? 6 : 9; const solid = k.startsWith('solid'); const ty = i === 4 ? 128 : up ? 26 : 112; const anchor = i >= 3 ? 'end' : 'middle'; const tx = i === 3 ? cx - 4 : i === 4 ? cx + 10 : cx;
  return `<circle cx="${cx}" cy="70" r="${r}" fill="${solid ? C.ink : C.paper}" stroke="${k === 'conjB' ? C.mute : C.ink}" stroke-width="2"/><text x="${tx}" y="${ty}" font-size="13" font-weight="600" fill="${C.ink}" text-anchor="${anchor}">${a}</text><text x="${tx}" y="${ty + 15}" font-size="11" fill="${C.mute}" text-anchor="${anchor}">${v.toFixed(4)} · ${b}</text>`; }).join('')}
</svg>`;
const cover = [
  ['n = 1, any angle', 'proved'], ['the alternating star (equality)', 'proved'], ['directions on a regular 2n-gon', 'proved'],
  ['"profile-path" configurations', 'proved'], ['every n-fold symmetric configuration', 'proved'],
  ['random tests, n ≤ 6', 'computed'], ['non-symmetric, near the star', 'open'],
];
const coverHtml = `<div style="display: flex; flex-wrap: wrap; gap: 8px">${cover.map(([t, k]) => `<span style="display: flex; align-items: center; gap: 8px; padding: 6px 12px; border-radius: 4px; border: ${k === 'open' ? `2px solid ${C.blue}` : `1px solid ${C.grey}`}; font-size: 14px; line-height: 19px">${mark(k)}${esc(t)}</span>`).join('')}</div>`;
const lead = `<div style="padding: 20px 22px; border: 2px solid ${C.blue}; border-radius: 6px; display: flex; flex-direction: column; gap: 12px">
${kicker('LIVE LEAD · CONJECTURE, NOT PROVED · Schinzel–Zassenhaus constant', C.blueDk)}
<span style="font-size: 18px; line-height: 26px; font-weight: 600">A two-spike-length version of Dubinin's hedgehog bound would lift Dimitrov's constant from 0.1733 to 0.2228.</span>
<span style="font-size: 14px; line-height: 21px; color: ${C.mute}">Lower bounds for n·log(house α), α a non-root-of-unity algebraic integer. Filled = proved; ring = conditional.</span>
${svg}
${kicker('WHERE CONJECTURE A IS PROVED · blue = the gap that matters')}
${coverHtml}
</div>`;

// ---- still open ----
const openNew = [
  ['Conj A / (Sₙ)', 'Prove the circle inequality for non-symmetric configurations near the alternating star.', 'explore/SN-ATTEMPT-PRELIM.md §7'],
  ['Dubinin sources', '2014 book §4.4 and the [2018 open-problems chapter](' + U.dubinin + ') unread: Springer login; a Russian reader needed.', 'explore/PRIOR-ART-2.md'],
  ['Thm A prior art', 'Hidden-liar theorem not yet checked against revision theory (Rivello, Gupta–Belnap).', 'explore/LEHMER-PARADOX.md'],
];
const openRows = [...openNew, ...old.open].map(([id, t, src], i) => `<div style="display: grid; grid-template-columns: 22px 150px minmax(0, 1fr) 230px; column-gap: 10px; align-items: center; min-height: 34px; border-bottom: 1px solid ${C.rule}">${mark('open')}<span style="font-family: 'IBM Plex Mono', monospace; font-size: 12px; color: ${i < openNew.length ? C.blueDk : C.mute}${i < openNew.length ? '; font-weight: 500' : ''}">${esc(id)}</span><span style="font-size: 14px; line-height: 20px">${md(t)}</span><span style="font-family: 'IBM Plex Mono', monospace; font-size: 11px; line-height: 15px; color: ${C.mute}">${esc(src)}</span></div>`).join('');

const oldGroups = old.sections.map((s) => group(s.sec, null, s.rows.map((r) => row(mapOld[r[0]], r[1], r[2], r[3], r[4]))));
const newGroups = X.map((x) => group(`${x.f} · ${x.t}`, x.sub, x.rows.map((r) => row(r[0], r[1], r[2], '', ''))));

const body = [
  stamp(T, '`math/CORE.md`, `LAWVERE.md`, `COVER.md`, `O4.md` (all 16:38, unchanged since), `review/REVIEW-1-lit-core.md`; new results from `explore/MANDELBROT-LIAR.md` (16:52), `LEHMER-PARADOX.md` (16:54), `DIMITROV-CONSTANT.md` (17:35), `-CHECK.md` (17:56), `TWO-LENGTH-PROOF.md` (18:15), `SN-ATTEMPT-PRELIM.md` (18:24)'),
  head('KNOWLEDGE ARCHIVE · MATH RECORD · one line per result, condensed', `${total} results · 1 live conjecture · the Gödel question is answered: no truth-value scheme escapes incompleteness`, 'Mark = how sure we are. Tag on the core results = what the outside review said of it.'),
  decks('PRESENTATIONS OF THIS RECORD', [
    ['Truth on a Circle: the Results', 'https://claude.ai/artifact/KhLuZir7p8e9FVxVk8Kj6j', '23 slides, voiced'],
    ['The Mandelbrot liar', 'https://claude.ai/artifact/4HGVJrApRp8up4vDSGpw6K', '20 slides'],
    ['Research paper draft (not submitted)', 'https://claude.ai/artifact/4Cuw8QSFQ5ZkRrg4c92j2b', 'page 6 of this board'],
  ]),
  section('RESULTS BY SOURCE · one block = one result', barLegend + `<div style="display: flex; flex-direction: column; gap: 4px">${barHtml}</div>`),
  lead,
  kicker('NEW SINCE 16:40 · from explore/', C.ink),
  ...newGroups,
  kicker('CORE RESULTS · from math/ · tag = review verdict', C.ink) + legend([['background: #1b1c20; width: 11px; height: 11px;', '`substantive`'], [`background: ${C.grey}; width: 11px; height: 11px;`, '`restatement`'], [`background: ${C.rule}; width: 11px; height: 11px;`, '`trivial`'], [`border: 1px solid ${C.vermDk}; width: 11px; height: 11px;`, '`mis-specified`'], [`border: 1px dashed ${C.grey}; width: 11px; height: 11px;`, '`not reviewed`']]) + `<span style="font-size: 13px; line-height: 19px; color: ${C.mute}">All 23 review findings were answered in \`review/REVIEW-1-response.md\` (16:39): 21 fixed, 2 already fixed.</span>`,
  ...oldGroups,
  box(C.ink, 'O-4 · ONE ATTEMPT ON FABLE · math/O4.md', 'Closed negatively: no circle-specific quantifier exists.', 'Conj 4.3 holds in a corrected, sharper form. One residual unknown (U-1). New to this project, not a positive theorem about truth.', C.mute),
  group(`STILL OPEN · ${openNew.length + old.open.length} · new items in blue`, null, [openRows]),
].join('\n');

process.stdout.write(frame({ title: 'Math record', h: +(process.argv[3] || 3510), body, gap: 28 }));
