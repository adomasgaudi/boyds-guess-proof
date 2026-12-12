const fs=require("fs");let s=fs.readFileSync("grade.js","utf8");
const R=(a,b)=>{if(!s.includes(a))throw new Error("missing "+a);s=s.replace(a,b)};
R('[1, "None (12th grade)"','[1, "12th grade"');R('[4, "PhD",','[4, "PhD specialist",');R('[6, "Sub-Fields",','[6, "Sub-Fields Medal",');R('[7, "Fields",','[7, "Fields Medal",');
R('module.exports = { out, YL, XL, PL, ANCH, HAND };',`// Board - Grid Proof Axis (9 Dec 2026): proof level read against the files for rows whose Kind says "lean" but are not a Lean proof,
// and for Theorem J's paper row. lean/RUNLOG.md: \`lake check --paranoid\` never ran (placeholder row), so no multi-kernel row exists.
const PFIX = {
  F076: [2, "Lean statements only (sorry bodies, type-check): nothing proved, so stated, not proved"],
  F220: [3, "a compile record only: exit 0, but axioms were not printed, so not counted as a Lean check"],
  F364: [4, "an AI statement referee read the five frozen Lean statements: AI-refereed, not a Lean proof"],
  F366: [5, "binds He-leg names that are Lean-checked (F337, F338); comparator PASS, one kernel"],
  F214: [5, "the identity is checked in Lean (one kernel); the 10×10 charpoly only by exact computation"],
  F269: [5, "proved on paper (SN-ATTEMPT §3.2); the same theorem is Lean-checked, one kernel (F342, lean/THEOREM-J-LEG.md)"],
};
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
module.exports = { out, YL, XL, PL, ANCH, ANCHP, HAND, PFIX };`);
fs.writeFileSync("grade.js",s);
