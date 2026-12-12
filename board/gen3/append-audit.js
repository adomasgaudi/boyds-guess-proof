try { require(require('path').join(__dirname, '../ds/hook.js')); } catch (e) { console.warn('design-system hook not loaded: ' + e.message); } // LiMA + Marks & Channels pass on every .dc.html written (board/DESIGN-SYSTEM-MAP.md)
// One-off (2026-12-08, findings audit): appends "Audit sets Fxxx: kind `…`, S? I?" correction rows to FINDINGS.md
// and appends " → see Fyyy" to each corrected row (the only edit allowed to an old row). Re-running is refused.
const fs = require("fs"), path = require("path");
const FP = path.resolve(__dirname, "../../FINDINGS.md");
let md = fs.readFileSync(FP, "utf8");
if (md.includes("Audit sets F226:")) { console.log("already appended"); process.exit(0); }
const SUP = "restatement (superseded by the Nov 2026 Zenodo preprints of shou and He Qijun)";
const A = [
  ["F226", "external", 0, 1, "it counts lean-eval problems solved by other people, a fact we looked up, not a finding of ours", "explore/TARGETS-2.md §1"],
  ["F227", "external", 1, 2, "as F304 says, it counts other people's accepted Lean proofs; rated as the outside fact itself (rule 6), so it no longer shows among our rows", "explore/TARGETS-2.md §1; F304"],
  ["F229", "external", 0, 0, "it describes the contents of someone else's public Lean proof", "explore/TARGETS-2.md §2"],
  ["F235", "external", 0, 0, "it is a fact about the lean-eval and grh-lean repositories", "explore/WEYL-FEASIBILITY.md §3"],
  ["F238", "external", 0, 0, "it is a fact about lean-eval's rules and other people's entries", "explore/WEYL-FEASIBILITY.md §3"],
  ["F142", "external", 0, 0, "it is a fact about what Mathlib contains, found by a local search", "explore/TARGETS-1.md Top 3 #1"],
  ["F271", SUP, 0, 0, "the all-α hedgehog constant 0.2114 is far below the all-α 0.3466 that He plus shou give (F298, PREPRINTS-CHECK Verdict 2); it is still our own proof, but not new as a constant", "explore/PREPRINTS-CHECK.md Verdict 2"],
  ["F273", SUP, 0, 0, "shou's reciprocal 0.3723 with Smyth already gives log θ₀ = 0.2812 for all α (F291), and He plus shou give 0.3466", "explore/PRIOR-ART-3.md Verdict; explore/PREPRINTS-CHECK.md Verdict 2"],
  ["F285", SUP, 0, 0, "its reciprocal 0.329 is below shou's 0.3723 and our own 0.3794 (F306), and its all-α corollary is superseded as F273 is", "explore/PREPRINTS-CHECK.md Verdict 2; explore/KAPPA-BOUND.md §3"],
  ["F286", SUP, 0, 0, "the all-α 0.1947 is below Theorem J's 0.2114, itself superseded (F271)", "explore/PROVABLE-GAIN.md §4"],
  ["F272", "proved", 0, 1, "the reciprocal bound is still ours and new (PREPRINTS-CHECK Verdict 3; now 0.3794, F306), but it is only about 2% above shou's public 0.3723, so an expert who knows that preprint would not be surprised", "explore/PREPRINTS-CHECK.md Verdict 3; explore/KAPPA-BOUND.md §3"],
  ["F270", "proved", 0, 1, "it is a direct corollary of Theorem J (F269), whose surprise it shares rather than adds to", "explore/SN-ATTEMPT.md §3.3"],
  ["F201", "restatement (Moore–Shannon 1956, von Neumann 1956; cited from memory)", 0, 1, "a restatement is rated S0 (rule 6); the old S1 contradicted its own kind", "explore/MANDELBROT-LIAR.md §4"],
  ["F159", "proved (mod cite) · opinion", 0, 1, "the row itself says Bacon uses a related fixed-point method, F165 closed the O-4 novelty bet negatively, and F222 says the O4 theorems have had no review; nothing supports S1", "math/O4.md §5 Remark 5.2, §8 G-O4.5"],
  ["F184", "restatement (textbook: every unitary on ℂ² has an eigenvector)", 0, 0, "its own kind says textbook", "explore/EXPLORE-1.md §4"],
  ["F212", "proved", 0, 0, "it is our own proof that only uses cited small-measure tables, so it was wrongly styled as an outside fact", "explore/LEHMER-PARADOX.md §2, §3"],
];
const nums = [...md.matchAll(/^\| F(\d{3}) /gm)].map(m => +m[1]);
let next = Math.max(...nums) + 1;
const F = n => "F" + String(n).padStart(3, "0");
const today = "2026-12-08";
const out = [], see = {};
for (const [id, kind, s, i, why, src] of A) {
  const me = F(next++); see[id] = me;
  out.push(`| ${me} | ${today} | Audit sets ${id}: kind \`${kind}\`, S${s} I${i}. Reason: ${why}. | board/FINDINGS-AUDIT.md; ${src} | observed (audit) | – | – | 0 | 0 |`);
}
const sum = F(next++);
out.push(`| ${sum} | ${today} | Audit of every row (board/FINDINGS-AUDIT.md): the rows ${Object.values(see)[0]}–${Object.values(see).slice(-1)[0]} fix six outside facts tagged as ours, mark four all-α Dimitrov rows as superseded by the November 2026 preprints, and lower five ratings; after it, our best rows are F269 (Theorem J) and F160 (sharp Lipschitz threshold), both S1 I1 (W = 2), nothing of ours reaches I2, and the "Where we stand" summary at the top is superseded. F302 contains unescaped pipe characters, so the board generator now reads cells from the right. | board/FINDINGS-AUDIT.md | observed (audit) | – | – | 0 | 0 |`);
// append " → see" to corrected rows (first occurrence of each id)
const lines = md.split("\n");
for (const [id, me] of Object.entries(see)) {
  const k = lines.findIndex(l => l.startsWith("| " + id + " |"));
  if (k < 0) throw new Error("row not found " + id);
  const c = lines[k].replace(/\\\|/g, "\u0001").split("|");
  // Finding cell is c[3] for well-formed rows
  c[3] = c[3].replace(/\s+$/, "") + " → see " + me + " ";
  lines[k] = c.join("|").replace(/\u0001/g, "\\|");
}
md = lines.join("\n").replace(/\n*$/, "\n") + out.join("\n") + "\n";
// note under the old summary (prose, not a row)
md = md.replace(/(\*\*Where we stand \(re-rating of 2026-12-08\)\.\*\*[^\n]*)/, `$1 **Superseded:** see ${sum}.`);
fs.writeFileSync(FP, md);
console.log("appended", out.length, "rows from", Object.values(see)[0], "to", sum);
