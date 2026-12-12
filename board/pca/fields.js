// Tags each finding with its mathematical field, from its text and source file.
// Keyword scores per field; the source file adds weight; highest score wins, ties by the order of FIELDS.
// Used by build2.js (areas "by maths field"). Run `node fields.js` for counts and a sample.
const FIELDS = [
  { k: "logic", name: "Logic: Gödel and truth theories" },
  { k: "dyn", name: "Dynamics: Mandelbrot and maps" },
  { k: "pot", name: "Potential theory: capacity and hedgehogs" },
  { k: "nt", name: "Number theory: Schinzel–Zassenhaus, Mahler, Boyd" },
  { k: "lean", name: "Formal verification: Lean" },
  { k: "num", name: "Numerics and computer checks" },
  { k: "meta", name: "Project, tools and literature process" },
];
const KW = {
  logic: [/g[öo]del/i, /\bliar/i, /truth[- ]?value/i, /\btruth\b/i, /\bT-free\b/, /\bfragment/i, /paradox/i, /tautolog/i, /\blogic/i, /connective/i, /negation/i, /diagonal/i, /incomplete/i, /consisten/i, /Lawvere/, /Kripke/, /revision/i, /Priest/, /\bField\b/, /Bacon/, /Grim/, /\bQ\b/, /arithmetic/i, /semantic/i, /fixed point/i, /provab/i, /sentence/i, /monodrom/i, /many-valued/i, /Łukasiewicz|Lukasiewicz/, /quantifier/i, /reflection/i, /\bFOUR\b/, /contextual/i, /sheaf|sheaves|categor/i, /S¹|circle-valued/],
  dyn: [/Mandelbrot/i, /Julia/i, /tent map/i, /doubling/i, /chao/i, /\bperiod/i, /orbit/i, /entropy/i, /cat map/i, /logistic/i, /bifurcat/i, /iterat/i, /dynamic/i, /x ↦|↦ 1 − x²|1 − x²/, /Fibonacci liar/i, /\bmap\b/i, /attract/i, /branch point/i, /parameter space/i, /Yuzvinskii|Bowen/, /toral|torus|automorphism/i, /hyperbolic component/i, /coin_a/],
  pot: [/capacit/i, /hedgehog/i, /Dubinin/i, /spike/i, /polariz/i, /Pritsker/i, /transfinite/i, /Green/i, /\bTheorem J\b|\bThm J\b/, /\bJ2\b/, /two-length/i, /alternating star/i, /Conjecture A/, /Claim E/i, /convexity/i, /symmetri[sz]/i, /conformal/i, /logarithmic/i, /disk|disc\b/i, /\bsplit\b/i, /\bstar\b/i],
  nt: [/Schinzel/i, /Zassenhaus/i, /Mahler/i, /Boyd/i, /Lehmer/i, /\bhouse\b/i, /algebraic integer/i, /reciprocal/i, /Smyth/i, /resultant/i, /\bm\(\d+\)/, /Dimitrov/i, /cyclotomic/i, /conjugate/i, /minimal polynomial/i, /\bdegree\b/i, /Salem|Pisot/i, /\bHe('s| Qijun)\b/, /Theorem K\b/, /Theorem F\b/, /0\.3794|0\.2114/, /2\^\{?1\/\d+/],
  lean: [/\bLean\b/, /\blake\b/, /Mathlib/, /kernel/i, /lean-eval/i, /formali[sz]/i, /\bsorry\b/, /comparator/i, /\.lean\b/],
  num: [/numeric/i, /brute[- ]force/i, /box-by-box/i, /certificate/i, /floating point/i, /interval arithmetic/i, /computed/i, /\bchecks?\b/i, /re-deriv/i, /\bto \d+ (digits|decimal)/i, /sampl/i, /grid search|search over/i, /optimi[sz]/i, /\bBFS\b|bfs/],
  meta: [/board/i, /\baudit/i, /frame/i, /\bopinion\b/i, /\bplan\b/i, /target/i, /preprint/i, /Zenodo/i, /\bAI\b|agent|model/i, /video/i, /\bdeck\b/i, /referee/i, /session/i, /tool/i, /\bpaper\b/i, /novel/i, /prior art/i, /release/i],
};
const SRC = [
  [/^math\/(CORE|O4|LAWVERE|COVER)|^rethink|^lit\/LITMAP|^review\/REVIEW-1|^ledger|^WRITEUP|^deck\/GODEL/i, "logic", 3],
  [/MANDELBROT|LEHMER-PARADOX|EXPLORE-1/i, "dyn", 2],
  [/DUBININ|TWO-LENGTH|PROVABLE-GAIN|SN-ATTEMPT|STRESS-SN|THEOREM-J|PerArc|PRIOR-ART-2/i, "pot", 2],
  [/BOYD|KAPPA|DIMITROV|PRIOR-ART-HE|HE-LEG|He\.lean|SchinzelZassenhaus|NEXT-TARGET|REFEREE-RUZSA/i, "nt", 2],
  [/^lean\/|\.lean\b|TARGETS|WEYL-FEASIBILITY/i, "lean", 3],
  [/numerics|\.log\b|-check\.js|CHECK\.md/i, "num", 2],
  [/^board|^research|^insights|^video|^orchestrator|^HANDOFF|^PLAN|^RESULTS|APP-MOCKUPS|^paper\/build/i, "meta", 2],
];
function tag(text, src, kind) {
  const sc = {}; FIELDS.forEach(f => { sc[f.k] = 0; });
  for (const k in KW) for (const re of KW[k]) if (re.test(text)) sc[k] += 1;
  for (const [re, k, w] of SRC) if (re.test(src)) sc[k] += w;
  if (kind === "lean") sc.lean += 3;
  if (kind === "computed") sc.num += 2;
  if ((kind === "observed" || kind === "computed") && !/^(board|video|research|insights)/.test(src)) { let n = 0; for (const re of KW.num) if (re.test(text)) n++; sc.num += 2 * n; }
  if (src === "outside" || /^outside/.test(src)) sc.meta += 2;
  let best = FIELDS[0].k;
  for (const f of FIELDS) if (sc[f.k] > sc[best]) best = f.k;
  if (sc[best] === 0) best = "meta";
  return best;
}
module.exports = { FIELDS, tag };
if (require.main === module) {
  const o = require("./pca.json"); const c = {};
  const t = o.rows.map(r => tag(r.text, r.src, r.kindRaw || r.kind));
  t.forEach(k => { c[k] = (c[k] || 0) + 1; }); console.log(c);
  const only = process.argv[2];
  o.rows.forEach((r, i) => { if (!only || t[i] === only) if (!only ? i % 7 === 0 : true) console.log(t[i].padEnd(5), r.id.padEnd(6), r.src.slice(0, 34).padEnd(34), r.text.slice(0, 95)); });
}
