// Grades every FINDINGS.md row for the remade surprise grid (Board - Remake Surprise Grid, 9 Dec 2026).
// Y = surprise level: the most advanced reader to whom the result would be news (0 = not a result).
// X = novelty evidence: how close the nearest known work is, from our searches ("ns" = not searched).
// P = proof level (ordered): 1 computed/observed, 2 proved on paper, 3 AI-refereed, 4 Lean-checked. Nothing is human-checked.
const { rows, ST, plain } = require("./data.js");

const YL = [
  [0, "Not a result", "record, check, decision, opinion"],
  [1, "12th grade", "a strong school student would see it"],
  [2, "Undergraduate", "news to a maths undergraduate"],
  [3, "Graduate", "news to a graduate student; a specialist expects it"],
  [4, "PhD specialist", "a specialist would not have predicted it"],
  [5, "Professional", "research mathematicians in the field take note"],
  [6, "Sub-Fields Medal", "a landmark result for a whole field"],
  [7, "Fields Medal", "a famous problem; all of mathematics notices"],
];
const XL_OLD = [
  [0, "Same result known", "a published source already has it"],
  [1, "Beaten", "a newer outside result is stronger"],
  [2, "Close relative known", "standard method, or a known special case"],
  [3, "Partial search", "nothing close found; search incomplete"],
  [4, "Full search", "literature + Nov 2026 preprints: nothing close"],
  ["ns", "Not searched", "no prior-art search yet"],
];
const PL_OLD = [[1, "Computed or observed"], [2, "Proved on paper"], [3, "AI-refereed"], [4, "Lean-checked"]];
// Published scales (board/METRICS.md, user's names, 9 Dec 2026). Internal grades above are mapped onto them at the end.
const XL = [
  [0, "Same theorem known", "a published source already has it"],
  [1, "Close prior work", "a known result is stronger or nearly the same"],
  [2, "Related work", "standard method, or a known special case"],
  [3, "Nothing found", "searched; nothing close"],
  ["ns", "Not searched", "no prior-art search yet"],
];
const PL = [[1, "Idea"], [2, "Conjecture"], [3, "Numerical evidence"], [4, "Proved on paper (AI-refereed)"], [5, "Lean, single kernel"], [6, "Lean, multi-kernel"]];

// Rule for Y from the audited absolute scales (FINDINGS.md: S = log odds against, I = log audience).
function yRule(s, i) {
  if (s >= 3 || i >= 4) return [7, "S" + s + " I" + i + ": shock across mathematics or a famous problem"];
  if (s >= 2) return [6, "S" + s + " I" + i + ": a field was surprised"];
  if (i >= 2) return [5, "S" + s + " I" + i + ": about a hundred mathematicians should care"];
  if (s === 1 && i === 1) return [4, "S1 I1: a specialist would not have predicted it"];
  if (s + i === 1) return [3, "S" + s + " I" + i + ": a note for specialists, expected by them"];
  return [2, "S0 I0: routine, expected by anyone trained in the area"];
}
function isResult(k) {
  if (/audit/.test(k)) return false;
  if (/proved|lean|restatement|negative|numerical/.test(k)) return true;
  return false; // observed-only, opinion, decisions, records
}
function pRule(r) {
  const k = r.kind, st = ST[r.id];
  if (/lean \(the/.test(k)) return [2, "proved; only part is in Lean"];
  if (/\blean\b/.test(k) || (st && /checked in Lean/.test(st.check[0]) && st.check[1])) return [4, "Lean, no sorry, standard axioms"];
  if (st && st.check[1] && /refere/i.test(st.check[0])) return [3, "AI referee, no error"];
  if (/proved/.test(k)) return [2, "proved on paper, no referee"];
  return [1, "computed or observed only"];
}
function xRule(r) {
  if (r.L === 5) return [null, "not ours"];
  if (r.L === 4) return [0, "restates known work"];
  if (r.L === 2) return [1, "beaten by the Nov 2026 preprints"];
  if (r.L === 3) return [2, "routine: standard method"];
  const nov = ST[r.id] ? ST[r.id].novelty[0] : "";
  if (r.L === 1) return ["ns", "not searched: " + nov];
  if (/web|unread|may know/i.test(nov)) return [3, "partial search: " + nov];
  return [4, "searched: " + nov];
}
// Hand grades: the headline rows, read one by one (RESULTS.md, status.json, PREPRINTS-CHECK, F363).
const HAND = {
  F269: [4, 4, "Theorem J: a potential-theory specialist would not have predicted the exact multi-length form, but believes it at once", 4],
  F342: [4, 4, "Theorem J's Lean check (same theorem as F269)", 4],
  F272: [3, 4, "0.3794 is only 2% above shou's 0.3723; after shou a specialist expects such a gain", 3],
  F305: [3, 3, "Theorem K: follows from J in three lines; web search only (zbMATH, MathSciNet not reached)", 2],
  F270: [3, 4, "a direct corollary of Theorem J", 3],
  F282: [3, 3, "short corollary of Renggli 1961; a specialist may know it", 3],
  F334: [3, 4, "Theorem J applied to Delaygue's case of Ruzsa's conjecture; rests on unrefereed J", 3],
  F341: [3, 4, "referee check of the Ruzsa corollary (same result as F334)", 3],
  F245: [3, 3, "two-length bound sharp for the alternating star; about 25 Dubinin pages unread", 1],
  F246: [3, 4, "conditional: would need a multi-length inequality not in the literature", 1],
  F199: [3, 2, "classical branch-point mathematics applied to paradoxes", 2],
  F160: [3, 2, "F363: Restall's 1993 ω-inconsistency mechanism with the stretch moved into the quantifier", 2],
  F159: [3, 2, "F363: a few-line application of the Sine–Soardi fixed-point theorem", 2],
  F150: [3, 2, "a special case is very likely known in social choice", 2],
  F210: [3, 2, "the surrounding dictionary is known; ⇐ directions in Lean", 2],
  F337: [3, 0, "He Qijun's Theorem 1.1 (Nov 2026) checked in Lean: the theorem is his, the machine check is ours", 4],
  F338: [3, 0, "He Qijun's Corollary 4.3 checked in Lean: the theorem is his, the machine check is ours", 4],
  F345: [3, "ns", "reduction of Dubinin's Exercise 4.4(7) to Claim E; Claim E itself unproved", 2],
  F347: [3, "ns", "degeneracy of Claim E at the cross: a technical step", 2],
  F354: [3, "ns", "convexity per harmonic-measure pattern: a technical step", 2],
  F035: [3, "ns", "a close reading of McGee's proof", 2],
  F157: [3, "ns", "ω-models from symmetric nonexpansive Q", 2],
  F261: [3, "ns", "an obstruction (no-go) for dissymmetrization", 2],
  // Board - Grid Add Doubled (9 Dec 2026): the doubled Dimitrov constant (RESULTS.md row 7) had no row of its own; F371 added.
  F371: [4, 0, "doubling Dimitrov's Annals constant would surprise a specialist (Professional if it were first); He + shou (Nov 2026) already have it, so it stays at PhD; an end-to-end Lean proof would be the new part", 3],
};
// Outside reference points ("not ours"), graded the same way; X is the novelty of that work when it appeared.
const ANCH_OLD = [
  ["RH proof (Alpöge–Claude, Lean)", 7, 4, "Nov 2026; Lean, certified by the Lean FRO"],
  ["4D Poincaré disproof (claim)", 7, 4, "Dec 2026; existence part passed an outside Lean build"],
  ["FLT in Lean (AI lab)", 5, 0, "Sep 2026; Wiles's theorem is known, the formalization is the news"],
  ["722-paper release", 5, "ns", "Oct 2026; 3 withdrawn; novelty never assessed"],
  ["easy Erdős by AI", 4, 2, "Tao: “lowest hanging fruit”"],
  ["Abramsky 2015: liar cycles as cohomology", 4, 4, "new when published"],
  ["Lean kernel bug (lean4#14576)", 5, 4, "a soundness bug; news to Lean users"],
  ["Grim 1993: the emphatic liar", 3, 4, "expected by a dynamicist; new to logicians"],
];

const ANCH = ANCH_OLD.map(a => [a[0], a[1], a[2] === 4 ? 3 : a[2], a[3]]);
const out = rows.map(r => {
  const res = isResult(r.kind) || !!HAND[r.id] || r.L <= 2;
  let [y, ywhy] = res ? yRule(r.s, r.i) : [0, "not a result: " + plain(r.kind).split(" ·")[0]];
  let [x, xwhy] = xRule(r);
  let [p, pwhy] = pRule(r);
  let hand = false;
  if (HAND[r.id]) { const h = HAND[r.id]; y = h[0]; x = h[1]; ywhy = h[2]; xwhy = ""; p = h[3]; pwhy = PL.find(q => q[0] === p)[1]; hand = true; }
  if (r.L === 5) { x = null; }
  // map onto the published scales
  if (x === 3 || x === 4) xwhy = (x === 3 ? "nothing found (partial search)" : "nothing found (literature + Nov 2026 preprints)") + (xwhy ? ": " + xwhy.replace(/^(partial search|searched): /, "") : "");
  if (x === 1 && !xwhy) xwhy = "a stronger outside result exists";
  if (x === 4) x = 3;
  const k = r.kind;
  if (p === 4) { p = 5; pwhy = "Lean, no sorry, standard axioms; one kernel (no multi-kernel replay recorded)"; }
  else if (p === 2 || p === 3) { pwhy = (p === 3 ? "proved on paper, AI-refereed" : "proved on paper, no AI referee yet") + (/only part is in Lean/.test(pwhy) ? "; part in Lean" : ""); p = 4; }
  else if (/proved/.test(r.orig ? r.orig.kind : "")) { p = 4; pwhy = "proved on paper by us (before the audit relabelled it)"; }
  else if (/restatement/.test(k)) { p = 4; pwhy = "a known theorem: proved in the cited source"; }
  else if (/conjecture/i.test(k)) { p = 2; pwhy = "a conjecture with numerical support"; }
  else if (!/observed|numerical|negative|external/.test(k)) { p = 1; pwhy = "an idea, decision or opinion"; }
  else { p = 3; pwhy = "computed or observed only"; }
  return { id: r.id, text: plain(r.text), src: plain(r.kind) + " · " + plain(r.src), L: r.L, s: r.s, i: r.i, y, x, p, ywhy, xwhy, pwhy, hand, res };
});
// Board - Grid Proof Axis (9 Dec 2026): proof level read against the files for rows whose Kind says "lean" but are not a Lean proof,
// and for Theorem J's paper row. lean/RUNLOG.md: `lake check --paranoid` never ran (placeholder row), so no multi-kernel row exists.
const PFIX = {
  F076: [2, "Lean statements only (sorry bodies, type-check): nothing proved, so stated, not proved"],
  F220: [3, "a compile record only: exit 0, but axioms were not printed, so not counted as a Lean check"],
  F364: [4, "an AI statement referee read the five frozen Lean statements: AI-refereed, not a Lean proof"],
  F366: [5, "binds He-leg names that are Lean-checked (F337, F338); comparator PASS, one kernel"],
  F214: [5, "the identity is checked in Lean (one kernel); the 10×10 charpoly only by exact computation"],
  F269: [5, "proved on paper (SN-ATTEMPT §3.2); the same theorem is Lean-checked, one kernel (F342, lean/THEOREM-J-LEG.md)"],
};
// Lean in progress: statement frozen in Lean, proof not finished. Marked by a dashed outline; stays in its paper column.
const LIP = { F371: "Lean: statement frozen only, assembly stopped part-way (44 of 76 ported files build; lean/ASSEMBLY.md)" };
for (const o of out) if (LIP[o.id]) { o.lip = true; o.pwhy += " · " + LIP[o.id]; if (o.id === "F371") o.xwhy = "same theorem in the Nov 2026 preprints of He Qijun + shou; ours is a second route (Theorem J reciprocal leg + He)"; }
for (const o of out) if (PFIX[o.id]) { o.p = PFIX[o.id][0]; o.pwhy = PFIX[o.id][1]; o.pfix = true; }
// Outside reference points: [name, surprise, proof level, closeness when it appeared, note]
const ANCHP = [
  ["RH proof (Alpöge–Claude, Lean)", 7, 5, 3, "Nov 2026; Lean, certified by the Lean FRO (kernel count not stated)"],
  ["4D Poincaré disproof (claim)", 7, 5, 3, "Dec 2026; only the existence part passed an outside Lean build"],
  ["FLT in Lean (AI lab)", 5, 5, 0, "Sep 2026; Wiles's theorem is known, the formalization is the news"],
  ["722-paper release", 5, 4, "ns", "Oct 2026; papers, 3 withdrawn; novelty never assessed"],
  ["easy Erdős by AI", 4, 4, 2, "Tao: “lowest hanging fruit”; proofs on paper"],
  ["Abramsky 2015: liar cycles as cohomology", 4, 4, 3, "published paper; new when published"],
  ["Lean kernel bug (lean4#14576)", 5, 3, 3, "a soundness bug shown by a reproducing example; news to Lean users"],
  ["Grim 1993: the emphatic liar", 3, 4, 3, "published paper; expected by a dynamicist, new to logicians"],
];
module.exports = { out, YL, XL, PL, ANCH, ANCHP, HAND, PFIX, LIP };
if (require.main === module) {
  const c = {}; for (const o of out.filter(o => o.L <= 4 && o.y > 0)) { const k = "Y" + o.y + " X" + o.x; c[k] = (c[k] || 0) + 1; }
  console.log(out.length, c);
  for (const o of out.filter(o => o.L <= 1)) console.log(o.id, "Y" + o.y, "X" + o.x, "P" + o.p, o.hand ? "hand" : "RULE");
}
