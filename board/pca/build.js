// Builds project/FindingsPCA.dc.html (and its notes frame) from pca.json.
// node pca.js <live Findings.dc.html> > pca.json && node build.js
const fs = require("fs"), path = require("path");
const o = require("./pca.json");
const OUT = path.join(__dirname, "out"); fs.mkdirSync(OUT, { recursive: true });
const now = new Date(Date.now() + 2 * 3600e3);
const stamp = now.toISOString().slice(11, 16) + " Vilnius time, " + now.getUTCDate() + " Dec";
const MONO = "font-family: 'Geist Mono', ui-monospace, monospace; font-variant-numeric: tabular-nums;";
const pct = x => (100 * x).toFixed(1) + "%";
const j = v => JSON.stringify(v).replace(/'/g, "\\u0027").replace(/<\//g, "<\\/");
const esc = s => String(s).replace(/&/g, "&amp;").replace(/</g, "&lt;").replace(/>/g, "&gt;");

// ---- names ----
const YN = { 0: "Not a result", 1: "12th grade", 2: "Undergraduate", 3: "Graduate", 4: "PhD specialist", 5: "Professional", 6: "Sub-Fields Medal", 7: "Fields Medal" };
const PN = { 1: "Idea", 2: "Conjecture", 3: "Numerical evidence", 4: "Proved on paper", 5: "Lean, single kernel", 6: "Lean, multi-kernel" };
const XN = { "-1": "not ours (not rated)", 0: "Same theorem known", 1: "Close prior work", 2: "Related work", 3: "Nothing found", 5: "Not searched" };
const PC = { 1: "#bfdbfe", 2: "#93c5fd", 3: "#60a5fa", 4: "#2563eb", 5: "#1e3a8a", 6: "#0b0b0c" };
const HEAD = { F269: "Theorem J", F342: "Theorem J in Lean", F306: "0.3794 reciprocal bound", F305: "Theorem K", F270: "Two-length Dubinin", F282: "Convexity of hedgehog capacity", F337: "He's inequality, Lean check", F371: "Doubled constant (F371)", F374: "m(31) = 2^(1/31) (F374)", F378: "Theorem F (F378)" };
// cluster names chosen by reading the members (dominant kind/area checked below)
const CL = [
  { name: "Outside literature and prior art", test: c => c.kind[0][0] === "external" && c.outside > c.n / 2 },
  { name: "Proved: the Dimitrov-constant work", test: c => c.kind[0][0] === "proved" && c.cy > 0 },
  { name: "Numerics, checks and board records", test: c => c.kind[0][0] === "observed" },
  { name: "Opinions, plans and verdicts", test: c => c.kind[0][0] === "opinion" },
  { name: "Dead ends and corrections", test: c => c.kind[0][0] === "negative" },
  { name: "Early liar-logic theorems, mostly known", test: c => c.area[0][0] === "math" && c.cy < 0 },
];
const clName = o.clusters.map(c => { const m = CL.filter(n => n.test(c)); if (m.length !== 1) throw new Error("cluster " + c.k + " matches " + m.length + " names"); return m[0].name; });
if (new Set(clName).size !== CL.length) throw new Error("cluster names not one-to-one");

// ---- geometry ----
const FH = 1180; // frame height (content measured up to 1116 px + 32 px padding at 1200 wide in the local preview, longest finding open)
const W = 760, H = 700, PADL = 8, PADB = 8;
const xs = o.rows.map(r => r.pc1), ys = o.rows.map(r => r.pc2);
const LABW = 236; // right strip for headline labels, in px
const X0 = Math.min(...xs) - 0.2, X1 = Math.max(...xs) + 0.2 + LABW / (W - LABW) * (Math.max(...xs) - Math.min(...xs) + 0.4);
const Y0 = Math.min(...ys) - 0.2, Y1 = Math.max(...ys) + 0.35;
const sx = x => PADL + (x - X0) / (X1 - X0) * (W - 2 * PADL), sy = y => H - PADB - (y - Y0) / (Y1 - Y0) * (H - 2 * PADB);

// group: 0 result of ours, 1 record/opinion of ours (not a result), 2 outside fact, 3 outside example
const grp = r => r.example ? 3 : r.outside ? 2 : r.y > 0 ? 0 : 1;
const counts = [0, 1, 2, 3].map(g => o.rows.filter(r => grp(r) === g).length);
const D = o.rows.map(r => [r.id, r.text.length > 320 ? r.text.slice(0, 317) + "…" : r.text, r.y, r.p, r.x, r.src.length > 140 ? r.src.slice(0, 137) + "…" : r.src,
  +sx(r.pc1).toFixed(1), +sy(r.pc2).toFixed(1), grp(r), r.cl, HEAD[r.id] || "", r.kind, +r.pc1.toFixed(2), +r.pc2.toFixed(2)]);
for (const id in HEAD) if (!o.rows.find(r => r.id === id)) throw new Error("missing headline " + id);

// headline labels: right strip, ordered by point height, leader lines
const hl = o.rows.filter(r => HEAD[r.id]).sort((a, b) => b.pc2 - a.pc2);
const LX = W - LABW + 22, LY0 = 20, LDY = 30;
const hlab = hl.map((r, i) => ({ id: r.id, name: HEAD[r.id], px: sx(r.pc1), py: sy(r.pc2), lx: LX, ly: LY0 + i * LDY }));
const leaders = hlab.map(h => `<line x1="${h.px.toFixed(1)}" y1="${h.py.toFixed(1)}" x2="${(h.lx - 4).toFixed(1)}" y2="${(h.ly + 8).toFixed(1)}" stroke="#4b4b4f" stroke-width="1"/>`).join("");
const hlHtml = hlab.map(h => `<div style="position: absolute; left: ${h.lx.toFixed(1)}px; top: ${h.ly.toFixed(1)}px; font-size: 12px; line-height: 16px; font-weight: 600; color: #0b0b0c; white-space: nowrap; background: #ffffff; padding: 0 3px; pointer-events: none">${esc(h.name)} <span style="${MONO} font-weight: 400; color: #4b4b4f">${h.id}</span></div>`).join("\n");

// grid lines at integer scores, zero lines darker
const gl = [];
for (let x = Math.ceil(X0); x <= Math.floor(Math.max(...xs)) + 0.5; x++) gl.push(`<line x1="${sx(x).toFixed(1)}" x2="${sx(x).toFixed(1)}" y1="0" y2="${H}" stroke="${x === 0 ? "#cfcfd3" : "#f0f0f2"}" stroke-width="1"/>`);
for (let y = Math.ceil(Y0); y <= Math.floor(Y1); y++) gl.push(`<line x1="0" x2="${W}" y1="${sy(y).toFixed(1)}" y2="${sy(y).toFixed(1)}" stroke="${y === 0 ? "#cfcfd3" : "#f0f0f2"}" stroke-width="1"/>`);

// cluster names at centres (nudged where they would cover the headline strip)
const boxes = hlab.map(h => [h.lx - 6, h.ly - 4, W, h.ly + 20]);
const CLW = 160, CLH = 34;
const hit = (a, b) => a[0] < b[2] && b[0] < a[2] && a[1] < b[3] && b[1] < a[3];
const clPos = o.clusters.slice().sort((a, b) => b.n - a.n).map(c => {
  const x0 = sx(c.cx), y0 = sy(c.cy);
  const cand = [[0, 0], [0, -40], [0, 40], [-90, 0], [90, 0], [-90, -40], [90, -40], [-90, 40], [90, 40], [0, -80], [0, 80], [-150, 0], [150, 0]];
  for (const [dx, dy] of cand) { const b = [x0 + dx - CLW / 2, y0 + dy - CLH / 2, x0 + dx + CLW / 2, y0 + dy + CLH / 2];
    if (b[0] < 2 || b[2] > W - 2 || b[1] < 2 || b[3] > H - 2) continue;
    if (boxes.some(o => hit(o, b))) continue; boxes.push(b); return { k: c.k, x: x0 + dx, y: y0 + dy }; }
  throw new Error("no room for cluster label " + c.k); });
const clHtml = o.clusters.map(c => {
  const q = clPos.find(p => p.k === c.k); let cx = q.x, cy = q.y;
  return `<div style="position: absolute; left: ${(cx - CLW / 2).toFixed(1)}px; top: ${(cy - CLH / 2).toFixed(1)}px; width: ${CLW}px; height: ${CLH}px; display: flex; align-items: center; justify-content: center; text-align: center; font-size: 12px; line-height: 15px; font-weight: 600; color: #4b4b4f; text-shadow: 0 0 3px #ffffff, 0 0 3px #ffffff, 0 0 4px #ffffff, 0 0 6px #ffffff; pointer-events: none; z-index: 2; font-style: italic"><span>${esc(clName[c.k])} <span style="${MONO} font-weight: 400; font-style: normal">${c.n}</span></span></div>`;
}).join("\n");

// axis captions from loadings
const L1 = o.loadings[0], L2 = o.loadings[1];
const AX = {
  right: "more formal and more surprising →", rightSub: "proved, Lean-checked, higher surprise",
  left: "← looser", leftSub: "opinions, records, outside facts",
  up: "↑ later: our Dimitrov-constant work", down: "↓ earlier: liar logic and the literature",
};

// loadings bars
const bars = (L, k) => {
  const top = L.slice(0, 8);
  return `<div style="display: flex; flex-direction: column; gap: 4px">
<div style="display: flex; justify-content: space-between; align-items: baseline"><span style="font-size: 12px; font-weight: 600; letter-spacing: 0.06em; color: #4b4b4f">PC${k + 1} · ${pct(o.share[k])} OF THE VARIATION</span><span style="font-size: 11px; color: #8a8a90">correlation with the axis</span></div>
${top.map(l => { const w = Math.abs(l.r) * 50; const pos = l.r >= 0;
  return `<div style="display: grid; grid-template-columns: 168px 1fr 40px; column-gap: 8px; align-items: center; font-size: 12px; line-height: 16px"><span style="color: #0b0b0c; white-space: nowrap; overflow: hidden; text-overflow: ellipsis" title="${esc(l.name)}">${esc(l.name.replace(/^text (\d): /, "words: "))}</span><span style="position: relative; display: block; height: 10px; background: #f6f6f7"><span style="position: absolute; left: 50%; top: -2px; bottom: -2px; width: 1px; background: #8a8a90"></span><span style="position: absolute; top: 1px; bottom: 1px; ${pos ? "left: 50%" : "right: 50%"}; width: ${w.toFixed(1)}%; background: ${pos ? "#1e3a8a" : "#c2410c"}; border-radius: ${pos ? "0 2px 2px 0" : "2px 0 0 2px"}"></span></span><span style="${MONO} text-align: right; color: #4b4b4f">${(l.r >= 0 ? "+" : "−") + Math.abs(l.r).toFixed(2)}</span></div>`; }).join("\n")}
</div>`;
};

const sw = (st) => `<span style="display: inline-block; width: 10px; height: 10px; box-sizing: border-box; flex: none; ${st}"></span>`;
const legendProof = [1, 2, 3, 4, 5].map(p => `<span style="display: inline-flex; align-items: center; gap: 5px">${sw("border-radius: 50%; background: " + PC[p] + "; border: 1px solid #1e3a8a")}${PN[p]} <span style="${MONO} color: #8a8a90">${o.rows.filter(r => r.p === p && !r.outside && r.y > 0).length}</span></span>`).join("") +
  `<span style="display: inline-flex; align-items: center; gap: 5px; color: #8a8a90">Lean, multi-kernel: none</span>`;

const html = `<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<title>Findings PCA map</title>
<script src="./support.js"></script>
</head>
<body>
<x-dc>
<!--ds:lima-mc-1--><helmet>
<link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Geist:wght@400;500;600;700&amp;family=Geist+Mono:wght@400;500;600&amp;display=swap">
<style>
body{margin:0}
.pm-btn{font:inherit;cursor:pointer;user-select:none}
.pm-btn:focus-visible{outline:2px solid #0b0b0c;outline-offset:2px}
.pm-pt{transition: transform .12s}
</style>
</helmet>
<div style="width: 100%; height: ${FH}px; box-sizing: border-box; padding: 32px 40px; background: #ffffff; font-family: Geist, 'Helvetica Neue', system-ui, sans-serif; color: #0b0b0c; display: flex; flex-direction: column; gap: 16px; overflow: hidden">
<!--stamp--><div style="font-size: 12px; line-height: 16px; color: #4b4b4f; border-bottom: 1px solid #e6e6e8; padding-bottom: 8px">Updated ${stamp} · every row of the Findings grid (${o.nFindings} rows from <span style="${MONO}">FINDINGS.md</span> + ${o.nExamples} outside examples) · computed by <span style="${MONO}">board/pca/pca.js</span> · <b style="color: #0b0b0c">notes ▶</b></div><!--/stamp-->
<div style="display: flex; flex-direction: column; gap: 6px">
<span style="font-size: 12px; line-height: 16px; font-weight: 600; letter-spacing: 0.06em; color: #4b4b4f">FINDINGS PCA MAP · ${o.n} POINTS · ${o.features} FEATURES · TWO PRINCIPAL COMPONENTS</span>
<h1 style="margin: 0; font-size: 22px; line-height: 28px; font-weight: 600">Our headline results sit together in one corner: the most formal, most surprising, and latest findings</h1>
<div style="font-size: 14px; line-height: 20px; color: #4b4b4f"><b style="color: #0b0b0c">Across (PC1) explains ${pct(o.share[0])} of the variation, up (PC2) ${pct(o.share[1])}</b> · together ${pct(o.share[0] + o.share[1])} · with each feature group shuffled independently the best of 20 runs gives ${pct(o.baseline.max[0])} and ${pct(o.baseline.max[1])}, so PC1 is clear structure and PC2 only a little above chance.</div>
</div>
<div style="display: flex; gap: 8px; align-items: center; flex-wrap: wrap">
<span style="font-size: 12px; font-weight: 600; letter-spacing: 0.06em; color: #4b4b4f; margin-right: 4px">SHOW</span>
<span style="font-size: 13px; padding: 5px 12px; border-radius: 2px; border: 2px solid #1e3a8a; background: #1e3a8a; color: #ffffff">Results of ours (${counts[0]})</span>
<sc-for list="{{tg}}" as="t" hint-placeholder-count="2"><div onClick="{{t.flip}}" class="pm-btn" tabindex="0" role="button" aria-pressed="{{t.on}}" style="{{t.style}}">{{t.label}}</div></sc-for>
<span style="font-size: 12px; color: #4b4b4f; margin-left: 8px">{{shown}}</span>
</div>
<div style="display: flex; gap: 24px; align-items: flex-start">
<div style="display: flex; flex-direction: column; gap: 6px; flex: none">
<div style="display: flex; justify-content: space-between; width: ${W}px; font-size: 12px; line-height: 16px; color: #4b4b4f"><span><b style="color: #0b0b0c">${AX.up}</b></span><span style="color: #8a8a90">PC2 up · PC1 across · units: standard deviations</span></div>
<div style="position: relative; width: ${W}px; height: ${H}px; border: 1px solid #e6e6e8; background: #ffffff" onMouseLeave="{{leave}}">
<svg width="${W}" height="${H}" viewBox="0 0 ${W} ${H}" style="position: absolute; left: 0; top: 0; display: block" role="img" aria-label="Scatter of ${o.n} findings on the first two principal components">${gl.join("")}${leaders}</svg>
${clHtml}
<sc-for list="{{pts}}" as="p" hint-placeholder-count="20"><div class="pm-pt" onMouseEnter="{{p.enter}}" onClick="{{p.pick}}" title="{{p.title}}" style="{{p.style}}"></div></sc-for>
${hlHtml}
</div>
<div style="display: flex; justify-content: space-between; width: ${W}px; font-size: 12px; line-height: 16px; color: #4b4b4f"><span><b style="color: #0b0b0c">${AX.left}</b> ${AX.leftSub}</span><span><b style="color: #0b0b0c">${AX.down}</b></span><span>${AX.rightSub} <b style="color: #0b0b0c">${AX.right}</b></span></div>
<div style="display: flex; flex-wrap: wrap; gap: 6px 16px; width: ${W}px; font-size: 12px; line-height: 16px; color: #4b4b4f; align-items: center; padding-top: 4px">
<span style="font-weight: 600; letter-spacing: 0.06em; color: #4b4b4f">COLOUR = PROOF LEVEL</span>${legendProof}
</div>
<div style="display: flex; flex-wrap: wrap; gap: 6px 16px; width: ${W}px; font-size: 12px; line-height: 16px; color: #4b4b4f; align-items: center">
<span style="font-weight: 600; letter-spacing: 0.06em; color: #4b4b4f">SHAPE</span>
<span style="display: inline-flex; align-items: center; gap: 5px">${sw("border-radius: 50%; background: #2563eb; border: 1px solid #1e3a8a")}result of ours</span>
<span style="display: inline-flex; align-items: center; gap: 5px">${sw("border-radius: 50%; background: #ffffff; border: 1.5px solid #2563eb")}record, check or opinion of ours (not a result)</span>
<span style="display: inline-flex; align-items: center; gap: 5px">${sw("transform: rotate(45deg) scale(.85); background: #60a5fa; border: 1.5px dashed #c2410c")}<span style="color: #9a3412; font-style: italic">outside, not ours</span></span>
<span style="display: inline-flex; align-items: center; gap: 5px">${sw("border-radius: 50%; background: #1e3a8a; box-shadow: 0 0 0 2px #ffffff, 0 0 0 3.5px #0b0b0c")}headline result (named on the right)</span>
</div>
</div>
<div style="display: flex; flex-direction: column; gap: 18px; flex: 1; min-width: 0">
<div style="display: flex; flex-direction: column; gap: 6px; min-height: 300px; border: 1px solid #e6e6e8; border-radius: 2px; padding: 12px 14px; background: #fafafa">
<sc-if value="{{noSel}}" hint-placeholder-val="{{ true }}"><div style="display: flex; flex-direction: column; gap: 6px"><span style="font-size: 12px; font-weight: 600; letter-spacing: 0.06em; color: #4b4b4f">FINDING</span><span style="font-size: 14px; line-height: 20px; color: #4b4b4f">Point at a dot to read the finding. Click it to keep it here.</span><span style="font-size: 12px; line-height: 17px; color: #4b4b4f; padding-top: 8px">Groups (k-means on the two axes, named by reading the members): ${o.clusters.map(c => esc(clName[c.k]) + " " + c.n).join(" · ")}.</span></div></sc-if>
<sc-if value="{{hasSel}}" hint-placeholder-val="{{ false }}"><div style="display: flex; flex-direction: column; gap: 6px">
<div style="display: flex; justify-content: space-between; align-items: baseline; gap: 8px"><span style="${MONO} font-size: 15px; font-weight: 600">{{sel.id}}</span><span style="font-size: 11px; color: #8a8a90">{{sel.pin}}</span></div>
<sc-if value="{{sel.isHead}}" hint-placeholder-val="{{ false }}"><span style="font-size: 13px; font-weight: 600; color: #1e3a8a">{{sel.head}}</span></sc-if>
<span style="{{sel.tStyle}}">{{sel.text}}</span>
<div style="display: grid; grid-template-columns: 86px minmax(0, 1fr); gap: 2px 8px; font-size: 12px; line-height: 16px; padding-top: 4px">
<span style="color: #4b4b4f">Surprise</span><span>{{sel.y}}</span>
<span style="color: #4b4b4f">Proof level</span><span>{{sel.p}}</span>
<span style="color: #4b4b4f">Closeness</span><span>{{sel.x}}</span>
<span style="color: #4b4b4f">Whose</span><span>{{sel.who}}</span>
<span style="color: #4b4b4f">Group</span><span>{{sel.cl}}</span>
<span style="color: #4b4b4f">Source</span><span style="${MONO} font-size: 11px; word-break: break-word">{{sel.src}}</span>
<span style="color: #4b4b4f">Position</span><span style="${MONO} font-size: 11px">{{sel.pos}}</span>
</div>
</div></sc-if>
</div>
<div style="display: flex; flex-direction: column; gap: 14px">
<span style="font-size: 12px; font-weight: 600; letter-spacing: 0.06em; color: #4b4b4f">WHAT THE AXES ARE MADE OF · TOP 8 LOADINGS</span>
${bars(L1, 0)}
${bars(L2, 1)}
<span style="font-size: 11px; line-height: 15px; color: #8a8a90">Blue = pulls towards + (right / up), orange = towards −. "words:" rows are directions in the finding text (TF-IDF); "expert review" is in the features but drops out: no finding has one yet.</span>
</div>
</div>
</div>
</div>
</x-dc>
<script type="text/x-dc" data-dc-script data-props='{"$preview":{"width":1200,"height":${FH}}}'>
class Component extends DCLogic {
constructor(props) { super(props); this.state = { rec: false, out: false, hover: -1, pin: -1 };
  this.D = ${j(D)};
  this.YN = ${j(YN)}; this.PN = ${j(PN)}; this.XN = ${j(XN)}; this.PC = ${j(PC)}; this.CL = ${j(clName)};
  this.N = ${j(counts)}; }
renderVals() {
  const st = this.state, D = this.D;
  const vis = (d) => d[8] === 0 || (d[8] === 1 && st.rec) || (d[8] >= 2 && st.out);
  const sel = st.hover >= 0 ? st.hover : st.pin;
  const order = D.map((d, i) => i).filter((i) => vis(D[i])).sort((a, b) => (D[a][10] ? 1 : 0) - (D[b][10] ? 1 : 0) || D[a][3] - D[b][3]);
  const pts = order.map((i) => { const d = D[i], on = i === sel, head = !!d[10];
    const sz = head ? 12 : d[8] === 1 ? 8 : 9;
    const col = this.PC[d[3]];
    let shape;
    if (d[8] >= 2) shape = 'transform: rotate(45deg)' + (on ? ' scale(1.7)' : '') + '; background: ' + col + '; border: 1.5px dashed #c2410c; border-radius: 1px;';
    else if (d[8] === 1) shape = 'border-radius: 50%; background: #ffffff; border: 1.5px solid ' + (d[3] <= 2 ? '#60a5fa' : col) + ';' + (on ? ' transform: scale(1.7);' : '');
    else shape = 'border-radius: 50%; background: ' + col + '; border: 1px solid #1e3a8a;' + (head ? ' box-shadow: 0 0 0 2px #ffffff, 0 0 0 3.5px #0b0b0c;' : '') + (on ? ' transform: scale(1.7);' : '');
    return { enter: () => { if (this.state.hover !== i) this.setState({ hover: i }); }, pick: () => this.setState({ pin: this.state.pin === i ? -1 : i, hover: i }), title: d[0] + (d[10] ? ' · ' + d[10] : '') + ' · ' + this.PN[d[3]],
      style: 'position: absolute; box-sizing: border-box; left: ' + (d[6] - sz / 2).toFixed(1) + 'px; top: ' + (d[7] - sz / 2).toFixed(1) + 'px; width: ' + sz + 'px; height: ' + sz + 'px; cursor: pointer; ' + shape + (on ? ' z-index: 4;' : head ? ' z-index: 3;' : ' z-index: 1;') }; });
  const tg = [['rec', 'Our records, checks and opinions (' + this.N[1] + ')', 'border: 1.5px solid #4b4b4f; background: #ffffff; color: #0b0b0c;', 'border: 1.5px solid #0b0b0c; background: #0b0b0c; color: #ffffff;'],
    ['out', 'Outside facts and examples, not ours (' + (this.N[2] + this.N[3]) + ')', 'border: 1.5px dashed #c2410c; background: #fff7ed; color: #9a3412;', 'border: 1.5px solid #9a3412; background: #9a3412; color: #ffffff;']]
    .map(([k, label, off, on]) => ({ label: (st[k] ? '● ' : '○ ') + label, on: st[k] ? 'true' : 'false', flip: () => this.setState({ [k]: !this.state[k] }), style: 'font-size: 13px; padding: 5px 12px; border-radius: 2px; ' + (st[k] ? on : off) }));
  let s = null;
  if (sel >= 0) { const d = D[sel];
    s = { id: d[0], head: d[10], isHead: !!d[10], text: d[1], y: this.YN[d[2]], p: this.PN[d[3]], x: this.XN[d[4]],
      who: d[8] === 3 ? 'outside example, not ours (shown in the grid for scale)' : d[8] === 2 ? 'outside fact, not ours' : d[8] === 1 ? 'ours: a record, check or opinion (not a result)' : 'ours: a result',
      cl: this.CL[d[9]], src: d[5], pos: 'PC1 ' + (d[12] >= 0 ? '+' : '−') + Math.abs(d[12]).toFixed(2) + '  PC2 ' + (d[13] >= 0 ? '+' : '−') + Math.abs(d[13]).toFixed(2) + '  · kind: ' + d[11],
      pin: st.pin === sel ? 'kept · click again to let go' : 'click to keep',
      tStyle: 'font-size: 14px; line-height: 20px; ' + (d[8] >= 2 ? 'font-style: italic; color: #7c2d12;' : 'color: #0b0b0c;') }; }
  return { pts, tg, shown: pts.length + ' of ' + D.length + ' dots shown', leave: () => this.setState({ hover: -1 }), sel: s || {}, hasSel: !!s, noSel: !s };
}
}
</script>
</body>
</html>
`;
fs.writeFileSync(path.join(OUT, "FindingsPCA.dc.html"), html);
// ---- notes frame ----
const NH = +(process.env.NH || 1800);
const sec = (t, body) => `<div style="display: flex; flex-direction: column; gap: 8px"><div style="font-size: 11px; line-height: 14px; font-weight: 600; letter-spacing: 0.08em; text-transform: uppercase; font-family: 'Geist Mono', monospace; color: #b5b5ba">${t}</div><div class="n" style="font-size: 13px; line-height: 19px; color: #b5b5ba">${body}</div></div>`;
const gs = k => Object.entries(o.groupShare[k]).sort((a, b) => b[1] - a[1]).slice(0, 4).map(([g, v]) => g + " " + Math.round(v * 100) + "%").join(", ");
const notes = `<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<title>Notes · Findings PCA map</title>
<script src="./support.js"></script>
</head>
<body>
<x-dc>
<helmet>
<link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Geist:wght@400;500;600;700&amp;family=Geist+Mono:wght@400;500;600&amp;display=swap">
<style>
body{margin:0}
.n p{margin:0}
.n a{color:#60a5fa}
.n ul,.n ol{margin:0;padding-left:18px}
.n *{max-width:100%}
/* notes style dark-1 */
.nx, .nx *{scrollbar-color:#3a3a40 #0f0f10}
.nx a{color:#60a5fa}
.nx b, .nx strong{color:#f2f2f2}
.nx code, .nx .mono{color:#f2f2f2}
</style>
</helmet>
<div data-ds="lima-mc-1" data-notes-style="dark-1" class="nx" style="width: 100%; min-height: ${NH}px; box-sizing: border-box; padding: 24px 28px; background: #0f0f10; font-family: Geist, 'Helvetica Neue', system-ui, sans-serif; color: #b5b5ba; display: flex; flex-direction: column; gap: 20px; background-image: repeating-linear-gradient(135deg, #3a3a40 0 2px, transparent 2px 9px); background-size: 100% 16px; background-repeat: no-repeat; padding-top: 40px; box-shadow: inset 0 0 0 1px #26262a">
<div style="display: flex; flex-direction: column; gap: 4px; border-bottom: 1px solid #26262a; padding-bottom: 10px">
<div style="font-family: 'Geist Mono', monospace; font-size: 12px; line-height: 16px; font-weight: 500; letter-spacing: 0.08em; text-transform: uppercase; color: #b5b5ba">◀ Notes for the frame on the left</div>
<div style="font-size: 16px; line-height: 22px; font-weight: 600; color: #f2f2f2">RESULTS · Findings PCA map</div>
<div style="font-size: 11px; line-height: 15px; color: #b5b5ba">Built ${stamp}. The user, looking at the Findings grid, asked: "create a pca analysis map of all of these".</div>
</div>
${sec("What it shows", `One dot per row of the Findings grid: the <b>${o.nFindings} rows</b> it reads from <span class="mono">FINDINGS.md</span> plus its <b>${o.nExamples} outside examples</b> (RH in Lean, FLT in Lean, Grim 1993 …), <b>${o.n} in all</b>. Shown by default: the ${counts[0]} results of ours, as in the grid. Two toggles add our ${counts[1]} records, checks and opinions (surprise "Not a result") and the ${counts[2] + counts[3]} outside facts and examples. The map itself is computed once from all ${o.n}; toggles only hide dots.`)}
${sec("Features (" + o.features + " columns, 8 groups)", `<ul><li><b>surprise</b>: METRICS.md level 0 (not a result) … 7 (Fields), as an ordinal number</li><li><b>proof level</b>: 1 Idea … 6 Lean multi-kernel</li><li><b>closeness</b>: 0 same theorem known … 3 nothing found; "not searched" and "not ours" get the mean of ours plus a not-searched flag</li><li><b>expert review</b>: none for any row, so this column drops out</li><li><b>ours vs outside</b>: 1 for outside facts and examples</li><li><b>area</b>: top folder of the source (explore, math, review, board, lean, lit, paper, other, outside)</li><li><b>kind</b>: FINDINGS.md kind column (proved, observed, external, negative, opinion, lean, restatement)</li><li><b>order found</b>: the finding number stands in for the date, which has only two values (8 and 9 Dec)</li><li><b>text</b>: TF-IDF of the finding text (${o.vocab} words in 3+ rows and at most half of them, sublinear counts, rows scaled to length 1), reduced to 8 latent dimensions by SVD, so findings on similar topics sit near each other</li></ul>`)}
${sec("Method", `Every column standardised (mean 0, sd 1); then each group scaled so it carries the same total variance, so nine area columns or eight text dimensions do not outweigh one ordinal scale. PCA by Jacobi eigen-decomposition of the covariance matrix. Signs fixed so right = higher proof level, up = higher surprise loading. Script: <span class="mono">board/pca/pca.js</span> → <span class="mono">pca.json</span>; frame: <span class="mono">board/pca/build.js</span>.`)}
${sec("How much it explains", `<b>PC1 ${pct(o.share[0])}</b>, <b>PC2 ${pct(o.share[1])}</b>, together ${pct(o.share[0] + o.share[1])}; then PC3 ${pct(o.share[2])}, PC4 ${pct(o.share[3])}. Baseline: each group's columns shuffled across rows independently, 20 times: PC1 mean ${pct(o.baseline.mean[0])} (best ${pct(o.baseline.max[0])}), PC2 mean ${pct(o.baseline.mean[1])} (best ${pct(o.baseline.max[1])}). So PC1 is real structure; PC2 is only a little above chance and should be read loosely.<br><br>What each axis is made of (share of its weight by group): PC1 ${gs(0)}; PC2 ${gs(1)}.`)}
${sec("Axis names", `<b>Across</b>: proof level (r = ${o.loadings[0].find(l => l.name === "proof level").r.toFixed(2)}) and surprise (r = ${o.loadings[0].find(l => l.name === "surprise level").r.toFixed(2)}) go together, against opinions and observations: "looser ↔ more formal and more surprising". <b>Up</b>: finding number (r = ${o.loadings[1].find(l => l.name.startsWith("order")).r.toFixed(2)}) against outside/external/literature rows and liar-logic wording: "earlier, liar logic and the literature ↔ later, our Dimitrov-constant work".`)}
${sec("Groups", `k-means with 6 groups on the two axes (30 restarts), named by reading the members and checked by their most common kind or area: ${o.clusters.map(c => "<b>" + esc(clName[c.k]) + "</b> " + c.n + " (" + c.kind.slice(0, 2).map(k => k[0] + " " + k[1]).join(", ") + ")").join("; ")}.`)}
${sec("Headline results", `Marked with a black ring and named in the right strip: ${Object.entries(HEAD).map(([id, n]) => esc(n) + " " + id).join(", ")}. ${hl.filter(r => clName[r.cl] === "Proved: the Dimitrov-constant work").length} of ${hl.length} land in the group "Proved: the Dimitrov-constant work".`)}
${sec("Caveats", `<ul><li>The grades (surprise, proof level, closeness) are the board's own, made by AI agents; no expert has reviewed any row.</li><li>Two axes keep ${pct(o.share[0] + o.share[1])} of the variation: dots that look close can differ on what the map drops.</li><li>Weights per group are a choice; equal column weights would let area, kind and text dominate.</li></ul>`)}
</div>
</x-dc>
<script type="text/x-dc" data-dc-script data-props='{"$preview":{"width":440,"height":${NH}}}'>
class Component extends DCLogic {
renderVals() { return {}; }
}
</script>
</body>
</html>
`;
fs.writeFileSync(path.join(OUT, "FindingsPCA-notes.dc.html"), notes);
console.log("wrote FindingsPCA.dc.html", html.length, "bytes; X", X0, X1, "Y", Y0, Y1, "clusters", clName.join(" | "));
