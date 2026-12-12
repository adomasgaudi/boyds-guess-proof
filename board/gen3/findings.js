try { require(require('path').join(__dirname, '../ds/hook.js')); } catch (e) { console.warn('design-system hook not loaded: ' + e.message); } // LiMA + Marks & Channels pass on every .dc.html written (board/DESIGN-SYSTEM-MAP.md)
// Findings frame generator (board/gen3). Owner: the Findings-frame session, 2026-12-08.
// node findings.js measure  -> writes out/measure.html (open in a browser, run measure(), save heights.json)
// node findings.js build    -> writes out/Findings.dc.html, out/Findings-part2.dc.html, ... using heights.json
// Part heights (frame h) come from PART_H below; they must equal the canvas.json boards h
// (owned by the layout session). If the rows no longer fit, the build adds a part and prints what to ask for.
const fs = require("fs");
const path = require("path");
const ROOT = path.resolve(__dirname, "../..");
const OUT = path.join(__dirname, "out");
fs.mkdirSync(OUT, { recursive: true });
const FP = path.join(ROOT, "FINDINGS.md");
let PART_H = [6524, 4808, 5376]; // fallback: canvas frame heights read 2026-12-08 18:30 Vilnius
if (process.argv[3] && process.argv[2] !== "single") { const B = JSON.parse(fs.readFileSync(process.argv[3], 'utf8')).boards; const hs = []; for (let k = 0; ; k++) { const b = B[k === 0 ? 'Findings.dc.html' : 'Findings-part' + (k + 1) + '.dc.html']; if (!b) break; hs.push(b.h); } if (hs.length) PART_H = hs; console.log('frame heights from canvas.json:', PART_H.join(', ')); }
const NEW_PART_H = 7600;            // height to request for any extra part
const W = 1200;

// ---------- parse ----------
const md = fs.readFileSync(FP, "utf8");
const split = l => l.replace(/\\\|/g, "\u0001").split("|").map(s => s.trim().replace(/\u0001/g, "|"));
const hdr = split(md.split("\n").find(l => /^\| # \| Date/.test(l)));
const iS = hdr.lastIndexOf("S"), iI = hdr.lastIndexOf("I"), iK = hdr.indexOf("Kind");
const rows = md.split("\n").filter(l => /^\| F\d{3}/.test(l)).map(l => {
  const c = split(l);
  return { id: c[1], text: c[3], src: c[4], kind: c[iK], s: +c[iS], i: +c[iI], ext: /external/.test(c[iK]) };
}).filter(r => !isNaN(r.s) && !isNaN(r.i));
const mtime = fs.statSync(FP).mtime;
const vil = d => new Date(d.getTime() + 2 * 3600e3).toISOString().slice(11, 16);
const savedAt = vil(mtime), nowAt = vil(new Date());

// Order: most notable first (W desc, then S desc, then I desc), grouped by cell; inside a cell by row number.
const cellKey = r => "S" + r.s + "I" + r.i;
const sorted = rows.slice().sort((a, b) => (b.s + b.i) - (a.s + a.i) || b.s - a.s || b.i - a.i || a.id.localeCompare(b.id));

// ---------- scales and anchors (from FINDINGS.md "Scales"; both coordinates sourced there or in the cited row) ----------
const SROW = [
  [4, "≥ 10,000 : 1", "overturns a near-universal belief"],
  [3, "~1,000 : 1", "shock across mathematics"],
  [2, "~100 : 1", "a field changes plans"],
  [1, "~10 : 1", "“huh, nice”"],
  [0, "under 3 : 1", "expected, textbook, restatement"],
];
const ICOL = [
  [0, "~1", "this project"], [1, "~10", "specialists"], [2, "~100", "solid paper"],
  [3, "~1,000", "top journal"], [4, "~10,000", "famous problem"], [5, "~100,000", "all of maths"],
];
const A = [
  ["Riemann Hypothesis proved in Lean (Alpöge–Claude)", 3, 5, "https://leanprover-community.github.io/blog/posts/riemann-hypothesis/", "Nov 2026, certified by Lean FRO and Mathlib Initiative"],
  ["Smooth 4D Poincaré disproof (claim)", 3, 4, "https://thenextweb.com/news/openai-smooth-4d-poincare-conjecture-disproof", "Dec 2026, existence part passed an outside Lean build"],
  ["Fermat's Last Theorem formalized by an AI lab", 2, 3, "https://xenaproject.wordpress.com/2026/09/04/flt-anthropic-has-beaten-me-to-it/", "Sep 2026, ~13 M lines of Lean"],
  ["OpenAI's 722-manuscript release", 2, 3, "https://retractionwatch.com/2026/10/08/openai-withdraws-preprints-722-manuscripts-unsolved-math-problems/", "Oct 2026, 3 withdrawn, boycott call"],
  ["Easy Erdős problems solved by AI", 1, 2, "https://arxiv.org/abs/2601.07421", "Tao: “lowest hanging fruit”"],
  ["Abramsky et al. 2015: liar cycles as cohomology", 1, 2, "https://arxiv.org/abs/1502.03097", "row F108"],
  ["Lean kernel bug accepting False (lean4#14576)", 1, 2, "https://github.com/leanprover/lean4/issues/14576", "row F128"],
  ["Grim's Emphatic Liar", 0, 1, "https://pgrim.org/articles/self-referenceandchaosinfuzzylogic.pdf", "Grim 1993, row F136"],
];
// Abramsky link: FINDINGS.md cites it by name only (lit/LITMAP.md H1). Check before trusting it.
const LITMAP = fs.readFileSync(path.join(ROOT, "lit/LITMAP.md"), "utf8");
if (!LITMAP.includes("1502.03097")) { A[5][3] = null; }
if (!md.includes("14576")) { A[6][3] = null; }

// ---------- helpers ----------
const esc = s => s.replace(/&/g, "&amp;").replace(/</g, "&lt;").replace(/>/g, "&gt;").replace(/"/g, "&quot;");
const mdText = s => esc(s).replace(/\[([^\]]+)\]\((https?:[^)\s]+)\)/g, '<a href="$2" target="_blank" rel="noopener">$1</a>').replace(/`([^`]+)`/g, "$1").replace(/\*\*([^*]+)\*\*/g, "$1");
const plain = s => s.replace(/\[([^\]]+)\]\((https?:[^)\s]+)\)/g, "$1").replace(/`([^`]+)`/g, "$1").replace(/\*\*([^*]+)\*\*/g, "$1");
const SH = ["#e3eef8", "#a9cde6", "#6aa8d3", "#2f78b5", "#0b4a86"]; // value ramp for S (log steps)
const SZ = [6, 10, 14, 20, 26];
const sqStyle = r => `display: block; width: ${SZ[r.s]}px; height: ${SZ[r.s]}px; background: ${SH[r.s]};` + (r.s === 0 ? " box-shadow: inset 0 0 0 1px #6aa8d3;" : "");
const barStyle = r => `display: block; height: 10px; width: ${r.i === 0 ? 4 : r.i * 10}px; background: ${r.i === 0 ? "#c4c2bb" : "#1b1c20"};`;
const GRID = "display: grid; grid-template-columns: 44px 26px 52px minmax(0, 1fr) 196px; column-gap: 10px; align-items: start; padding: 6px 0; border-bottom: 1px solid #ebe9e3";
const MONO = "font-family: 'IBM Plex Mono', monospace";
const extTag = '<span style="display: inline-block; margin-right: 6px; padding: 0 5px; font-size: 11px; line-height: 16px; font-weight: 600; color: #8a4b00; border: 1px solid #e69f00; border-radius: 2px">outside fact</span>';

function rowHtml(r) {
  return `<div data-row="${r.id}" style="${GRID}">
<span style="${MONO}; font-size: 12px; line-height: 20px; color: #575a63">${r.id}</span>
<div style="display: flex; justify-content: center; padding-top: 4px"><span style="${sqStyle(r)}"></span></div>
<div style="display: flex; align-items: center; height: 20px"><span style="${barStyle(r)}"></span></div>
<span style="font-size: 14px; line-height: 20px${r.s + r.i >= 2 ? "; font-weight: 600" : ""}">${r.ext ? extTag : ""}${mdText(r.text)}</span>
<span style="${MONO}; font-size: 11px; line-height: 15px; color: #575a63; overflow-wrap: anywhere">S${r.s} I${r.i} · ${mdText(r.kind)} · ${mdText(r.src)}</span>
</div>`;
}
function groupHtml(key, n, cont) {
  const s = +key[1], i = +key[3];
  return `<div data-group="${key}" style="display: flex; align-items: baseline; gap: 12px; padding: 16px 0 6px; border-bottom: 2px solid #1b1c20">
<span style="${MONO}; font-size: 15px; line-height: 20px; font-weight: 600">S${s} · I${i}</span>
<span style="font-size: 13px; line-height: 18px; color: #575a63">W = ${s + i} · ${n} finding${n === 1 ? "" : "s"}${cont ? " (continued)" : ""} · odds against ${SROW.find(x => x[0] === s)[1]}, audience ${ICOL[i][1]}</span>
</div>`;
}

// ---------- measure mode ----------
if (process.argv[2] === "measure") {
  const groups = [...new Set(sorted.map(cellKey))];
  const html = `<!doctype html><html><head><meta charset="utf-8">
<link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600&family=IBM+Plex+Mono:wght@400;500&display=swap">
<style>body{margin:0;font-family:Inter,'Helvetica Neue',system-ui,sans-serif;color:#1b1c20}a{color:#0b4a86}</style></head>
<body><div id="list" style="width:${W - 96}px;margin:0 48px;display:flex;flex-direction:column">
${groups.map(g => groupHtml(g, 1, true)).join("\n")}
${sorted.map(rowHtml).join("\n")}
</div>
<script>
function measure(){const o={rows:{},groups:{}};document.querySelectorAll('[data-row]').forEach(e=>o.rows[e.dataset.row]=e.getBoundingClientRect().height);document.querySelectorAll('[data-group]').forEach(e=>o.groups[e.dataset.group]=e.getBoundingClientRect().height);return o;}
</script></body></html>`;
  fs.writeFileSync(path.join(OUT, "measure.html"), html);
  console.log("wrote measure.html", sorted.length, "rows");
  process.exit(0);
}

// ---------- build ----------
const HJ = fs.existsSync(path.join(OUT, "heights.json")) ? JSON.parse(fs.readFileSync(path.join(OUT, "heights.json"), "utf8")) : { rows: {}, groups: { all: 44 } };
const SAFE = 1.04; // local fonts render slightly taller than the canvas (board/HANDOFF.md §1.4); keep a margin anyway
const rh = r => Math.ceil((HJ.rows[r.id] || 120) * SAFE);
const gh = Math.ceil(Math.max(...Object.values(HJ.groups)) * SAFE);

// Fixed chrome heights (px), checked against a local render (see board/gen3/README.md).
const PAD = 32 + 32;              // root padding top + bottom
const P1_HEAD = 1180;             // part 1: stamp, title, matrix, anchors, filter bar (measured, with margin)
const PN_HEAD = 150;              // parts 2+: stamp, title line, legend line
const avail = k => (k < PART_H.length ? PART_H[k] : NEW_PART_H) - PAD - (k === 0 ? P1_HEAD : PN_HEAD);

// Greedy split into parts, keeping group headers (repeated with "continued" when a cell spans parts).
const parts = [];
let cur = [], used = 0, k = 0, lastKey = null;
for (const r of sorted) {
  const key = cellKey(r);
  const needHead = key !== lastKey || cur.length === 0;
  const h = rh(r) + (needHead ? gh : 0);
  if (used + h > avail(k) && cur.length) { parts.push(cur); cur = []; used = 0; k++; }
  const head = key !== lastKey || cur.length === 0;
  cur.push({ r, head, cont: head && key === lastKey });
  used += rh(r) + (head ? gh : 0);
  lastKey = key;
}
if (cur.length) parts.push(cur);
const count = {}; for (const r of rows) count[cellKey(r)] = (count[cellKey(r)] || 0) + 1;

const listHtml = items => items.map(({ r, head, cont }) => (head ? groupHtml(cellKey(r), count[cellKey(r)], cont) + "\n" : "") + rowHtml(r)).join("\n");
const stamp = `<!--stamp--><div style="font-size: 12px; line-height: 16px; color: #575a63; border-bottom: 1px solid #ebe9e3; padding-bottom: 8px">Updated ${nowAt} Vilnius time, 8 Dec · from <span style="${MONO}">FINDINGS.md</span> (saved ${savedAt} Vilnius, ${rows.length} rows, absolute log scales S and I; old project-relative ratings not shown)</div><!--/stamp-->`;
const head = (title, h) => `<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<title>${title}</title>
<script src="./support.js"></script>
</head>
<body>
<x-dc>
<helmet>
<link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600&amp;family=IBM+Plex+Mono:wght@400;500&amp;display=swap">
<style>
body{margin:0}
button{font:inherit;cursor:pointer}
button:focus-visible{outline:2px solid #1b1c20;outline-offset:2px}
a{color:#0b4a86}a:hover{color:#1b1c20}
</style>
</helmet>
<div style="width: 100%; height: ${h}px; box-sizing: border-box; padding: 32px 48px 32px; background: #fbfaf7; font-family: Inter, 'Helvetica Neue', system-ui, sans-serif; color: #1b1c20; display: flex; flex-direction: column; gap: 18px">
${stamp}`;

const nParts = parts.length;
const partH = k => (k < PART_H.length ? PART_H[k] : NEW_PART_H);
const fileOf = k => (k === 0 ? "Findings.dc.html" : `Findings-part${k + 1}.dc.html`);
const range = p => `${p[0].r.id === p[p.length - 1].r.id ? p[0].r.id : ""}`;
const firstLast = p => `${cellKey(p[0].r).replace("I", " I")} … ${cellKey(p[p.length - 1].r).replace("I", " I")}`;

// Data for the dynamic (filtered) list in part 1.
const D = sorted.map(r => [r.id, plain(r.text), "S" + r.s + " I" + r.i + " · " + plain(r.kind) + " · " + plain(r.src), r.s, r.i, r.ext ? 1 : 0, rh(r)]);
const LIST_H = avail(0) - 56; // room for the pager line
const SHORT = {"Riemann Hypothesis proved in Lean (Alpöge–Claude)":"RH proof","Smooth 4D Poincaré disproof (claim)":"4D Poincaré disproof","Fermat's Last Theorem formalized by an AI lab":"FLT in Lean","OpenAI's 722-manuscript release":"722-paper release","Easy Erdős problems solved by AI":"easy Erdős by AI","Abramsky et al. 2015: liar cycles as cohomology":"Abramsky 2015","Lean kernel bug accepting False (lean4#14576)":"Lean kernel bug","Grim's Emphatic Liar":"Grim's liar"};
const anchorsForLogic = A.map(a => [SHORT[a[0]] || a[0], a[1], a[2]]);

const matrixMarkup = `<div style="display: flex; flex-direction: column; gap: 6px">
<div style="display: grid; grid-template-columns: 172px repeat(6, minmax(0, 1fr)); gap: 4px; align-items: stretch">
<button type="button" onClick="{{clearAll}}" style="{{allStyle}}" aria-label="Show all findings">All rows<br><span style="font-size: 11px; color: #575a63">reset filter</span></button>
<sc-for list="{{cols}}" as="c" hint-placeholder-count="6">
<button type="button" onClick="{{c.pick}}" style="{{c.style}}" aria-label="{{c.aria}}"><span style="${MONO}; font-size: 14px; font-weight: 600">{{c.label}}</span><span style="font-size: 11px; line-height: 14px; color: #575a63">{{c.sub}}</span></button>
</sc-for>
</div>
<sc-for list="{{mrows}}" as="r" hint-placeholder-count="5">
<div style="display: grid; grid-template-columns: 172px repeat(6, minmax(0, 1fr)); gap: 4px; align-items: stretch">
<button type="button" onClick="{{r.pick}}" style="{{r.style}}" aria-label="{{r.aria}}"><span style="${MONO}; font-size: 14px; font-weight: 600">{{r.label}}</span><span style="font-size: 11px; line-height: 14px; color: #575a63">{{r.sub}}</span></button>
<sc-for list="{{r.cells}}" as="k" hint-placeholder-count="6">
<button type="button" onClick="{{k.pick}}" style="{{k.style}}" aria-label="{{k.aria}}"><span style="{{k.box}}">{{k.n}}</span><span style="{{k.anchorStyle}}">{{k.anchor}}</span></button>
</sc-for>
</div>
</sc-for>
</div>`;

if (process.argv[2] === "single") {
  const H = +(process.argv[3] || 2400);
  const SROWLBL = Object.fromEntries(SROW.map(x => [x[0], x[1]]));
  const html = head("Findings", H) + `
<div style="display: flex; flex-direction: column; gap: 6px">
<span style="font-size: 12px; line-height: 16px; font-weight: 600; letter-spacing: 0.06em; color: #575a63">FINDINGS · EVERY ROW · ABSOLUTE LOG SCALES</span>
<h1 style="margin: 0; font-size: 26px; line-height: 32px; font-weight: 600">{{headline}}</h1>
<p style="margin: 0; font-size: 14px; line-height: 20px; color: #575a63; max-width: 940px">Both scales are base-10 logarithms, so one step is about ten times more. <b style="color: #1b1c20">S</b> = odds against it, as an expert would have put them the day before. <b style="color: #1b1c20">I</b> = how many mathematicians should change what they believe or do. Orange-bordered cells hold real outside news on the same scale (named in the cell), so you can see how far our rows are from it. Click a cell, an S row or an I column to list just those findings below; “All rows” resets. The list scrolls inside its box.</p>
</div>
${matrixMarkup}
<div style="display: flex; flex-wrap: wrap; gap: 8px 24px; align-items: center">
<button type="button" onClick="{{toggleExt}}" style="{{extStyle}}">{{extLabel}}</button>
<span style="font-size: 12px; line-height: 16px; color: #575a63">Square = surprise S (size and shade) · bar = importance I · number = findings in that cell · W = S + I, the log of surprise × importance</span>
</div>
<div style="display: grid; grid-template-columns: repeat(2, minmax(0, 1fr)); gap: 6px 32px">
<span style="grid-column: 1 / -1; font-size: 12px; line-height: 16px; font-weight: 600; letter-spacing: 0.06em; color: #8a4b00">OUTSIDE NEWS ON THE SAME SCALE · sources from FINDINGS.md, click to open</span>
${A.map(([t, s, i, u, note]) => `<div style="display: grid; grid-template-columns: 64px minmax(0, 1fr); column-gap: 8px; align-items: baseline"><span style="${MONO}; font-size: 12px; font-weight: 600; color: #8a4b00">S${s} I${i}</span><span style="font-size: 13px; line-height: 18px">${u ? `<a href="${u}" target="_blank" rel="noopener">${esc(t)}</a>` : esc(t)} <span style="color: #575a63">· ${esc(note)}</span></span></div>`).join("\n")}
<span style="grid-column: 1 / -1; font-size: 14px; line-height: 20px; margin-top: 4px"><b>Where we stand:</b> {{standLine}}</span>
</div>
<div style="display: flex; align-items: baseline; justify-content: space-between; gap: 12px; border-bottom: 1px solid #d8d6cf; padding-bottom: 6px">
<span style="font-size: 15px; line-height: 20px; font-weight: 600">{{filterLabel}}</span>
<span style="font-size: 12px; line-height: 16px; color: #575a63">scroll inside this box · bold = W ≥ 2</span>
</div>
<div style="flex: 1 1 0; min-height: 0; overflow-y: auto; overflow-x: hidden; display: flex; flex-direction: column; padding-right: 10px; border-bottom: 1px solid #d8d6cf">
<sc-for list="{{list}}" as="f" hint-placeholder-count="12">
<sc-if value="{{f.head}}" hint-placeholder-val="{{ false }}">
<div style="display: flex; align-items: baseline; gap: 12px; padding: 16px 0 6px; border-bottom: 2px solid #1b1c20">
<span style="${MONO}; font-size: 15px; line-height: 20px; font-weight: 600">{{f.hLabel}}</span>
<span style="font-size: 13px; line-height: 18px; color: #575a63">{{f.hSub}}</span>
</div>
</sc-if>
<div style="${GRID}">
<span style="${MONO}; font-size: 12px; line-height: 20px; color: #575a63">{{f.id}}</span>
<div style="display: flex; justify-content: center; padding-top: 4px"><span style="{{f.sq}}"></span></div>
<div style="display: flex; align-items: center; height: 20px"><span style="{{f.bar}}"></span></div>
<span style="{{f.tStyle}}"><span style="{{f.extStyle}}">outside fact</span>{{f.text}}</span>
<span style="${MONO}; font-size: 11px; line-height: 15px; color: #575a63; overflow-wrap: anywhere">{{f.src}}</span>
</div>
</sc-for>
</div>
</div>
</x-dc>
<script type="text/x-dc" data-dc-script data-props='{"$preview":{"width":${W},"height":${H}}}'>
class Component extends DCLogic {
constructor(props) { super(props); this.state = { s: null, i: null, ours: false }; }
renderVals() {
const D = ${JSON.stringify(D).replace(/'/g, "\\u0027").replace(/<\//g, "<\\/")};
const AN = ${JSON.stringify(anchorsForLogic).replace(/'/g, "\\u0027")};
const SROW = ${JSON.stringify(SROW).replace(/'/g, "\\u0027")};
const ICOL = ${JSON.stringify(ICOL)};
const SH = ${JSON.stringify(SH)};
const SZ = ${JSON.stringify(SZ)};
const st = this.state;
const pick = (s, i) => () => this.setState({ s, i });
const on = (s, i) => (st.s === s && st.i === i);
const pool = D.filter(r => !(st.ours && r[5]));
const sel = ' box-shadow: 0 0 0 3px #1b1c20; position: relative; z-index: 1;';
const lab = 'min-height: 52px; padding: 6px 8px; display: flex; flex-direction: column; align-items: flex-start; justify-content: center; gap: 2px; text-align: left; border: 1px solid #d8d6cf; background: #f4f2ec; border-radius: 2px; color: #1b1c20;';
const count = (s, i) => pool.filter(r => (s === null || r[3] === s) && (i === null || r[4] === i)).length;
const cols = ICOL.map(([i, aud, what]) => ({ label: 'I' + i, sub: aud + ' people · ' + what, aria: 'Show importance ' + i + ', ' + count(null, i) + ' findings', pick: pick(null, i), style: lab + (on(null, i) ? sel : '') }));
const mrows = SROW.map(([s, odds, what]) => ({ label: 'S' + s, sub: odds + ' · ' + what, aria: 'Show surprise ' + s + ', ' + count(s, null) + ' findings', pick: pick(s, null), style: lab + (on(s, null) ? sel : ''),
cells: ICOL.map(([i]) => { const n = count(s, i); const side = n ? Math.round(12 + 30 * Math.sqrt(Math.min(n, 220) / 220)) : 0;
const an = AN.filter(a => a[1] === s && a[2] === i).map(a => a[0]).join(' · ');
const w = s + i; const tint = ['#fbfaf7', '#fbfaf7', '#f6f4ef', '#f1eee7', '#ebe8df', '#e5e1d6', '#dfdacd', '#d8d3c4', '#d2ccbb', '#ccc5b2'][w];
return { n: n ? String(n) : '', pick: pick(s, i), aria: 'Show S' + s + ' I' + i + ', ' + n + ' findings' + (an ? '; outside news here: ' + an : ''),
style: 'min-height: 84px; padding: 4px; display: flex; flex-direction: column; align-items: center; justify-content: center; gap: 4px; border: ' + (an ? '2px solid #e69f00' : '1px solid #e3e0d8') + '; background: ' + tint + '; border-radius: 0;' + (on(s, i) ? sel : ''),
box: n ? 'min-width: ' + side + 'px; height: ' + side + 'px; padding: 0 3px; box-sizing: border-box; display: flex; align-items: center; justify-content: center; background: ' + SH[s] + '; font-family: \\'IBM Plex Mono\\', monospace; font-size: 12px; font-weight: 600; color: ' + (s >= 3 ? '#ffffff' : '#1b1c20') + ';' + (s === 0 ? ' box-shadow: inset 0 0 0 1px #6aa8d3;' : '') : 'display: none;',
anchor: an, anchorStyle: an ? 'font-size: 11px; line-height: 13px; color: #8a4b00; font-weight: 600; text-align: center;' : 'display: none;' }; }) }));
const filtering = st.s !== null || st.i !== null || st.ours;
const flt = pool.filter(r => (st.s === null || r[3] === st.s) && (st.i === null || r[4] === st.i));
const cnt = {}; for (const r of flt) { const k = r[3] + '/' + r[4]; cnt[k] = (cnt[k] || 0) + 1; }
const odds = Object.fromEntries(SROW.map(x => [x[0], x[1]]));
let last = null;
const list = flt.map(r => { const k = r[3] + '/' + r[4]; const head = k !== last; last = k; return { head, hLabel: 'S' + r[3] + ' · I' + r[4], hSub: 'W = ' + (r[3] + r[4]) + ' · ' + cnt[k] + ' finding' + (cnt[k] === 1 ? '' : 's') + ' · odds against ' + odds[r[3]] + ', audience ' + ICOL[r[4]][1],
id: r[0], text: r[1], src: r[2],
sq: 'display: block; width: ' + SZ[r[3]] + 'px; height: ' + SZ[r[3]] + 'px; background: ' + SH[r[3]] + ';' + (r[3] === 0 ? ' box-shadow: inset 0 0 0 1px #6aa8d3;' : ''),
bar: 'display: block; height: 10px; width: ' + (r[4] === 0 ? 4 : r[4] * 10) + 'px; background: ' + (r[4] === 0 ? '#c4c2bb' : '#1b1c20') + ';',
tStyle: 'font-size: 14px; line-height: 20px;' + (r[3] + r[4] >= 2 ? ' font-weight: 600;' : ''),
extStyle: r[5] ? 'display: inline-block; margin-right: 6px; padding: 0 5px; font-size: 11px; line-height: 16px; font-weight: 600; color: #8a4b00; border: 1px solid #e69f00; border-radius: 2px;' : 'display: none;' }; });
const btn = 'padding: 6px 12px; border: 1px solid #d8d6cf; background: #f4f2ec; border-radius: 2px; color: #1b1c20; font-size: 13px;';
const what = (st.s !== null ? 'S' + st.s : 'any S') + ' · ' + (st.i !== null ? 'I' + st.i : 'any I') + (st.ours ? ' · our own rows only' : '');
const ours = D.filter(r => !r[5]); const best = Math.max(...ours.map(r => r[3] + r[4]));
return {
headline: D.length + ' findings · ' + D.filter(r => r[3] + r[4] === 0).length + ' are routine (S0 I0) · our best is W = ' + best + ', the Riemann Hypothesis proof is W = 8',
standLine: (() => { const byW = w => ours.filter(r => r[3] + r[4] === w).map(r => r[0] + ' (S' + r[3] + ' I' + r[4] + ')'); const top = byW(best), nxt = byW(best - 1); return 'our own rows (not tagged outside fact) top out at W = ' + best + ': ' + top.join(', ') + (nxt.length ? '; then W = ' + (best - 1) + ': ' + nxt.slice(0, 8).join(', ') + (nxt.length > 8 ? ' and ' + (nxt.length - 8) + ' more' : '') : '') + '. The RH proof is W = 8, about ' + (8 - best) + ' log steps (10^' + (8 - best) + ' times) above. No row of ours is S2 or higher.' + (ours.some(r => r[0] === 'F227' && r[4] === 2) ? ' Note: the summary at the top of FINDINGS.md says nothing of ours reaches I2, but row F227 (a count of outside Lean proofs, kind “observed”) is rated I2.' : ''); })(),
cols, mrows, list, clearAll: () => this.setState({ s: null, i: null, ours: false }),
allStyle: lab + (!filtering ? sel : ''),
toggleExt: () => this.setState({ ours: !st.ours }),
extLabel: st.ours ? 'Showing our own rows only · click to include outside facts' : 'Including outside facts (orange tag) · click for our own rows only',
extStyle: btn + (st.ours ? ' box-shadow: 0 0 0 2px #1b1c20;' : ''),
filterLabel: filtering ? 'Filtered: ' + what + ' · ' + flt.length + ' of ' + D.length + ' findings' : 'All ' + D.length + ' findings, most notable cell first'
};
}
}
</script>
</body>
</html>
`;
  fs.writeFileSync(path.join(OUT, "Findings.dc.html"), html);
  console.log("single Findings.dc.html h", H, "rows", D.length, "bytes", html.length);
  process.exit(0);
}

for (let p = 0; p < nParts; p++) {
  const items = parts[p];
  const H = partH(p);
  let html = head(p === 0 ? "Findings" : `Findings, part ${p + 1}`, H);
  if (p === 0) {
    html += `
<div style="display: flex; flex-direction: column; gap: 6px">
<span style="font-size: 12px; line-height: 16px; font-weight: 600; letter-spacing: 0.06em; color: #575a63">FINDINGS · EVERY ROW · ABSOLUTE LOG SCALES · PART 1 OF ${nParts}</span>
<h1 style="margin: 0; font-size: 26px; line-height: 32px; font-weight: 600">{{headline}}</h1>
<p style="margin: 0; font-size: 14px; line-height: 20px; color: #575a63; max-width: 900px">Both scales are base-10 logarithms, so one step is about ten times more. <b style="color: #1b1c20">S</b> = odds against it, as an expert would have put them the day before. <b style="color: #1b1c20">I</b> = how many mathematicians should change what they believe or do. Orange-bordered cells hold real outside news on the same scale (named in the cell), so you can see how far our rows are from it. Click a cell, an S row or an I column to list just those findings here; “All rows” resets. The full list, grouped by cell with the most notable first, runs on through parts 2${nParts > 2 ? "–" + nParts : ""} underneath.</p>
</div>
${matrixMarkup}
<div style="display: flex; flex-wrap: wrap; gap: 8px 24px; align-items: center">
<button type="button" onClick="{{toggleExt}}" style="{{extStyle}}">{{extLabel}}</button>
<span style="font-size: 12px; line-height: 16px; color: #575a63">Square = surprise S (size and shade) · bar = importance I · number = findings in that cell · W = S + I, the log of surprise × importance</span>
</div>
<div style="display: grid; grid-template-columns: repeat(2, minmax(0, 1fr)); gap: 6px 32px">
<span style="grid-column: 1 / -1; font-size: 12px; line-height: 16px; font-weight: 600; letter-spacing: 0.06em; color: #8a4b00">OUTSIDE NEWS ON THE SAME SCALE · sources from FINDINGS.md, click to open</span>
${A.map(([t, s, i, u, note]) => `<div style="display: grid; grid-template-columns: 64px minmax(0, 1fr); column-gap: 8px; align-items: baseline"><span style="${MONO}; font-size: 12px; font-weight: 600; color: #8a4b00">S${s} I${i}</span><span style="font-size: 13px; line-height: 18px">${u ? `<a href="${u}" target="_blank" rel="noopener">${esc(t)}</a>` : esc(t)} <span style="color: #575a63">· ${esc(note)}</span></span></div>`).join("\n")}
<span style="grid-column: 1 / -1; font-size: 14px; line-height: 20px; margin-top: 4px"><b>Where we stand:</b> {{standLine}}</span>
</div>
<div style="display: flex; align-items: baseline; justify-content: space-between; gap: 12px; border-bottom: 1px solid #d8d6cf; padding-bottom: 6px">
<span style="font-size: 15px; line-height: 20px; font-weight: 600">{{filterLabel}}</span>
<span style="font-size: 12px; line-height: 16px; color: #575a63">bold = W ≥ 2 · source and kind on the right</span>
</div>
<sc-if value="{{showStatic}}" hint-placeholder-val="{{ true }}">
<div style="display: flex; flex-direction: column">
${listHtml(items)}
<div style="padding-top: 12px; font-size: 13px; line-height: 18px; color: #575a63">Continued in part 2, directly below this frame.</div>
</div>
</sc-if>
<sc-if value="{{showDynamic}}" hint-placeholder-val="{{ false }}">
<div style="display: flex; flex-direction: column; gap: 10px">
<div style="display: flex; align-items: center; gap: 12px">
<button type="button" onClick="{{prev}}" style="{{prevStyle}}" aria-label="Previous page">‹ Previous</button>
<span style="font-size: 13px; line-height: 18px; color: #575a63">{{pageLabel}}</span>
<button type="button" onClick="{{next}}" style="{{nextStyle}}" aria-label="Next page">Next ›</button>
</div>
<div style="display: flex; flex-direction: column">
<sc-for list="{{list}}" as="f" hint-placeholder-count="10">
<div style="${GRID}">
<span style="${MONO}; font-size: 12px; line-height: 20px; color: #575a63">{{f.id}}</span>
<div style="display: flex; justify-content: center; padding-top: 4px"><span style="{{f.sq}}"></span></div>
<div style="display: flex; align-items: center; height: 20px"><span style="{{f.bar}}"></span></div>
<span style="{{f.tStyle}}"><span style="{{f.extStyle}}">outside fact</span>{{f.text}}</span>
<span style="${MONO}; font-size: 11px; line-height: 15px; color: #575a63; overflow-wrap: anywhere">{{f.src}}</span>
</div>
</sc-for>
</div>
</div>
</sc-if>
</div>
</x-dc>
<script type="text/x-dc" data-dc-script data-props='{"$preview":{"width":${W},"height":${H}}}'>
class Component extends DCLogic {
constructor(props) { super(props); this.state = { s: null, i: null, ours: false, page: 0 }; }
renderVals() {
const D = ${JSON.stringify(D).replace(/'/g, "\\u0027").replace(/<\//g, "<\\/")};
const AN = ${JSON.stringify(anchorsForLogic).replace(/'/g, "\\u0027")};
const SROW = ${JSON.stringify(SROW).replace(/'/g, "\\u0027")};
const ICOL = ${JSON.stringify(ICOL)};
const LIST_H = ${LIST_H};
const SH = ${JSON.stringify(SH)};
const SZ = ${JSON.stringify(SZ)};
const st = this.state;
const pick = (s, i) => () => this.setState({ s, i, page: 0 });
const on = (s, i) => (st.s === s && st.i === i);
const pool = D.filter(r => !(st.ours && r[5]));
const sel = ' box-shadow: 0 0 0 3px #1b1c20; position: relative; z-index: 1;';
const lab = 'min-height: 52px; padding: 6px 8px; display: flex; flex-direction: column; align-items: flex-start; justify-content: center; gap: 2px; text-align: left; border: 1px solid #d8d6cf; background: #f4f2ec; border-radius: 2px; color: #1b1c20;';
const count = (s, i) => pool.filter(r => (s === null || r[3] === s) && (i === null || r[4] === i)).length;
const cols = ICOL.map(([i, aud, what]) => ({ label: 'I' + i, sub: aud + ' people · ' + what, aria: 'Show importance ' + i + ', ' + count(null, i) + ' findings', pick: pick(null, i), style: lab + (on(null, i) ? sel : '') }));
const mrows = SROW.map(([s, odds, what]) => ({ label: 'S' + s, sub: odds + ' · ' + what, aria: 'Show surprise ' + s + ', ' + count(s, null) + ' findings', pick: pick(s, null), style: lab + (on(s, null) ? sel : ''),
cells: ICOL.map(([i]) => { const n = count(s, i); const side = n ? Math.round(12 + 30 * Math.sqrt(Math.min(n, 220) / 220)) : 0;
const an = AN.filter(a => a[1] === s && a[2] === i).map(a => a[0]).join(' · ');
const w = s + i; const tint = ['#fbfaf7', '#fbfaf7', '#f6f4ef', '#f1eee7', '#ebe8df', '#e5e1d6', '#dfdacd', '#d8d3c4', '#d2ccbb', '#ccc5b2'][w];
return { n: n ? String(n) : '', pick: pick(s, i), aria: 'Show S' + s + ' I' + i + ', ' + n + ' findings' + (an ? '; outside news here: ' + an : ''),
style: 'min-height: 84px; padding: 4px; display: flex; flex-direction: column; align-items: center; justify-content: center; gap: 4px; border: 1px solid ' + (an ? '#e69f00' : '#e3e0d8') + '; ' + (an ? 'border-width: 2px; ' : '') + 'background: ' + tint + '; border-radius: 0;' + (on(s, i) ? sel : ''),
box: n ? 'min-width: ' + side + 'px; height: ' + side + 'px; padding: 0 3px; box-sizing: border-box; display: flex; align-items: center; justify-content: center; background: ' + SH[s] + '; font-family: \\'IBM Plex Mono\\', monospace; font-size: 12px; font-weight: 600; color: ' + (s >= 3 ? '#ffffff' : '#1b1c20') + ';' + (s === 0 ? ' box-shadow: inset 0 0 0 1px #6aa8d3;' : '') : 'display: none;',
anchor: an, anchorStyle: an ? 'font-size: 11px; line-height: 13px; color: #8a4b00; font-weight: 600; text-align: center;' : 'display: none;' }; }) }));
const filtering = st.s !== null || st.i !== null || st.ours;
const flt = pool.filter(r => (st.s === null || r[3] === st.s) && (st.i === null || r[4] === st.i));
const pages = []; let cur = [], used = 0;
for (const r of flt) { if (used + r[6] > LIST_H && cur.length) { pages.push(cur); cur = []; used = 0; } cur.push(r); used += r[6]; }
if (cur.length) pages.push(cur);
const np = Math.max(1, pages.length); const pg = Math.min(st.page, np - 1);
const list = (pages[pg] || []).map(r => ({ id: r[0], text: r[1], src: r[2], si: 'S' + r[3] + ' I' + r[4],
sq: 'display: block; width: ' + SZ[r[3]] + 'px; height: ' + SZ[r[3]] + 'px; background: ' + SH[r[3]] + ';' + (r[3] === 0 ? ' box-shadow: inset 0 0 0 1px #6aa8d3;' : ''),
bar: 'display: block; height: 10px; width: ' + (r[4] === 0 ? 4 : r[4] * 10) + 'px; background: ' + (r[4] === 0 ? '#c4c2bb' : '#1b1c20') + ';',
tStyle: 'font-size: 14px; line-height: 20px;' + (r[3] + r[4] >= 2 ? ' font-weight: 600;' : ''),
extStyle: r[5] ? 'display: inline-block; margin-right: 6px; padding: 0 5px; font-size: 11px; line-height: 16px; font-weight: 600; color: #8a4b00; border: 1px solid #e69f00; border-radius: 2px;' : 'display: none;' }));
const btn = 'padding: 6px 12px; border: 1px solid #d8d6cf; background: #f4f2ec; border-radius: 2px; color: #1b1c20; font-size: 13px;';
const what = (st.s !== null ? 'S' + st.s : 'any S') + ' · ' + (st.i !== null ? 'I' + st.i : 'any I') + (st.ours ? ' · our own rows only' : '');
const ours = D.filter(r => !r[5]); const best = Math.max(...ours.map(r => r[3] + r[4]));
const bestRows = ours.filter(r => r[3] + r[4] === best);
const bestCells = [...new Set(bestRows.map(r => 'S' + r[3] + ' I' + r[4]))].join(', ');
return {
headline: D.length + ' findings · ' + D.filter(r => r[3] + r[4] === 0).length + ' are routine (S0 I0) · our best is W = ' + best + ', the Riemann Hypothesis proof is W = 8',
standLine: (() => { const byW = w => ours.filter(r => r[3] + r[4] === w).map(r => r[0] + ' (S' + r[3] + ' I' + r[4] + ')'); const top = byW(best), nxt = byW(best - 1); return 'our own rows (not tagged outside fact) top out at W = ' + best + ': ' + top.join(', ') + (nxt.length ? '; then W = ' + (best - 1) + ': ' + nxt.slice(0, 8).join(', ') + (nxt.length > 8 ? ' and ' + (nxt.length - 8) + ' more' : '') : '') + '. The RH proof is W = 8, about ' + (8 - best) + ' log steps (10^' + (8 - best) + ' times) above. No row of ours is S2 or higher.' + (ours.some(r => r[0] === 'F227' && r[4] === 2) ? ' Note: the summary at the top of FINDINGS.md says nothing of ours reaches I2, but row F227 (a count of outside Lean proofs, kind “observed”) is rated I2.' : ''); })(),
cols, mrows, list, clearAll: () => this.setState({ s: null, i: null, ours: false, page: 0 }),
allStyle: lab + (!filtering ? sel : ''),
toggleExt: () => this.setState({ ours: !st.ours, page: 0 }),
extLabel: st.ours ? 'Showing our own rows only · click to include outside facts' : 'Including outside facts (orange tag) · click for our own rows only',
extStyle: btn + (st.ours ? ' box-shadow: 0 0 0 2px #1b1c20;' : ''),
showStatic: !filtering, showDynamic: filtering,
filterLabel: filtering ? 'Filtered: ' + what + ' · ' + flt.length + ' of ' + D.length + ' findings' : 'All ' + D.length + ' findings, most notable cell first · part 1 shows ${items.length}, parts 2${nParts > 2 ? "–" + nParts : ""} the rest',
pageLabel: flt.length ? 'Page ' + (pg + 1) + ' of ' + np + ' · rows ' + (pages.slice(0, pg).reduce((a, p) => a + p.length, 0) + 1) + '–' + (pages.slice(0, pg + 1).reduce((a, p) => a + p.length, 0)) + ' of ' + flt.length : 'No findings in this selection',
prev: () => this.setState({ page: Math.max(0, pg - 1) }), next: () => this.setState({ page: Math.min(np - 1, pg + 1) }),
prevStyle: btn + (pg === 0 ? ' opacity: 0.4;' : ''), nextStyle: btn + (pg >= np - 1 ? ' opacity: 0.4;' : '')
};
}
}
</script>
</body>
</html>
`;
  } else {
    html += `
<div style="display: flex; flex-direction: column; gap: 4px">
<span style="font-size: 12px; line-height: 16px; font-weight: 600; letter-spacing: 0.06em; color: #575a63">FINDINGS · PART ${p + 1} OF ${nParts} · CONTINUED FROM THE FRAME ABOVE</span>
<span style="font-size: 14px; line-height: 20px; color: #575a63">Cells ${firstLast(items)} · ${items.length} rows · same marks as part 1 (square = S, bar = I). The filterable matrix and the outside-news anchors are at the top of part 1.</span>
</div>
<div style="display: flex; flex-direction: column">
${listHtml(items)}
${p < nParts - 1 ? `<div style="padding-top: 12px; font-size: 13px; line-height: 18px; color: #575a63">Continued in part ${p + 2}, directly below this frame.</div>` : `<div style="padding-top: 12px; font-size: 13px; line-height: 18px; color: #575a63">End of the list: ${rows.length} rows, F001–${rows[rows.length - 1].id}.</div>`}
</div>
</div>
</x-dc>
<script type="text/x-dc" data-dc-script data-props='{"$preview":{"width":${W},"height":${H}}}'>
class Component extends DCLogic {
renderVals() { return {}; }
}
</script>
</body>
</html>
`;
  }
  fs.writeFileSync(path.join(OUT, fileOf(p)), html);
  const usedH = items.reduce((a, it) => a + rh(it.r) + (it.head ? gh : 0), 0);
  console.log(fileOf(p), "frame h", H, "rows", items.length, "list px", usedH, "of", avail(p), "first", items[0].r.id, "last", items[items.length - 1].r.id);
}
if (nParts > PART_H.length) console.log("NEED LAYOUT: " + (nParts - PART_H.length) + " extra part(s) at h " + NEW_PART_H);
const dist = {}; for (const r of rows) dist[cellKey(r)] = (dist[cellKey(r)] || 0) + 1; console.log(rows.length, JSON.stringify(dist), "ext", rows.filter(r => r.ext).length);
