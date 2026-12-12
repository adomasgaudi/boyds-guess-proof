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
const read = block("How to read it", `<div ${P}><b>Why the old grid said "restatement".</b> Its bottom row was labelled <i>expected, textbook, restatement</i>. Almost everything of ours sat there: 218 routine rows, 47 restatements, and also the new results, which are new but would not have surprised an expert (S0). So new work looked like restatement. Now the questions are separate: <b>up</b> = how surprising, <b>across</b> = how close known work is, <b>fill</b> = how far the machine checking got.</div>
<div ${P}><b>Up: surprise</b>, the level of mathematician it would surprise. ${YL.slice(1).map(y => `<b>${y[1]}</b>: ${y[2]}`).join(" · ")}. A bottom row, <i>Not a result</i>, holds records, checks, decisions and opinions; it shows only under "Everything". None of ours is above PhD; only Theorem J and its Lean check reach PhD.</div>
<div ${P}><b>Across: closeness of known work</b>, from our searches. ${XL.filter(x => x[0] !== "ns").map(x => `<b>${x[1]}</b> (${x[2]})`).join(" → ")}. <b>Not searched</b> sits apart, hatched: no evidence either way. Being ours or not ours is a separate marking (orange dashed = not ours).</div>
<div ${P}><b>Fill: machine checking.</b> ${PL.map(p => `<b>${p[1]}</b>`).join(" → ")}: dotted, dashed and solid outlines, then pale, mid and dark blue. Every Lean check of ours is <b>single kernel</b>: no multi-kernel replay (<span class="mono">lake check --paranoid</span>) is recorded for Theorem J or the He leg. A black ring marks a new discovery of ours.</div>
<div ${P}><b>Expert review is a separate dimension, not the top of the ladder.</b> In the user's words, it needs "a more substantial expert to evaluate not only the math but the lean code". So it means a specialist checks the maths and that the Lean statement says what we claim. None yet for anything here.</div>
<div ${P}><b>Do the two new axes say the same thing?</b> Only weakly. Over our ${RS.length} results with a prior-art search, the rank correlation between machine checking and closeness of known work is ρ = ${rho}. So they carry mostly different information. The slight negative sign comes from restatements: they sit at <i>Same theorem known</i> and count as proved in their source, while many routine rows of ours are only numerical.</div>
<div ${P}><b>Drift.</b> Projects move from loose ideas to irrefutable ones. The strip above the grid lists the real moves recorded in <span class="mono">FINDINGS.md</span> (paper → Lean, preprint → our Lean check, nothing found → beaten). Drawing them as arrows in the grid was not readable: most moves stay inside one cell and change only the fill.</div>`);

const src = block("Sources and method", `<div ${P}>Built ${nowAt} Vilnius, 9 Dec, by <span class="mono">board/surprise/build.js</span> from <span class="mono">FINDINGS.md</span> (${out.length} rows, correction rows applied as in <span class="mono">board/gen3/single.js</span>). ${hand} headline rows were graded by hand from <span class="mono">RESULTS.md</span>, <span class="mono">board/gen3/status.json</span>, <span class="mono">explore/PREPRINTS-CHECK.md</span> and F363 (<span class="mono">board/surprise/grade.js</span>, table HAND). Every other row is graded by rule from its audited S and I: S0 I0 → Undergraduate; S0 I1 or S1 I0 → Graduate; S1 I1 → PhD; I2 → Professional; S2 → Sub-Fields; S3 or I4+ → Fields. Closeness by rule from the audit labels: restatement → Same theorem known; superseded → Close prior work; routine → Related work; new → Nothing found (search depth in each row); novelty unchecked → Not searched. Machine checking from each row's Kind and status.json. Names and encoding: <span class="mono">board/METRICS.md</span>. Check table: <span class="mono">board/SURPRISE-GRID-CHECK.md</span>.</div>`);

const links = `<div ${P}><span style="font-size: 12px; line-height: 16px; font-weight: 600; letter-spacing: 0.06em; color: #fb923c">NOT OURS · OUTSIDE NEWS ON THE SAME AXES, FOR COMPARISON</span></div>
${ANCH.map(a => `<div ${P}><div style="display: grid; grid-template-columns: 120px minmax(0, 1fr); column-gap: 8px; align-items: baseline"><span style="font-size: 12px; font-weight: 600; color: #fb923c">${YL.find(y => y[0] === a[1])[1]}</span><span style="font-size: 13px; line-height: 18px">${a[0]} <span style="color: #b5b5ba">· ${XL.find(x => x[0] === a[2])[1]} · ${a[3]}</span></span></div></div>`).join("\n")}`;

// Replace the three sections by their headings.
function swap(title, html) {
  const re = new RegExp(`<div style="font-size: 11px[^>]*>${title}</div>[\\s\\S]*?(?=\\n</div>\\n)`);
  if (!re.test(h)) throw new Error("section not found: " + title);
  h = h.replace(re, html);
}
swap("How to read it", read);
swap("Sources and method", src);
const li = h.indexOf("NOT OURS · OUTSIDE NEWS ON THE SAME SCALE");
if (li < 0) throw new Error("links block not found");
const start = h.lastIndexOf("<div class=\"n\"", li);
const end = h.indexOf("\n</div>\n", li);
h = h.slice(0, start) + links + h.slice(end);
h = h.replace(/The findings list underneath is the 8 Dec log[^<]*\./, `Underneath, the surprise × novelty-evidence grid grades all ${out.length} findings again (${nowAt} Vilnius, 9 Dec).`);
h = h.replace(/(grades all \d+ findings again \([^)]*\)\.)<\/div><\/div>/, "$1</div>"); // remove a stray </div> left in the live notes
fs.writeFileSync(OUT, h);
console.log("wrote", OUT, h.length);
