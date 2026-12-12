try { require(require('path').join(__dirname, '../ds/hook.js')); } catch (e) { console.warn('design-system hook not loaded: ' + e.message); } // LiMA + Marks & Channels pass on every .dc.html written (board/DESIGN-SYSTEM-MAP.md)
const L = require('./lib');
const { C, md, esc, kicker, section, stamp, head, legend, frame } = L;
const T = process.argv[2] || '18:50';

// verdict marks: value = how known
const V = {
  known: `width: 14px; height: 14px; background: ${C.ink};`,
  partly: `width: 14px; height: 14px; background: linear-gradient(90deg, ${C.ink} 50%, ${C.paper} 50%); box-sizing: border-box; border: 2px solid ${C.ink};`,
  new: `width: 14px; height: 14px; box-sizing: border-box; border: 2px solid ${C.blue}; background: ${C.paper};`,
  unread: `width: 14px; height: 14px; background: ${C.grey};`,
};
const vm = (k) => `<span style="display: block; ${V[k]}"></span>`;
const checks = [
  ['PRIOR-ART-1 · 16:45', [
    ['known', 'Doubled liar = x ↦ 1 − x², the logistic liar', '[Grim 1993](https://pgrim.org/articles/self-referenceandchaosinfuzzylogic.pdf)'],
    ['known', 'Escape-time pictures of paradoxes', '[Mar & Grim 1991](https://pgrim.org/articles/patternandchaos.pdf)'],
    ['known', 'Product ∧ for self-referential sentences', '[Vezerides & Kehagias 2003](https://arxiv.org/abs/cs/0309046)'],
    ['new', 'The liar family as a segment of the Mandelbrot set', 'not found; trivial once seen'],
    ['known', 'Galois group = monodromy of moving roots', '[Sottile & Yahl survey](https://arxiv.org/abs/2108.07905)'],
    ['partly', 'Consistent values as a branched cover (S₃ for the tripled liar)', 'no hit; application new, maths classical'],
    ['known', 'Entropy = log Mahler measure; Lehmer ⇔ small entropy', '[Lind & Schmidt](https://arxiv.org/abs/1803.05862)'],
    ['known', '"Chaos is quantised" phrasing', '[Chervonyi, Gukov & Luong 2026](https://arxiv.org/abs/2610.30277)'],
  ]],
  ['PRIOR-ART-2 · 17:54 · the live lead', [
    ['new', 'Conjectures A/B (two- and many-length hedgehog bounds)', 'not found in [Dimitrov 2019](https://arxiv.org/abs/1912.12545), [van Ittersum–Ringeling–Zudilin](https://arxiv.org/abs/2105.14837), [Pritsker](https://arxiv.org/abs/2101.06710)'],
    ['known', '(log 2)/4 binds only for reciprocal α with circle conjugates', 'Smyth; Dimitrov Thm 6; Pritsker Thm 1'],
    ['new', 'Any improvement of (log 2)/4 since 2019', 'none found ([Habegger–Schmidt](https://arxiv.org/abs/2111.01870), [Cangini 2026](https://arxiv.org/abs/2610.28782))'],
    ['unread', 'Dubinin 2014 book §4.4; [2018 open-problems chapter](https://doi.org/10.1007/978-3-319-70154-7_5)', 'Springer login; "the single most likely place"'],
    ['unread', '[Akhmedzyanova–Dubinin 1999](https://www.mathnet.ru/eng/ivm590)', 'Russian; inequality signs lost in extraction'],
  ]],
];
const checkHtml = checks.map(([t, rows]) => `<div style="display: flex; flex-direction: column; gap: 2px">${kicker('explore/' + t)}${rows.map(([k, c, s]) => `<div style="display: grid; grid-template-columns: 22px minmax(0, 1fr) 440px; column-gap: 10px; align-items: center; min-height: 36px; border-bottom: 1px solid ${C.rule}">${vm(k)}<span style="font-size: 14px; line-height: 20px">${md(c)}</span><span style="font-size: 13px; line-height: 18px; color: ${C.mute}">${md(s)}</span></div>`).join('')}</div>`).join('');

const qbar = (n) => `<div style="display: flex; gap: 3px">${[0, 1, 2, 3].map((i) => `<span style="display: block; width: 34px; height: 14px; background: ${i < n ? C.ink : C.rule}"></span>`).join('')}</div>`;
const qs = [
  ['Q1', 2, 'partly', 'Static values known (Kripke, Priest, Łukasiewicz, Field); the monodromic version restates revision theory.'],
  ['Q2', 2, 'partly', 'Lawvere/Yanofsky give the generic answer; no paper treats a covering-space truth object.'],
  ['Q3', 2, 'partly', 'Known cases drop consistency, Q-content, ω-consistency or LEM.'],
  ['Q4', 4, 'answered', 'Spencer-Brown, Kauffman and revision theory: liar = oscillation = imaginary value.'],
];
const qHtml = `<div style="display: flex; flex-direction: column">${qs.map(([q, n, w, t]) => `<div style="display: grid; grid-template-columns: 40px 150px 80px minmax(0, 1fr); column-gap: 12px; align-items: center; min-height: 38px; border-bottom: 1px solid ${C.rule}"><span style="font-family: 'IBM Plex Mono', monospace; font-size: 14px; font-weight: 500">${q}</span>${qbar(n)}<span style="font-size: 13px; color: ${C.mute}">${w}</span><span style="font-size: 14px; line-height: 20px">${md(t)}</span></div>`).join('')}</div>`;

const clusters = [
  ['A', 'Revision theory and dynamical semantics', 12, 'Period-2 baseline; our liar results restate it', '[Grim 1993](https://philarchive.org/rec/GRISAC-3)'],
  ['B', 'Kripke-style fixed points, grounded truth', 8, 'Static gap value already answers Q1', 'Kripke 1975 (no link in files)'],
  ['C', 'Imaginary values, cyclic negation', 8, 'Liar as i; Post\'s cyclic negation = rotation', '[Kauffman 2017](https://mdpi.com/1099-4300/19/7/347)'],
  ['D', 'Paraconsistent and relevant arithmetic', 8, 'Gödel escapes only by changing the logic', 'Priest 1979 (no link in files)'],
  ['E', 'Łukasiewicz and probabilistic naive truth', 10, 'Consistent but ω-inconsistent: the bar to beat', '[Hájek–Paris–Shepherdson](https://www.cambridge.org/core/journals/journal-of-symbolic-logic/article/abs/liar-paradox-and-fuzzy-logic/8E1EA9414B24DF2052D0E5E42EA29282)'],
  ['F', 'Contraction-free substructural truth', 13, 'Dropping contraction alone is not enough', '[Field 2008 (review)](https://ndpr.nd.edu/reviews/saving-truth-from-paradox/)'],
  ['G', 'Diagonal arguments and Lawvere', 5, 'Generic answer to Q2', '[Roberts 2023](https://arxiv.org/abs/2110.00239)'],
  ['H', 'Quantum, sheaf, complex-valued', 5, 'Liar as an obstruction to a global section', '[Abramsky et al. 2015](https://arxiv.org/abs/1502.03097)'],
  ['I', 'Formalized incompleteness', 3, 'Lean library for the Gödel bridge', '[Saitou & Noguchi 2026](https://arxiv.org/abs/2609.13780)'],
  ['J', 'Proof-assistant trust', 4, 'Kernel bugs, verified kernels', '[de Moura 2026](https://leodemoura.github.io/blog/2026-10-15-lean-now-ships-with-verified-kernels/)'],
];
const clHtml = `<div style="display: flex; flex-direction: column">${clusters.map(([k, t, n, s, l]) => `<div style="display: grid; grid-template-columns: 24px 330px 140px minmax(0, 1fr); column-gap: 12px; align-items: center; min-height: 40px; border-bottom: 1px solid ${C.rule}"><span style="font-family: 'IBM Plex Mono', monospace; font-size: 13px; color: ${C.mute}">${k}</span><div style="display: flex; flex-direction: column"><span style="font-size: 14px; line-height: 19px; font-weight: 500">${esc(t)}</span><span style="font-size: 13px; line-height: 18px; color: ${C.mute}">${md(s)}</span></div><div style="display: flex; align-items: center; gap: 8px"><span style="display: block; height: 12px; width: ${n * 8}px; background: ${C.mute}"></span><span style="font-family: 'IBM Plex Mono', monospace; font-size: 12px; color: ${C.mute}">${n}</span></div><span style="font-size: 13px; line-height: 18px">${md(l)}</span></div>`).join('')}</div>`;

const top = [
  ['[Hájek, Paris & Shepherdson 2000](https://www.cambridge.org/core/journals/journal-of-symbolic-logic/article/abs/liar-paradox-and-fuzzy-logic/8E1EA9414B24DF2052D0E5E42EA29282), with [Restall 1993](https://consequently.org/writing/arithluk/)', 'The ω-inconsistency wall for Łukasiewicz naive truth.'],
  ['[Bacon 2013](https://philarchive.org/archive/BACCPA-3)', 'Proof-theoretic ω-inconsistency; may apply regardless of the circle.'],
  ['[Field 2008](https://ndpr.nd.edu/reviews/saving-truth-from-paradox/) (review)', 'The ω-consistent naive-truth benchmark.'],
  ['[Gupta & Belnap 1993](https://plato.stanford.edu/archives/spr2023/entries/truth-revision/) (SEP), Kauffman–Varela 1980, [Kauffman 2017](https://mdpi.com/1099-4300/19/7/347)', 'The restatement baseline for the monodromic liar.'],
  ['[Abramsky et al. 2015](https://arxiv.org/abs/1502.03097)', 'Liar as a cohomological obstruction; closest to liar = monodromy.'],
];
const topHtml = `<div style="display: flex; flex-direction: column">${top.map(([w, t], i) => `<div style="display: grid; grid-template-columns: 28px minmax(0, 1fr); column-gap: 8px; align-items: baseline; padding: 7px 0; border-bottom: 1px solid ${C.rule}"><span style="font-family: 'IBM Plex Mono', monospace; font-size: 15px; font-weight: 500">${i + 1}</span><div style="display: flex; flex-direction: column; gap: 2px"><span style="font-size: 15px; line-height: 21px; font-weight: 500">${md(w)}</span><span style="font-size: 13px; line-height: 18px; color: ${C.mute}">${md(t)}</span></div></div>`).join('')}</div>`;

const body = [
  stamp(T, '`lit/LITMAP.md`, `lit/refs.bib` (16:20, unchanged since), `explore/PRIOR-ART-1.md` (16:45), `explore/PRIOR-ART-2.md` (17:54). Links are the ones these files give'),
  head('KNOWLEDGE ARCHIVE · LITERATURE · 71+ works mapped, 2 novelty checks', 'Our best results are known in other words · the live conjecture was not found in print', 'No paper does circle-valued truth, but every ingredient exists separately.'),
  section('NOVELTY CHECKS · what each claim turned out to be', legend([[V.known, 'known'], [V.partly, 'partly known'], [V.new, 'not found (apparently new)'], [V.unread, 'unread: needs library access']]) + checkHtml, 10),
  section('THE FOUR ORIGINAL QUESTIONS · bar = how far the literature already answers it', qHtml),
  section('PRIOR-WORK CLUSTERS · bar = works mapped · right: one representative', clHtml),
  section('TOP 5 MUST-READS', topHtml),
].join('\n');

process.stdout.write(frame({ title: 'Literature and explorations', h: +(process.argv[3] || 1490), body, gap: 30 }));
