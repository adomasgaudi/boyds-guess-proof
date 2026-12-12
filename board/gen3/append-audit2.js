try { require(require('path').join(__dirname, '../ds/hook.js')); } catch (e) { console.warn('design-system hook not loaded: ' + e.message); } // LiMA + Marks & Channels pass on every .dc.html written (board/DESIGN-SYSTEM-MAP.md)
// One-off (2026-12-08, labels round): two more "Audit sets" rows, plus " → see" on the corrected rows.
const fs = require("fs"), path = require("path");
const FP = path.resolve(__dirname, "../../FINDINGS.md");
let md = fs.readFileSync(FP, "utf8");
if (md.includes("Audit sets F092:")) { console.log("already appended"); process.exit(0); }
const A = [
  ["F092", "proved · restatement (likely: universal-coefficient / Hom duality, as in contextuality cohomology)", 0, 1, "COVER's own verdict calls the covering material elementary and mostly a restatement, says Thm 3.1 is presumably known in the contextuality-cohomology literature, and F098 rates its novelty low", "math/COVER.md verdict, §5; F098"],
  ["F173", "proved · restatement (textbook: the Julia set of z² is the unit circle)", 0, 1, "the Julia set of z² is textbook, and PRIOR-ART-1 Direction 1 calls this remark trivial though apparently unpublished", "explore/PRIOR-ART-1.md Direction 1"],
];
const nums = [...md.matchAll(/^\| F(\d{3}) /gm)].map(m => +m[1]);
let next = Math.max(...nums) + 1;
const F = n => "F" + String(n).padStart(3, "0");
const lines = md.replace(/\n*$/, "").split("\n");
for (const [id, kind, s, i, why, src] of A) {
  const me = F(next++);
  lines.push(`| ${me} | 2026-12-08 | Audit sets ${id}: kind \`${kind}\`, S${s} I${i}. Reason: ${why}. | board/FINDINGS-AUDIT.md; ${src} | observed (audit) | – | – | 0 | 0 |`);
  const k = lines.findIndex(l => l.startsWith("| " + id + " |"));
  // (The first run had this regex mangled by the shell to /\\|/ and garbled rows F092 and F173; they were restored from a backup.)
  const c = lines[k].replace(/\\\|/g, "\u0001").split("|");
  c[3] = c[3].replace(/\s+$/, "") + " → see " + me + " ";
  lines[k] = c.join("|").replace(/\u0001/g, "\\|");
  console.log(id, "→", me);
}
fs.writeFileSync(FP, lines.join("\n") + "\n");
