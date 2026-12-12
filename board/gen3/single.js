try { require(require('path').join(__dirname, '../ds/hook.js')); } catch (e) { console.warn('design-system hook not loaded: ' + e.message); } // LiMA + Marks & Channels pass on every .dc.html written (board/DESIGN-SYSTEM-MAP.md)
// Findings frame, single scrolling frame (board/gen3). node single.js [height]  -> out/Findings.dc.html
// Decluttered 2026-12-08 18:56 (board/declutter/RULES.md): intro, legend sentence, outside-news grid and "where we stand" live in Findings-notes.dc.html; do not add them back here.
// Provenance is encoded everywhere: blue = our own work, grey = ours but restating known work, orange = outside fact (not ours).
const fs = require("fs");
const path = require("path");
const ROOT = path.resolve(__dirname, "../..");
const OUT = path.join(__dirname, "out");
fs.mkdirSync(OUT, { recursive: true });
const FP = path.join(ROOT, "FINDINGS.md");
const H = +(process.argv[2] || 2400);
const W = 1200;

const md = fs.readFileSync(FP, "utf8");
const split = l => l.replace(/\\\|/g, "\u0001").split("|").map(s => s.trim().replace(/\u0001/g, "|"));
const hdr = split(md.split("\n").find(l => /^\| # \| Date/.test(l)));
const iS = hdr.lastIndexOf("S"), iI = hdr.lastIndexOf("I"), iK = hdr.indexOf("Kind");
const plain = s => s.replace(/\[([^\]]+)\]\((https?:[^)\s]+)\)/g, "$1").replace(/`([^`]+)`/g, "$1").replace(/\*\*([^*]+)\*\*/g, "$1");
const MONO_ = "font-family: 'IBM Plex Mono', monospace";
const esc = s => s.replace(/&/g, "&amp;").replace(/</g, "&lt;").replace(/>/g, "&gt;").replace(/"/g, "&quot;");
const cls = k => /external/.test(k) ? 2 : /restatement/.test(k) ? 1 : 0;
let order = 0;
// Cells are read from the right (S, I, S old, I old, Kind, Source), so a Finding cell with stray "|" (F302) still parses.
// A row number used twice (F265–F268, F281) gets a prime on its second use: F265′.
const seen = {};
const rows = md.split("\n").filter(l => /^\| F\d{3}/.test(l)).map(l => {
  const c = split(l), n = c.length;
  let id = c[1]; if (seen[id]) id += "′"; seen[c[1]] = 1;
  return { id, text: c.slice(3, n - 7).join(" | "), src: c[n - 7], kind: c[n - 6], s: +String(c[n - 3]).replace(/^S/, ""), i: +String(c[n - 2]).replace(/^I/, ""), o: order++ };
}).filter(r => !isNaN(r.s) && !isNaN(r.i));
// Apply correction rows, in file order (a later correction wins). Forms understood:
//   "Audit sets F227: kind `external`, S1 I2"   "Re-rates F227: S0 I1"   "Corrects F227: its kind is `external`"
const byId = Object.fromEntries(rows.map(r => [r.id, r]));
for (const r of rows) {
  const t = r.text;
  for (const m of t.matchAll(/Audit sets (F\d{3}′?): kind `([^`]+)`, S(\d) I(\d)/g)) fix(m[1], m[2], +m[3], +m[4], r.id);
  for (const m of t.matchAll(/Re-rates (F\d{3}′?): S(\d) I(\d)/g)) fix(m[1], null, +m[2], +m[3], r.id);
  for (const m of t.matchAll(/Corrects (F\d{3}′?): its kind is `([^`]+)`/g)) fix(m[1], m[2], null, null, r.id);
}
function fix(id, kind, s, i, by) {
  const t = byId[id]; if (!t) { console.warn("correction for unknown row", id, "in", by); return; }
  if (!t.orig) t.orig = { kind: t.kind, s: t.s, i: t.i, by: [] };
  if (kind) t.kind = kind; if (s !== null) t.s = s; if (i !== null) t.i = i;
  if (!t.orig.by.includes(by)) t.orig.by.push(by);
}
for (const r of rows) { r.c = cls(r.kind); r.sup = /superseded/.test(r.kind) ? 1 : 0; }
const ST = JSON.parse(fs.readFileSync(path.join(__dirname, "status.json"), "utf8"));
const score = e => (e.proof[1] ? 1 : 0) + (e.check[1] ? 1 : 0) + (e.novelty[1] ? 1 : 0);
for (const k of Object.keys(ST).filter(k => !k.startsWith("_"))) {
  const r = byId[k]; if (!r) throw new Error("status.json names a missing row " + k);
  if (r.c !== 0 || r.sup) throw new Error(k + " is in status.json but after corrections it is not our own, unsuperseded work");
}
// Label: 0 new discovery, 1 ours (novelty not yet checked), 2 ours but beaten, 3 ours routine, 4 our restatement, 5 outside fact
for (const r of rows) r.L = r.c === 2 ? 5 : r.sup ? 2 : r.c === 1 ? 4 : ST[r.id] ? (ST[r.id].novelty[1] ? 0 : 1) : 3;
const NEW = rows.filter(r => r.L === 0).map(r => ({ r, e: ST[r.id] }));
const TOP = NEW.slice().sort((a, b) => (b.r.s + b.r.i) - (a.r.s + a.r.i) || score(b.e) - score(a.e) || a.r.o - b.r.o).slice(0, 5);
const vil = d => new Date(d.getTime() + 2 * 3600e3).toISOString().slice(11, 16);
const savedAt = vil(fs.statSync(FP).mtime), nowAt = vil(new Date());
const ids = rows.map(r => r.id); const dups = [...new Set(ids.filter((x, i) => ids.indexOf(x) !== i))];

// Most notable first; inside a cell: ours before restatements before outside, then file order.
const sorted = rows.slice().sort((a, b) => (b.s + b.i) - (a.s + a.i) || b.s - a.s || b.i - a.i || a.L - b.L || a.o - b.o);
const D = sorted.map(r => [r.id, plain(r.text), plain(r.kind) + " · " + plain(r.src) + (r.orig ? " · corrected by " + r.orig.by.join(", ") + " (was " + plain(r.orig.kind) + ", S" + r.orig.s + " I" + r.orig.i + ")" : ""), r.s, r.i, r.c, r.sup, r.L]);
const LABELS = [
  ["NEW · OUR DISCOVERY", "background: #0b4a86; color: #ffffff; border: 1.5px solid #0b4a86; font-size: 11px;", "background: #e6f0f9; border-bottom: 1px solid #c4d9ec; box-shadow: inset 5px 0 0 #0b4a86;", "font-weight: 600; color: #0b2f55;", "new discoveries of ours", "background: #0b4a86;"],
  ["OURS · NOVELTY NOT YET CHECKED", "background: #ffffff; color: #0b4a86; border: 1.5px solid #0b4a86;", "background: #ffffff; border-bottom: 1px solid #ebe9e3;", "color: #1b1c20;", "ours, novelty unchecked", "background: #ffffff; border: 2px solid #0b4a86;"],
  ["OURS · BEATEN BY NEWER WORK", "background: #ffffff; color: #575a63; border: 1.5px solid #8c8a84; text-decoration: line-through;", "background: #f4f2ec; border-bottom: 1px solid #e3e0d8;", "color: #575a63;", "ours but beaten", "background: #ffffff; border: 1.5px solid #8c8a84;"],
  ["OURS · ROUTINE", "background: #ebe9e3; color: #575a63; border: 1.5px solid #ebe9e3;", "background: #fbfaf7; border-bottom: 1px solid #ebe9e3;", "color: #3d3f45;", "routine rows of ours", "background: #c4c2bb;"],
  ["OURS · RESTATES KNOWN WORK", "background: #ffffff; color: #575a63; border: 1.5px dotted #8c8a84;", "background: #f4f2ec; border-bottom: 1px solid #e3e0d8;", "color: #3d3f45;", "our restatements", "background: #ffffff; border: 1.5px dotted #8c8a84;"],
  ["NOT OURS · OUTSIDE FACT", "background: #fdf1dc; color: #8a4b00; border: 1.5px dashed #c97a00;", "background: #fdf1dc; border-bottom: 1px solid #f0d9ad;", "font-style: italic; color: #5c3a10;", "outside facts, not ours", "background: #fdf1dc; border: 1.5px dashed #c97a00; border-radius: 50%;"],
];
const nL = LABELS.map((_, j) => rows.filter(r => r.L === j).length);
const nCorr = rows.filter(r => r.orig).length;
const chip = ([txt, ok, src]) => `<span style="display: inline-flex; flex-direction: column; gap: 1px; padding: 4px 8px; border-radius: 2px; ${ok ? "background: #1b1c20; color: #ffffff; border: 1.5px solid #1b1c20" : "background: #ffffff; color: #8a2a0a; border: 1.5px dashed #d55e00"}"><span style="font-size: 12px; line-height: 16px">${ok ? "✓ " : "✗ "}${esc(txt)}</span><span style="${MONO_}; font-size: 10px; line-height: 13px; opacity: 0.75; overflow-wrap: anywhere">${esc(src)}</span></span>`;
const topHtml = `<div style="display: flex; flex-direction: column; gap: 8px; border: 2px solid #0b4a86; border-radius: 2px; padding: 14px 16px; background: #ffffff">
<div style="display: flex; align-items: baseline; justify-content: space-between; gap: 12px; flex-wrap: wrap">
<span style="font-size: 18px; line-height: 24px; font-weight: 600; color: #0b4a86">New discoveries of ours · top ${TOP.length} of ${NEW.length} by S + I</span>
<span style="font-size: 12px; line-height: 16px; color: #575a63">ours, not beaten, and a prior-art search did not find it · after ${nCorr} audit corrections · <b style="color: #8a2a0a">no human has checked any of these</b></span>
</div>
${TOP.map(({ r, e }, k) => `<div style="display: grid; grid-template-columns: 22px 64px minmax(0, 1fr); column-gap: 12px; align-items: start; padding: 8px 0; border-top: 1px solid #ebe9e3">
<span style="${MONO_}; font-size: 18px; line-height: 22px; font-weight: 600; color: #0b4a86">${k + 1}</span>
<div style="display: flex; flex-direction: column; gap: 3px"><span style="${MONO_}; font-size: 12px; line-height: 16px; color: #575a63">${r.id}</span><span style="${MONO_}; font-size: 13px; line-height: 16px; font-weight: 600">S${r.s} I${r.i}</span><span style="display: block; height: 8px; width: ${(r.s + r.i) * 24}px; background: #0b4a86"></span></div>
<div style="display: flex; flex-direction: column; gap: 6px"><span style="font-size: 15px; line-height: 20px; font-weight: 600">${esc(e.title)}</span><div style="display: flex; flex-wrap: wrap; gap: 6px">${chip(e.proof)}${chip(e.check)}${chip(e.novelty)}</div></div>
</div>`).join("\n")}
${NEW.length > TOP.length ? `<div style="font-size: 13px; line-height: 18px; color: #0b2f55; border-top: 1px solid #ebe9e3; padding-top: 8px"><b>Also new, ranked lower:</b> ${NEW.filter(x => !TOP.includes(x)).sort((a, b) => (b.r.s + b.r.i) - (a.r.s + a.r.i) || a.r.o - b.r.o).map(x => `${x.r.id} ${esc(x.e.title.split(':')[0])}${x.e.proof[1] ? '' : ' (not proved)'}`).join(' · ')}</div>` : ''}
</div>`;

const SROW = [[4, "≥ 10,000 : 1", "overturns a near-universal belief"], [3, "~1,000 : 1", "shock across mathematics"], [2, "~100 : 1", "a field changes plans"], [1, "~10 : 1", "“huh, nice”"], [0, "under 3 : 1", "expected, textbook, restatement"]];
const ICOL = [[0, "~1", "this project"], [1, "~10", "specialists"], [2, "~100", "solid paper"], [3, "~1,000", "top journal"], [4, "~10,000", "famous problem"], [5, "~100,000", "all of maths"]];
const A = [
  ["Riemann Hypothesis proved in Lean (Alpöge–Claude)", "RH proof", 3, 5, "https://leanprover-community.github.io/blog/posts/riemann-hypothesis/", "Nov 2026, certified by Lean FRO and Mathlib Initiative"],
  ["Smooth 4D Poincaré disproof (claim)", "4D Poincaré disproof", 3, 4, "https://thenextweb.com/news/openai-smooth-4d-poincare-conjecture-disproof", "Dec 2026, existence part passed an outside Lean build"],
  ["Fermat's Last Theorem formalized by an AI lab", "FLT in Lean", 2, 3, "https://xenaproject.wordpress.com/2026/09/04/flt-anthropic-has-beaten-me-to-it/", "Sep 2026, ~13 M lines of Lean"],
  ["OpenAI's 722-manuscript release", "722-paper release", 2, 3, "https://retractionwatch.com/2026/10/08/openai-withdraws-preprints-722-manuscripts-unsolved-math-problems/", "Oct 2026, 3 withdrawn, boycott call"],
  ["Easy Erdős problems solved by AI", "easy Erdős by AI", 1, 2, "https://arxiv.org/abs/2601.07421", "Tao: “lowest hanging fruit”"],
  ["Abramsky et al. 2015: liar cycles as cohomology", "Abramsky 2015", 1, 2, "https://arxiv.org/abs/1502.03097", "row F108"],
  ["Lean kernel bug accepting False (lean4#14576)", "Lean kernel bug", 1, 2, "https://github.com/leanprover/lean4/issues/14576", "row F128"],
  ["Grim's Emphatic Liar", "Grim's liar", 0, 1, "https://pgrim.org/articles/self-referenceandchaosinfuzzylogic.pdf", "Grim 1993, row F136"],
];
const MONO = "font-family: 'IBM Plex Mono', monospace";
const GRID = "display: grid; grid-template-columns: 44px 26px 52px 112px minmax(0, 1fr) 180px; column-gap: 10px; align-items: start; padding: 7px 8px";
const n = [0, 1, 2].map(k => rows.filter(r => r.c === k).length);
const nSup = rows.filter(r => r.sup).length;
const head = `<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<title>Findings</title>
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
<div style="width: 100%; height: ${H}px; box-sizing: border-box; padding: 32px 48px 32px; background: #fbfaf7; font-family: Inter, 'Helvetica Neue', system-ui, sans-serif; color: #1b1c20; display: flex; flex-direction: column; gap: 16px">
<!--stamp--><div style="font-size: 12px; line-height: 16px; color: #575a63; border-bottom: 1px solid #ebe9e3; padding-bottom: 8px">Updated ${nowAt} Vilnius time, 8 Dec · from <span style="${MONO}">FINDINGS.md</span> · <b style="color: #1b1c20">notes ▶</b></div><!--/stamp-->`;

const legendPill = (bg, fg, bd, txt) => `<span style="display: inline-block; padding: 1px 7px; font-size: 11px; line-height: 16px; font-weight: 600; letter-spacing: 0.04em; background: ${bg}; color: ${fg}; border: 1.5px ${bd}; border-radius: 2px">${txt}</span>`;
const PILL_OWN = legendPill("#0b4a86", "#ffffff", "solid #0b4a86", "OURS");
const PILL_SUP = legendPill("#ffffff", "#575a63", "solid #8c8a84", "OURS · SUPERSEDED, NOT NEW");
const PILL_RE = legendPill("#ffffff", "#575a63", "solid #8c8a84", "OURS · RESTATES KNOWN WORK");
const PILL_OUT = legendPill("#fdf1dc", "#8a4b00", "dashed #c97a00", "NOT OURS · OUTSIDE FACT");

const html = head + `
<div style="display: flex; flex-direction: column; gap: 6px">
<span style="font-size: 12px; line-height: 16px; font-weight: 600; letter-spacing: 0.06em; color: #575a63">FINDINGS · EVERY ROW · ABSOLUTE LOG SCALES</span>
<h1 style="margin: 0; font-size: 26px; line-height: 32px; font-weight: 600"><span style="color: #0b4a86">${nL[0]} new discoveries of ours</span> <span style="font-size: 16px; font-weight: 400; color: #575a63">among ${rows.length} findings: ${nL[1]} ours with novelty unchecked · ${nL[2]} ours but beaten · ${nL[3]} routine · ${nL[4]} restatements · <span style="color: #8a4b00">${nL[5]} outside facts, not ours</span></span></h1>
<div style="display: flex; flex-wrap: wrap; align-items: center; gap: 6px 14px; font-size: 12px; line-height: 16px; color: #1b1c20">
${LABELS.map((l, j) => `<span style="display: inline-flex; align-items: center; gap: 6px"><span style="display: inline-block; padding: 1px 6px; font-size: 10px; line-height: 14px; font-weight: 600; letter-spacing: 0.03em; border-radius: 2px; ${l[1]}">${l[0]}</span>${["ours, survives the prior-art checks", "ours, no prior-art search yet", "ours, a newer outside result beats it", "checks, bookkeeping, decisions, small lemmas, dead ideas", "our wording of a known result", "literature or news we recorded"][j]}</span>`).join("\n")}
</div>
</div>
${topHtml}
<div style="display: flex; flex-wrap: wrap; gap: 8px; align-items: center">
<span style="font-size: 13px; line-height: 18px; font-weight: 600; margin-right: 4px">Show:</span>
<sc-for list="{{views}}" as="v" hint-placeholder-count="3">
<button type="button" onClick="{{v.pick}}" style="{{v.style}}">{{v.label}}</button>
</sc-for>
</div>
<div style="display: flex; flex-direction: column; gap: 4px">
<div style="display: grid; grid-template-columns: 172px repeat(6, minmax(0, 1fr)); gap: 4px; align-items: stretch">
<button type="button" onClick="{{clearCell}}" style="{{allStyle}}" aria-label="Show all cells">All cells<br><span style="font-size: 11px; color: #575a63">reset the cell filter</span></button>
<sc-for list="{{cols}}" as="c" hint-placeholder-count="6">
<button type="button" onClick="{{c.pick}}" style="{{c.style}}" aria-label="{{c.aria}}"><span style="${MONO}; font-size: 14px; font-weight: 600">{{c.label}}</span><span style="font-size: 11px; line-height: 14px; color: #575a63">{{c.sub}}</span></button>
</sc-for>
</div>
<sc-for list="{{mrows}}" as="r" hint-placeholder-count="5">
<div style="display: grid; grid-template-columns: 172px repeat(6, minmax(0, 1fr)); gap: 4px; align-items: stretch">
<button type="button" onClick="{{r.pick}}" style="{{r.style}}" aria-label="{{r.aria}}"><span style="${MONO}; font-size: 14px; font-weight: 600">{{r.label}}</span><span style="font-size: 11px; line-height: 14px; color: #575a63">{{r.sub}}</span></button>
<sc-for list="{{r.cells}}" as="k" hint-placeholder-count="6">
<button type="button" onClick="{{k.pick}}" style="{{k.style}}" aria-label="{{k.aria}}">
<span style="display: flex; align-items: center; justify-content: center; gap: 4px"><span style="{{k.ownBox}}">{{k.own}}</span><span style="{{k.reBox}}">{{k.re}}</span></span>
<span style="{{k.oursNote}}">{{k.oursTxt}}</span>
<span style="{{k.outStyle}}">{{k.outTxt}}</span>
</button>
</sc-for>
</div>
</sc-for>
</div>
<div style="display: flex; align-items: baseline; justify-content: space-between; gap: 12px; border-bottom: 1px solid #d8d6cf; padding-bottom: 6px">
<span style="font-size: 15px; line-height: 20px; font-weight: 600">{{filterLabel}}</span>
<span style="font-size: 12px; line-height: 16px; color: #575a63">bold = W ≥ 2</span>
</div>
<div style="flex: 1 1 0; min-height: 0; overflow-y: auto; overflow-x: hidden; display: flex; flex-direction: column; padding-right: 10px; border-bottom: 1px solid #d8d6cf">
<sc-for list="{{list}}" as="f" hint-placeholder-count="12">
<sc-if value="{{f.head}}" hint-placeholder-val="{{ false }}">
<div style="display: flex; align-items: baseline; gap: 12px; padding: 16px 0 6px; border-bottom: 2px solid #1b1c20">
<span style="${MONO}; font-size: 15px; line-height: 20px; font-weight: 600">{{f.hLabel}}</span>
<span style="font-size: 13px; line-height: 18px; color: #575a63">{{f.hSub}}</span>
</div>
</sc-if>
<div style="{{f.rowStyle}}">
<span style="${MONO}; font-size: 12px; line-height: 20px; color: #575a63">{{f.id}}</span>
<div style="display: flex; justify-content: center; padding-top: 4px"><span style="{{f.sq}}"></span></div>
<div style="display: flex; align-items: center; height: 20px"><span style="{{f.bar}}"></span></div>
<span style="{{f.pill}}">{{f.pillTxt}}</span>
<span style="{{f.tStyle}}">{{f.text}}</span>
<span style="${MONO}; font-size: 11px; line-height: 15px; color: #575a63; overflow-wrap: anywhere">{{f.src}}</span>
</div>
</sc-for>
</div>
</div>
</x-dc>
<script type="text/x-dc" data-dc-script data-props='{"$preview":{"width":${W},"height":${H}}}'>
class Component extends DCLogic {
constructor(props) { super(props); this.state = { s: null, i: null, view: 'novel' }; }
renderVals() {
const D = ${JSON.stringify(D).replace(/'/g, "\\u0027").replace(/<\//g, "<\\/")};
const AN = ${JSON.stringify(A.map(a => [a[1], a[2], a[3]])).replace(/'/g, "\\u0027")};
const SROW = ${JSON.stringify(SROW).replace(/'/g, "\\u0027")};
const ICOL = ${JSON.stringify(ICOL)};
const LB = ${JSON.stringify(LABELS).replace(/'/g, "\\u0027")};
const SZ = [6, 10, 14, 20, 26];
const st = this.state;
const pick = (s, i) => () => this.setState({ s, i });
const on = (s, i) => (st.s === s && st.i === i);
const VIEWSET = { novel: [0], ours: [0, 1, 2, 3, 4], all: [0, 1, 2, 3, 4, 5], outside: [5] };
const inView = r => VIEWSET[st.view].includes(r[7]);
const sel = ' box-shadow: 0 0 0 3px #1b1c20; position: relative; z-index: 1;';
const lab = 'min-height: 52px; padding: 6px 8px; display: flex; flex-direction: column; align-items: flex-start; justify-content: center; gap: 2px; text-align: left; border: 1px solid #d8d6cf; background: #f4f2ec; border-radius: 2px; color: #1b1c20;';
const cnt = (s, i, f) => D.filter(r => r[3] === s && r[4] === i && f(r)).length;
const cols = ICOL.map(([i, aud, what]) => ({ label: 'I' + i, sub: aud + ' people · ' + what, aria: 'Show importance ' + i, pick: pick(null, i), style: lab + (on(null, i) ? sel : '') }));
const side = v => Math.round(16 + 26 * Math.sqrt(Math.min(v, 200) / 200));
const box = (v, look) => v ? 'min-width: ' + side(v) + 'px; height: ' + side(v) + 'px; padding: 0 3px; box-sizing: border-box; display: flex; align-items: center; justify-content: center; font-family: \\'IBM Plex Mono\\', monospace; font-size: 12px; font-weight: 600; ' + look : 'display: none;';
const mrows = SROW.map(([s, odds, what]) => ({ label: 'S' + s, sub: odds + ' · ' + what, aria: 'Show surprise ' + s, pick: pick(s, null), style: lab + (on(s, null) ? sel : ''),
cells: ICOL.map(([i]) => {
const vs = VIEWSET[st.view];
const nov = vs.includes(0) ? cnt(s, i, r => r[7] === 0) : 0;
const oth = cnt(s, i, r => r[7] > 0 && r[7] < 5 && vs.includes(r[7]));
const out = vs.includes(5) ? cnt(s, i, r => r[7] === 5) : 0;
const an = AN.filter(a => a[1] === s && a[2] === i).map(a => a[0]);
const outBits = [];
if (an.length) outBits.push('not ours: ' + an.join(', '));
if (out) outBits.push(out + ' outside row' + (out === 1 ? '' : 's') + ' (not ours)');
return { pick: pick(s, i), aria: 'Show S' + s + ' I' + i + ': ' + nov + ' new discoveries of ours, ' + oth + ' other rows of ours, ' + out + ' outside facts' + (an.length ? '; outside news here: ' + an.join(', ') : ''),
style: 'min-height: 84px; padding: 4px; display: flex; flex-direction: column; align-items: center; justify-content: center; gap: 4px; border: ' + (an.length ? '2px dashed #c97a00' : '1px solid #e3e0d8') + '; background: ' + (an.length ? '#fdf8ee' : '#fbfaf7') + '; border-radius: 0;' + (on(s, i) ? sel : ''),
own: nov ? String(nov) : '', re: oth ? String(oth) : '',
ownBox: box(nov, 'background: #0b4a86; color: #ffffff;'),
reBox: box(oth, 'background: #ffffff; border: 1.5px solid #8c8a84; color: #575a63; font-weight: 400;'),
oursTxt: nov ? 'new' : (oth ? 'ours' : ''), oursNote: (nov || oth) ? 'font-size: 10px; line-height: 12px; color: ' + (nov ? '#0b4a86' : '#575a63') + '; font-weight: 600; letter-spacing: 0.04em;' : 'display: none;',
outTxt: outBits.join(' · '), outStyle: outBits.length ? 'font-size: 11px; line-height: 13px; color: #8a4b00; font-weight: 600; font-style: italic; text-align: center;' : 'display: none;' }; }) }));
const filtering = st.s !== null || st.i !== null;
const flt = D.filter(r => inView(r) && (st.s === null || r[3] === st.s) && (st.i === null || r[4] === st.i));
const cc = {}; for (const r of flt) { const k = r[3] + '/' + r[4]; cc[k] = cc[k] || [0, 0, 0, 0, 0, 0]; cc[k][r[7]]++; }
const odds = Object.fromEntries(SROW.map(x => [x[0], x[1]]));
let last = null;
const list = flt.map(r => { const k = r[3] + '/' + r[4]; const head = k !== last; last = k; const c = cc[k]; const L = LB[r[7]];
const parts = LB.map((l, j) => c[j] ? c[j] + ' ' + l[4] : '').filter(Boolean);
return { head, hLabel: 'S' + r[3] + ' · I' + r[4], hSub: 'W = ' + (r[3] + r[4]) + ' · ' + parts.join(' · ') + ' · odds against ' + odds[r[3]] + ', audience ' + ICOL[r[4]][1],
id: r[0], text: r[1], src: r[2], pill: 'display: inline-block; justify-self: start; padding: 1px 6px; font-size: 10px; line-height: 14px; font-weight: 600; letter-spacing: 0.03em; border-radius: 2px; margin-top: 1px; ' + L[1], pillTxt: L[0],
rowStyle: '${GRID}; ' + L[2],
sq: 'display: block; width: ' + SZ[r[3]] + 'px; height: ' + SZ[r[3]] + 'px; box-sizing: border-box; ' + L[5],
bar: 'display: block; height: 10px; width: ' + (r[4] === 0 ? 4 : r[4] * 10) + 'px; background: ' + (r[7] === 0 ? '#0b4a86' : r[7] === 5 ? '#c97a00' : '#8c8a84') + ';',
tStyle: 'font-size: 14px; line-height: 20px; ' + L[3] }; });
const btn = 'padding: 7px 12px; border-radius: 2px; font-size: 13px; line-height: 18px;';
const n = j => D.filter(r => VIEWSET[j].includes(r[7])).length;
const VIEWS = [['novel', 'New discoveries of ours (' + n('novel') + ')', 'border: 2px solid #0b4a86; background: #0b4a86; color: #ffffff;'], ['ours', 'Everything of ours (' + n('ours') + ')', 'border: 1.5px solid #575a63; background: #ffffff; color: #1b1c20;'], ['all', 'Ours and outside facts (' + D.length + ')', 'border: 1.5px solid #575a63; background: #ffffff; color: #1b1c20;'], ['outside', 'Outside facts only, not ours (' + n('outside') + ')', 'border: 1.5px dashed #c97a00; background: #fdf1dc; color: #8a4b00;']];
const views = VIEWS.map(([v, label, look]) => ({ label: (st.view === v ? '● ' : '') + label, pick: () => this.setState({ view: v }), style: btn + look + (st.view === v ? ' font-weight: 600; box-shadow: 0 0 0 2px #1b1c20;' : '') }));
const vname = { novel: 'new discoveries of ours only', ours: 'every row of ours', all: 'our rows and outside facts', outside: 'outside facts only (not ours)' }[st.view];
return {
views, cols, mrows, list, clearCell: () => this.setState({ s: null, i: null }),
allStyle: lab + (!filtering ? sel : ''),
filterLabel: 'Showing ' + vname + (filtering ? ' in ' + (st.s !== null ? 'S' + st.s : 'any S') + ' · ' + (st.i !== null ? 'I' + st.i : 'any I') : ', all cells') + ' · ' + flt.length + ' rows'
};
}
}
</script>
</body>
</html>
`;
fs.writeFileSync(path.join(OUT, "Findings.dc.html"), html);
console.log("Findings.dc.html h", H, "rows", rows.length, "ours", n[0], "restate", n[1], "outside", n[2], "dups", dups.join(","), "bytes", html.length);
