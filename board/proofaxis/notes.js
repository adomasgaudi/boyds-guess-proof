// Rewrites the explorer parts of Findings-notes.dc.html for the remade surprise grid.
// node notes.js <live notes> <out file>
const fs = require("fs");
const { out, YL, XL, PL, ANCH } = require("./grade.js");
const [, , IN, OUT] = process.argv;
let h = fs.readFileSync(IN, "utf8");
const nowAt = new Date(Date.now() + 2 * 3600e3).toISOString().slice(11, 16);
const P = 'class="n" style="font-size: 13px; line-height: 19px; color: #b5b5ba"';
const block = (title, inner) => `<div style="font-size: 11px; line-height: 14px; font-weight: 600; letter-spacing: 0.08em; text-transform: uppercase; font-family: 'Geist Mono', monospace; color: #b5b5ba">${title}</div>\n${inner}`;
const hand = out.filter(o => o.hand).length;

// rank correlation between machine checking and closeness, over results of ours with a search
function spear(a, c) { const rk = v => { const s = v.map((x, i) => [x, i]).sort((p, q) => p[0] - q[0]); const R = []; let i = 0; while (i < s.length) { let j = i; while (j + 1 < s.length && s[j + 1][0] === s[i][0]) j++; for (let k = i; k <= j; k++) R[s[k][1]] = (i + j) / 2; i = j + 1; } return R; }; const A = rk(a), B = rk(c), m = x => x.reduce((p, q) => p + q, 0) / x.length, ma = m(A), mb = m(B); let t = 0, da = 0, db = 0; for (let i = 0; i < A.length; i++) { t += (A[i] - ma) * (B[i] - mb); da += (A[i] - ma) ** 2; db += (B[i] - mb) ** 2; } return t / Math.sqrt(da * db); }
const RS = out.filter(o => o.L <= 4 && o.y > 0 && o.x !== "ns");
const rho = spear(RS.map(o => o.p), RS.map(o => o.x)).toFixed(2);
const { ANCHP, PFIX } = require("./grade.js");
const ours = out.filter(o => o.L <= 4 && o.y > 0);
const xk = x => x === "ns" ? 5 : x;
const PN = { 1: "Idea", 2: "Conjecture", 3: "Numerical evidence", 4: "Proved on paper (AI-refereed)", 5: "Lean, single kernel", 6: "Lean, multi-kernel" };
const XN = { 0: "Same theorem known", 1: "Close prior work", 2: "Related work", 3: "Nothing found", 5: "Not searched" };
const pc = p => ours.filter(o => o.p === p).length;
const read = block("How to read it", `<div ${P}><b>Across: proof level, and nothing else.</b> The user asked: "x axis should be the proof level not 5 different aspects". So the columns are one ordered scale, how far the checking got: ${[1,2,3,4,5,6].map(p => `<b>${PN[p]}</b> (${pc(p)})`).join(" → ")}. The <i>Proved on paper</i> column holds proofs that had an AI referee and proofs that did not; each row says which. Every Lean check of ours is <b>single kernel</b>: <span class="mono">lake check --paranoid</span> (multi-kernel replay) has never run (lean/RUNLOG.md, lean/HE-LEG.md), so the last column is empty.</div>
<div ${P}><b>Up: surprise</b>, the level of mathematician it would surprise. ${YL.slice(1).map(y => `<b>${y[1]}</b>: ${y[2]}`).join(" · ")}. A bottom row, <i>Not a result</i>, holds records, checks, decisions and opinions; it shows only under "Everything".</div>
<div ${P}><b>Fill: closeness of known work</b> (it used to be the columns). Darker blue = further from anything known: ${[0,1,2,3].map(x => `<b>${XN[x]}</b> (${ours.filter(o => xk(o.x) === x).length})`).join(" → ")}; <b>Not searched</b> (${ours.filter(o => xk(o.x) === 5).length}) is striped, meaning no evidence either way. The <i>Closeness</i> buttons filter the grid and the list to one kind. Search depth (partial or full, incl. the Nov 2026 preprints) and "beaten by newer work" are written in each row.</div>
<div ${P}><b>Other marks.</b> Black ring = new discovery of ours. <b>Expert review</b> is a separate dimension, not a column: a green outer ring will mark a finding once a specialist has checked the maths and that the Lean statement says what we claim. In the user's words, it needs "a more substantial expert to evaluate not only the math but the lean code". None has it yet (0 of ${ours.length}).</div>
<div ${P}><b>Dashed outline = Lean in progress</b>: the statement is frozen in Lean but the proof is not finished, so the mark stays in its paper column. One row has it: the doubled Dimitrov constant (F371).</div>
<div ${P}><b>Why the doubled Dimitrov constant was missing:</b> it had no row of its own in <span class="mono">FINDINGS.md</span> (only the outside preprint row F298 and the "not yet in Lean" row F370, neither a result of ours), so the grid had nothing to place; added as F371 by "Board - Grid Add Doubled" (${nowAt} Vilnius): PhD · Proved on paper (AI-refereed) · Same theorem known (He + shou, Nov 2026).</div>
<div ${P}><b>Outside examples</b> (not ours) are small orange dashed circles placed by their own proof level, hidden until you press "Show outside examples on the grid". They are never counted as ours.</div>
<div ${P}><b>Drift.</b> Projects move from loose ideas to irrefutable ones, which on this grid means moving right. The strip above the grid lists the real moves recorded in <span class="mono">FINDINGS.md</span>.</div>`);

const src = block("Sources and method", `<div ${P}>Grid placed ${nowAt} Vilnius, 9 Dec, by <span class="mono">board/proofaxis/build.js</span> from <span class="mono">FINDINGS.md</span> (${out.length} rows, correction rows applied as in <span class="mono">board/gen3/single.js</span>). Proof level by rule from each row's Kind and <span class="mono">board/gen3/status.json</span> (Lean = no sorry and standard axioms; AI referee = a referee run with no error); ${hand} headline rows by hand from <span class="mono">RESULTS.md</span>; ${Object.keys(PFIX).length} rows corrected against <span class="mono">lean/*</span> (${Object.keys(PFIX).join(", ")}: statements-only, compile-only or referee rows are not Lean checks). Surprise and closeness as before (<span class="mono">board/proofaxis/grade.js</span>, from the remade grid). Names and encoding: <span class="mono">board/METRICS.md</span>. Every row's placement and reason: <span class="mono">board/GRID-PROOF-AXIS-CHECK.md</span>.</div>`);

const links = `<div ${P}><span style="font-size: 12px; line-height: 16px; font-weight: 600; letter-spacing: 0.06em; color: #fb923c">NOT OURS · OUTSIDE EXAMPLES ON THE SAME AXES, FOR COMPARISON</span></div>
${ANCHP.map(a => `<div ${P}><div style="display: grid; grid-template-columns: 120px minmax(0, 1fr); column-gap: 8px; align-items: baseline"><span style="font-size: 12px; font-weight: 600; color: #fb923c">${YL.find(y => y[0] === a[1])[1]}</span><span style="font-size: 13px; line-height: 18px">${a[0]} <span style="color: #b5b5ba">· ${PN[a[2]]} · ${XN[xk(a[3])]} · ${a[4]}</span></span></div></div>`).join("\n")}`;

// Replace the three sections by their headings.
function swap(title, html) {
  const re = new RegExp(`<div style="font-size: 11px[^>]*>${title}</div>[\\s\\S]*?(?=\\n</div>\\n)`);
  if (!re.test(h)) throw new Error("section not found: " + title);
  h = h.replace(re, html);
}
swap("How to read it", read);
swap("Sources and method", src);
const li = Math.max(h.indexOf("NOT OURS · OUTSIDE NEWS ON THE SAME"), h.indexOf("NOT OURS · OUTSIDE EXAMPLES ON THE SAME"));
if (li < 0) throw new Error("links block not found");
const start = h.lastIndexOf("<div class=\"n\"", li);
const end = h.indexOf("\n</div>\n", li);
h = h.slice(0, start) + links + h.slice(end);
h = h.replace(/The findings list underneath is the 8 Dec log[^<]*\./, `Underneath, the surprise × novelty-evidence grid grades all ${out.length} findings again (${nowAt} Vilnius, 9 Dec).`);
h = h.replace(/(grades all \d+ findings again \([^)]*\)\.)<\/div><\/div>/, "$1</div>"); // remove a stray </div> left in the live notes
fs.writeFileSync(OUT, h);
console.log("wrote", OUT, h.length);
// Board - Grid Proof Axis: the one-line pointer in "What it says"
{ let g = fs.readFileSync(OUT, "utf8");
  g = g.replace(/Underneath, the surprise × [a-z -]+ grid grades all (\d+) findings again \([^)]*\)\./, `Underneath, the surprise × proof-level grid places all $1 findings (${nowAt} Vilnius, 9 Dec); closeness of known work is the marks' fill.`);
  fs.writeFileSync(OUT, g); }
