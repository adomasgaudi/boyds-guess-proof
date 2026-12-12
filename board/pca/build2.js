// Builds the interactive version of project/FindingsPCA.dc.html (options copied from the "Adomas folder PCA"
// artifact: axis pickers PC1-PC4, colour by, areas, link radius with group-count spark, curvature, zoom/pan,
// legend chips that hide categories, closest-neighbour line, search) plus options of our own (feature toggles that
// recompute the PCA in the browser, weighting, fit on shown dots, size by, loadings arrows, scree with shuffle baseline).
// node pca.js ../griddoubled/out/Findings.dc.html > pca.json && node build.js && node build2.js
const fs = require("fs"), path = require("path");
const FLD = require("./fields.js");
const o = require("./pca.json");
if (!o.cols) throw new Error("pca.json has no cols: rerun pca.js");
const OUT = path.join(__dirname, "out");
const now = new Date(Date.now() + 2 * 3600e3);
const stamp = now.toISOString().slice(11, 16) + " Vilnius time, " + now.getUTCDate() + " Dec";
const MONO = "font-family: 'Geist Mono', ui-monospace, monospace; font-variant-numeric: tabular-nums;";
const j = v => JSON.stringify(v).replace(/'/g, "\\u0027").replace(/<\//g, "<\\/");
const pct = x => (100 * x).toFixed(1) + "%";

const FH = +(process.env.FH || 1480);
const W = 760, H = 700;
const HEAD = { F269: "Theorem J", F342: "Theorem J in Lean", F306: "0.3794 reciprocal bound", F305: "Theorem K", F270: "Two-length Dubinin", F282: "Convexity of hedgehog capacity", F337: "He's inequality, Lean check", F371: "Doubled constant", F374: "m(31) = 2^(1/31)", F378: "Theorem F" };
const CLN = ["Outside literature and prior art", "Proved: the Dimitrov-constant work", "Numerics, checks and board records", "Opinions, plans and verdicts", "Dead ends and corrections", "Early liar-logic theorems, mostly known"];
const CLT = [c => c.kind[0][0] === "external" && c.outside > c.n / 2, c => c.kind[0][0] === "proved" && c.cy > 0, c => c.kind[0][0] === "observed", c => c.kind[0][0] === "opinion", c => c.kind[0][0] === "negative", c => c.area[0][0] === "math" && c.cy < 0];
const clName = o.clusters.map(c => { const m = CLT.map((t, k) => t(c) ? k : -1).filter(k => k >= 0); if (m.length !== 1) throw new Error("cluster " + c.k); return CLN[m[0]]; });

const grp = r => r.example ? 3 : r.outside ? 2 : r.y > 0 ? 0 : 1;
const counts = [0, 1, 2, 3].map(g => o.rows.filter(r => grp(r) === g).length);
const R = o.rows.map(r => [r.id, r.text.length > 250 ? r.text.slice(0, 247) + "…" : r.text, r.y, r.p, r.x, r.src.length > 90 ? r.src.slice(0, 87) + "…" : r.src,
  grp(r), r.cl, HEAD[r.id] || "", r.kind, r.area, r.order === null ? -1 : r.order, r.text.length,
  FLD.FIELDS.findIndex(f => f.k === FLD.tag(r.text, r.src, r.kindRaw || r.kind))]);
if (R.some(d => d[13] < 0)) throw new Error("untagged field");
const GROUPS = ["surprise", "proof level", "closeness", "ours vs outside", "area", "kind", "order found", "text"];
const GLAB = ["Surprise", "Proof level", "Closeness", "Ours vs outside", "Source folder", "Kind", "Order found", "Finding text"];
const CG = o.cols.map(c => { const g = GROUPS.indexOf(c.group); if (g < 0) throw new Error("group " + c.group); return g; });
const CN = o.cols.map(c => c.name.replace(/^text (\d): /, "words: "));
const Z = o.cols.map(c => c.z);
const REF = { pc1: o.rows.slice(0, 5).map(r => +r.pc1.toFixed(4)), pc2: o.rows.slice(0, 5).map(r => +r.pc2.toFixed(4)), share: o.share.slice(0, 2) };

const lab = t => `<span style="font-size: 11px; font-weight: 600; letter-spacing: 0.06em; color: #4b4b4f; width: 92px; flex: none">${t}</span>`;
const seg = (list, item) => `<div style="display: inline-flex; gap: 2px; padding: 2px; border: 1px solid #e6e6e8; border-radius: 4px; background: #fafafa; flex-wrap: wrap"><sc-for list="{{${list}}}" as="${item}" hint-placeholder-count="3"><button class="pm-btn" onClick="{{${item}.go}}" aria-pressed="{{${item}.on}}" title="{{${item}.tip}}" style="{{${item}.style}}">{{${item}.label}}</button></sc-for></div>`;
const sub = t => `<span style="font-size: 11px; font-weight: 600; letter-spacing: 0.06em; color: #4b4b4f; margin-left: 10px">${t}</span>`;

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
.pm-pt{transition: left .5s cubic-bezier(.2,.8,.2,1), top .5s cubic-bezier(.2,.8,.2,1), width .2s, height .2s, opacity .2s}
.pm-rng{accent-color:#0b0b0c;width:120px}
.pm-q{font:inherit;font-size:13px;height:28px;box-sizing:border-box;padding:2px 8px;border:1px solid #cfcfd3;border-radius:4px;width:230px;color:#0b0b0c;background:#fff}
.pm-q:focus-visible{outline:2px solid #0b0b0c;outline-offset:1px}
</style>
</helmet>
<div style="width: 100%; height: ${FH}px; box-sizing: border-box; padding: 32px 40px; background: #ffffff; font-family: Geist, 'Helvetica Neue', system-ui, sans-serif; color: #0b0b0c; display: flex; flex-direction: column; gap: 14px; overflow: hidden">
<!--stamp--><div style="font-size: 12px; line-height: 16px; color: #4b4b4f; border-bottom: 1px solid #e6e6e8; padding-bottom: 8px">Updated ${stamp} · every row of the Findings grid (${o.nFindings} rows from <span style="${MONO}">FINDINGS.md</span> + ${o.nExamples} outside examples) · PCA recomputed in the page when you change the features · options copied from the "Adomas folder PCA" map · <b style="color: #0b0b0c">notes ▶</b></div><!--/stamp-->
<div style="display: flex; flex-direction: column; gap: 6px">
<span style="font-size: 12px; line-height: 16px; font-weight: 600; letter-spacing: 0.06em; color: #4b4b4f">FINDINGS PCA MAP · ${o.n} POINTS · ${o.features} FEATURES IN 8 GROUPS · PRESS PLAY FOR THE OPTIONS</span>
<h1 style="margin: 0; font-size: 22px; line-height: 28px; font-weight: 600">Our headline results sit together in one corner: the most formal, most surprising, and latest findings</h1>
<div style="font-size: 14px; line-height: 20px; color: #4b4b4f">{{summary}}</div>
</div>
<div style="display: flex; flex-direction: column; gap: 6px; border: 1px solid #e6e6e8; border-radius: 4px; padding: 10px 12px; background: #ffffff">
<div style="display: flex; align-items: center; gap: 8px; flex-wrap: wrap">${lab("FEATURES")}${seg("feats", "f")}<span style="font-size: 12px; color: #8a8a90">{{featNote}}</span></div>
<div style="display: flex; align-items: center; gap: 8px; flex-wrap: wrap">${lab("PCA ON")}${seg("wts", "w")}${seg("fits", "f")}<button class="pm-btn" onClick="{{resetAll}}" style="font-size: 12px; height: 28px; padding: 0 10px; border: 1px solid #cfcfd3; border-radius: 4px; background: #ffffff; color: #0b0b0c; margin-left: auto">Reset all options</button></div>
<div style="display: flex; align-items: center; gap: 8px; flex-wrap: wrap">${lab("SHOW")}<span style="font-size: 12px; height: 26px; line-height: 26px; padding: 0 10px; border-radius: 3px; background: #1e3a8a; color: #ffffff">Results of ours (${counts[0]})</span>${seg("tg", "t")}<label style="display: inline-flex; align-items: center; gap: 6px; font-size: 11px; font-weight: 600; letter-spacing: 0.06em; color: #4b4b4f; margin-left: 10px">SEARCH <input class="pm-q" type="search" placeholder="ID or words, e.g. F269 or liar" value="{{q}}" onChange="{{search}}" onInput="{{search}}" aria-label="Search findings"></label><span style="font-size: 12px; color: #4b4b4f">{{qNote}}</span><sc-for list="{{hits}}" as="h" hint-placeholder-count="0"><button class="pm-btn" onClick="{{h.go}}" style="font-size: 11px; height: 22px; padding: 0 6px; border: 1px solid #cfcfd3; border-radius: 3px; background: #ffffff; color: #0b0b0c; ${MONO}">{{h.id}}</button></sc-for></div>
<div style="display: flex; align-items: center; gap: 8px; flex-wrap: wrap">${lab("AXES")}<span style="font-size: 12px; color: #4b4b4f">X →</span>${seg("axX", "a")}<span style="font-size: 12px; color: #4b4b4f; margin-left: 8px">Y ↑</span>${seg("axY", "a")}</div>
<div style="display: flex; align-items: center; gap: 8px; flex-wrap: wrap">${lab("COLOUR")}${seg("cols", "c")}</div>
<div style="display: flex; align-items: center; gap: 8px; flex-wrap: wrap">${lab("SIZE")}${seg("sizes", "s")}${sub("AREAS")}${seg("areasL", "a")}${sub("LABELS")}${seg("labsL", "l")}</div>
<div style="display: flex; align-items: center; gap: 8px; flex-wrap: wrap">${lab("VIEW")}${seg("zoomL", "z")}${seg("arrL", "a")}
<label style="display: inline-flex; align-items: center; gap: 6px; font-size: 12px; color: #4b4b4f; margin-left: 6px" title="0 = a flat map. Higher = a gently hyperbolic plane: what is near the centre of the view grows, the rest is pushed to the rim">Curvature <input class="pm-rng" type="range" min="0" max="40" step="1" value="{{kInt}}" onChange="{{setK}}" onInput="{{setK}}" aria-label="Curvature"><span style="${MONO} font-size: 11px; color: #8a8a90; width: 26px">{{kTxt}}</span></label>
<label style="display: inline-flex; align-items: center; gap: 6px; font-size: 12px; color: #4b4b4f" title="Dots closer than the radius are linked; linked dots form a group. The small curve counts groups as the radius grows: long flat stretches are stable groupings">Link radius <input class="pm-rng" type="range" min="0" max="30" step="1" value="{{rInt}}" onChange="{{setR}}" onInput="{{setR}}" aria-label="Link radius"><span style="${MONO} font-size: 11px; color: #8a8a90; width: 30px">{{rTxt}}</span><svg width="120" height="28" viewBox="0 0 120 28" aria-label="Number of groups as the link radius grows" role="img" style="display: block"><path d="{{spark}}" fill="none" stroke="#4b4b4f" stroke-width="1.3"></path><circle cx="{{sparkX}}" cy="{{sparkY}}" r="3" fill="#0b0b0c"></circle></svg><span style="font-size: 12px; color: #4b4b4f; white-space: nowrap">{{rGroups}}</span></label>
</div>
</div>
<div style="display: flex; gap: 24px; align-items: flex-start">
<div style="display: flex; flex-direction: column; gap: 6px; flex: none">
<div style="display: flex; justify-content: space-between; width: ${W}px; font-size: 12px; line-height: 16px; color: #4b4b4f"><span><b style="color: #0b0b0c">{{yPos}}</b></span><span style="color: #8a8a90">{{axNote}}</span></div>
<div style="position: relative; width: ${W}px; height: ${H}px; border: 1px solid #e6e6e8; background: #ffffff; overflow: hidden; cursor: {{cursor}}" onMouseLeave="{{leave}}" onMouseDown="{{down}}" onMouseMove="{{move}}" onMouseUp="{{up}}">
<sc-for list="{{hulls}}" as="a" hint-placeholder-count="0"><svg width="${W}" height="${H}" viewBox="0 0 ${W} ${H}" style="position: absolute; left: 0; top: 0; display: block; pointer-events: none" aria-hidden="true"><path d="{{a.d}}" fill="{{a.c}}" fill-opacity="0.11" stroke="{{a.c}}" stroke-opacity="0.55" stroke-width="1.25" stroke-linejoin="round"></path></svg></sc-for>
<svg width="${W}" height="${H}" viewBox="0 0 ${W} ${H}" style="position: absolute; left: 0; top: 0; display: block; pointer-events: none" role="img" aria-label="Scatter of the findings on two principal components"><path d="{{gridMinor}}" fill="none" stroke="#f0f0f2" stroke-width="1"></path><path d="{{gridZero}}" fill="none" stroke="#cfcfd3" stroke-width="1"></path><path d="{{links}}" fill="none" stroke="#4b4b4f" stroke-opacity="0.45" stroke-width="1"></path><path d="{{arrows}}" fill="none" stroke="#9a3412" stroke-width="1.5"></path><path d="{{nn}}" fill="none" stroke="#0b0b0c" stroke-width="1.4" stroke-dasharray="4 3"></path></svg>
<sc-for list="{{pts}}" as="p" hint-placeholder-count="20"><div class="pm-pt" onMouseEnter="{{p.enter}}" onClick="{{p.pick}}" title="{{p.title}}" style="{{p.style}}"></div></sc-for>
<sc-for list="{{labels}}" as="l" hint-placeholder-count="0"><div style="{{l.style}}">{{l.text}}</div></sc-for>
<div style="position: absolute; right: 8px; bottom: 6px; font-size: 11px; color: #8a8a90; pointer-events: none">{{viewNote}}</div>
</div>
<div style="display: flex; justify-content: space-between; width: ${W}px; font-size: 12px; line-height: 16px; color: #4b4b4f; gap: 12px"><span><b style="color: #0b0b0c">{{xNeg}}</b></span><span><b style="color: #0b0b0c">{{yNeg}}</b></span><span style="text-align: right"><b style="color: #0b0b0c">{{xPos}}</b></span></div>
<div style="display: flex; flex-wrap: wrap; gap: 4px 6px; width: ${W}px; font-size: 12px; line-height: 16px; color: #4b4b4f; align-items: center; padding-top: 4px">
<span style="font-weight: 600; letter-spacing: 0.06em; color: #4b4b4f; margin-right: 4px">{{legTitle}}</span><sc-for list="{{leg}}" as="g" hint-placeholder-count="5"><button class="pm-btn" onClick="{{g.go}}" aria-pressed="{{g.on}}" title="Click to hide or show" style="{{g.style}}"><span style="{{g.sw}}"></span>{{g.label}}</button></sc-for>
</div>
<div style="display: flex; flex-wrap: wrap; gap: 4px 6px; width: ${W}px; font-size: 12px; line-height: 16px; color: #4b4b4f; align-items: center">
<button class="pm-btn" onClick="{{areaTogGo}}" title="Hide or show the shaded areas" style="font-size: 12px; height: 24px; padding: 0 9px; border: 1px solid #cfcfd3; border-radius: 4px; background: #ffffff; color: #0b0b0c">{{areaTogLabel}}</button>
<span style="font-weight: 600; letter-spacing: 0.06em; color: #4b4b4f; margin: 0 4px">{{aTitle}}</span><sc-for list="{{aleg}}" as="g" hint-placeholder-count="6"><button class="pm-btn" onClick="{{g.go}}" aria-pressed="{{g.on}}" title="Click to hide or show this area" style="{{g.style}}"><span style="{{g.sw}}"></span>{{g.label}}</button></sc-for>
</div>
<div style="display: flex; flex-wrap: wrap; gap: 6px 16px; width: ${W}px; font-size: 12px; line-height: 16px; color: #4b4b4f; align-items: center">
<span style="font-weight: 600; letter-spacing: 0.06em; color: #4b4b4f">SHAPE</span>
<span style="display: inline-flex; align-items: center; gap: 5px"><span style="display: inline-block; width: 10px; height: 10px; border-radius: 50%; background: #2563eb; border: 1px solid #1e3a8a; box-sizing: border-box"></span>result of ours</span>
<span style="display: inline-flex; align-items: center; gap: 5px"><span style="display: inline-block; width: 10px; height: 10px; border-radius: 50%; background: #ffffff; border: 2px solid #2563eb; box-sizing: border-box"></span>record, check or opinion of ours</span>
<span style="display: inline-flex; align-items: center; gap: 5px"><span style="display: inline-block; width: 10px; height: 10px; transform: rotate(45deg) scale(.85); background: #60a5fa; border: 1.5px dashed #c2410c; box-sizing: border-box"></span><span style="color: #9a3412; font-style: italic">outside, not ours</span></span>
<span style="display: inline-flex; align-items: center; gap: 5px"><span style="display: inline-block; width: 10px; height: 10px; border-radius: 50%; background: #1e3a8a; box-shadow: 0 0 0 2px #ffffff, 0 0 0 3.5px #0b0b0c"></span>headline result</span>
<span style="color: #8a8a90">· drag the map to move it · click a dot to keep it</span>
</div>
</div>
<div style="display: flex; flex-direction: column; gap: 14px; flex: 1; min-width: 0">
<div style="display: flex; flex-direction: column; gap: 6px; min-height: 250px; border: 1px solid #e6e6e8; border-radius: 2px; padding: 12px 14px; background: #fafafa">
<sc-if value="{{noSel}}" hint-placeholder-val="{{ true }}"><div style="display: flex; flex-direction: column; gap: 6px"><span style="font-size: 12px; font-weight: 600; letter-spacing: 0.06em; color: #4b4b4f">FINDING</span><span style="font-size: 14px; line-height: 20px; color: #4b4b4f">Point at a dot to read the finding. Click it to keep it here, with a dashed line to its closest finding in the chosen features.</span><span style="font-size: 12px; line-height: 17px; color: #8a8a90">Turn feature groups on and off to see which ones make the map: the PCA is recomputed at once. Drag to move, + and − to zoom, Curvature to look through a gently hyperbolic lens, Link radius to grow groups.</span></div></sc-if>
<sc-if value="{{hasSel}}" hint-placeholder-val="{{ false }}"><div style="display: flex; flex-direction: column; gap: 6px">
<div style="display: flex; justify-content: space-between; align-items: baseline; gap: 8px"><span style="${MONO} font-size: 15px; font-weight: 600">{{sel.id}}</span><span style="font-size: 11px; color: #8a8a90">{{sel.pin}}</span></div>
<sc-if value="{{sel.isHead}}" hint-placeholder-val="{{ false }}"><span style="font-size: 13px; font-weight: 600; color: #1e3a8a">{{sel.head}}</span></sc-if>
<span style="{{sel.tStyle}}">{{sel.text}}</span>
<div style="display: grid; grid-template-columns: 78px minmax(0, 1fr); gap: 2px 8px; font-size: 12px; line-height: 16px; padding-top: 4px">
<span style="color: #4b4b4f">Surprise</span><span>{{sel.y}}</span>
<span style="color: #4b4b4f">Proof level</span><span>{{sel.p}}</span>
<span style="color: #4b4b4f">Closeness</span><span>{{sel.x}}</span>
<span style="color: #4b4b4f">Whose</span><span>{{sel.who}}</span>
<span style="color: #4b4b4f">Group</span><span>{{sel.cl}}</span>
<span style="color: #4b4b4f">Field</span><span>{{sel.fld}}</span>
<span style="color: #4b4b4f">Source</span><span style="${MONO} font-size: 11px; word-break: break-word">{{sel.src}}</span>
<span style="color: #4b4b4f">Scores</span><span style="${MONO} font-size: 11px">{{sel.pos}}</span>
<span style="color: #4b4b4f">Closest</span><span><button class="pm-btn" onClick="{{sel.goNn}}" style="font-size: 11px; padding: 0 5px; border: 1px solid #cfcfd3; border-radius: 3px; background: #ffffff; color: #0b0b0c; ${MONO}">{{sel.nnId}}</button> <span style="color: #4b4b4f">{{sel.nnTxt}}</span></span>
</div>
</div></sc-if>
</div>
<div style="display: flex; flex-direction: column; gap: 6px">
<div style="display: flex; justify-content: space-between; align-items: baseline"><span style="font-size: 12px; font-weight: 600; letter-spacing: 0.06em; color: #4b4b4f">VARIANCE PER COMPONENT</span><span style="font-size: 11px; color: #8a8a90">tick = shuffled baseline</span></div>
<div style="display: flex; gap: 6px; align-items: flex-end; height: 74px; border-bottom: 1px solid #cfcfd3">
<sc-for list="{{scree}}" as="b" hint-placeholder-count="8"><div style="flex: 1; display: flex; flex-direction: column; align-items: center; justify-content: flex-end; height: 100%; position: relative"><span style="${MONO} font-size: 10px; color: #4b4b4f">{{b.txt}}</span><div style="{{b.bar}}"></div><div style="{{b.base}}"></div></div></sc-for>
</div>
<div style="display: flex; gap: 6px"><sc-for list="{{scree}}" as="b" hint-placeholder-count="8"><span style="flex: 1; text-align: center; font-size: 10px; color: #8a8a90; ${MONO}">{{b.pc}}</span></sc-for></div>
</div>
<div style="display: flex; flex-direction: column; gap: 10px">
<span style="font-size: 12px; font-weight: 600; letter-spacing: 0.06em; color: #4b4b4f">WHAT THE AXES ARE MADE OF · TOP 5 LOADINGS</span>
<sc-for list="{{loadBlocks}}" as="L" hint-placeholder-count="2"><div style="display: flex; flex-direction: column; gap: 3px">
<div style="display: flex; justify-content: space-between; align-items: baseline"><span style="font-size: 12px; font-weight: 600; color: #0b0b0c">{{L.title}}</span><span style="font-size: 11px; color: #8a8a90">correlation</span></div>
<sc-for list="{{L.rows}}" as="r" hint-placeholder-count="5"><div style="display: grid; grid-template-columns: 150px 1fr 38px; column-gap: 6px; align-items: center; font-size: 12px; line-height: 16px"><span style="color: #0b0b0c; white-space: nowrap; overflow: hidden; text-overflow: ellipsis" title="{{r.name}}">{{r.name}}</span><span style="position: relative; display: block; height: 10px; background: #f6f6f7"><span style="{{r.bar}}"></span></span><span style="${MONO} font-size: 11px; text-align: right; color: #4b4b4f">{{r.txt}}</span></div></sc-for>
</div></sc-for>
<span style="font-size: 11px; line-height: 15px; color: #8a8a90">Blue = pulls towards + (right / up), orange = towards −. "words:" rows are directions in the finding text (TF-IDF → 8 SVD dimensions).</span>
</div>
</div>
</div>
</div>
</x-dc>
<script type="text/x-dc" data-dc-script data-props='{"$preview":{"width":1200,"height":${FH}}}'>
class Component extends DCLogic {
constructor(props) { super(props);
  this.R = ${j(R)};
  this.Z = ${j(Z)};
  this.CG = ${j(CG)}; this.CN = ${j(CN)}; this.GL = ${j(GLAB)};
  this.CLN = ${j(clName)}; this.FN = ${j(FLD.FIELDS.map(f => f.name))}; this.NC = ${j(counts)}; this.REF = ${j(REF)};
  this.YN = { 0: 'Not a result', 1: '12th grade', 2: 'Undergraduate', 3: 'Graduate', 4: 'PhD specialist', 5: 'Professional', 6: 'Sub-Fields Medal', 7: 'Fields Medal' };
  this.PN = { 1: 'Idea', 2: 'Conjecture', 3: 'Numerical evidence', 4: 'Proved on paper', 5: 'Lean, single kernel', 6: 'Lean, multi-kernel' };
  this.XN = { '-1': 'not ours (not rated)', 0: 'Same theorem known', 1: 'Close prior work', 2: 'Related work', 3: 'Nothing found', 5: 'Not searched' };
  this.state = this.fresh(); this.cache = {}; }
fresh() { return { rec: false, out: false, hover: -1, pin: -1, feat: [1, 1, 1, 1, 1, 1, 1, 1], wt: 'group', fit: 'all', ax: 0, ay: 1, col: 'proof', size: 'same', areas: 'group', areasLast: 'group', ahid: {}, labs: 'head', arrows: false, K: 0, rho: 0, zoom: 1, cx: 0, cy: 0, q: '', hid: {} }; }
jacobi(S) { const n = S.length, A = S.map((r) => r.slice()), V = [];
  for (let i = 0; i < n; i++) { const r = new Array(n).fill(0); r[i] = 1; V.push(r); }
  for (let sw = 0; sw < 60; sw++) { let off = 0; for (let i = 0; i < n; i++) for (let k = i + 1; k < n; k++) off += A[i][k] * A[i][k];
    if (off < 1e-20) break;
    for (let p = 0; p < n; p++) for (let q = p + 1; q < n; q++) { if (Math.abs(A[p][q]) < 1e-14) continue;
      const th = (A[q][q] - A[p][p]) / (2 * A[p][q]), t = (th >= 0 ? 1 : -1) / (Math.abs(th) + Math.sqrt(th * th + 1)), c = 1 / Math.sqrt(t * t + 1), s = t * c;
      for (let k = 0; k < n; k++) { const a = A[k][p], b = A[k][q]; A[k][p] = c * a - s * b; A[k][q] = s * a + c * b; }
      for (let k = 0; k < n; k++) { const a = A[p][k], b = A[q][k]; A[p][k] = c * a - s * b; A[q][k] = s * a + c * b; }
      for (let k = 0; k < n; k++) { const a = V[k][p], b = V[k][q]; V[k][p] = c * a - s * b; V[k][q] = s * a + c * b; } } }
  const idx = A.map((_, i) => i).sort((a, b) => A[b][b] - A[a][a]);
  return { values: idx.map((i) => A[i][i]), vectors: idx.map((i) => V.map((r) => r[i])) }; }
cov(V, F) { const P = V.length, m = F.length, C = [];
  for (let a = 0; a < P; a++) { C.push(new Array(P).fill(0)); }
  for (let a = 0; a < P; a++) for (let b = a; b < P; b++) { let s = 0; const va = V[a], vb = V[b]; for (const i of F) s += va[i] * vb[i]; C[a][b] = C[b][a] = s / (m - 1); }
  return C; }
pca(st, vis) {
  const F = st.fit === 'shown' ? this.R.map((_, i) => i).filter((i) => vis[i]) : this.R.map((_, i) => i);
  const key = st.feat.join('') + st.wt + (st.fit === 'shown' ? F.join(',') : 'all');
  if (this.cache.key === key) return this.cache.res;
  const N = this.R.length, act = this.Z.map((_, c) => c).filter((c) => st.feat[this.CG[c]]);
  const cols = [];
  for (const c of act) { const z = this.Z[c]; let m = 0; for (const i of F) m += z[i]; m /= F.length; let s = 0; for (const i of F) s += (z[i] - m) * (z[i] - m); s = Math.sqrt(s / (F.length - 1));
    if (s > 1e-9) cols.push({ c, m, s }); }
  const per = {}; cols.forEach((x) => { per[this.CG[x.c]] = (per[this.CG[x.c]] || 0) + 1; });
  const V = cols.map((x) => { const w = st.wt === 'group' ? 1 / Math.sqrt(per[this.CG[x.c]]) : 1, z = this.Z[x.c], v = new Array(N); for (let i = 0; i < N; i++) v[i] = (z[i] - x.m) / x.s * w; return v; });
  const P = V.length;
  let res;
  if (P < 2 || F.length < 5) res = { ok: false, P, F };
  else {
    const E = this.jacobi(this.cov(V, F)), tot = E.values.reduce((s, v) => s + Math.max(v, 0), 0);
    const K = Math.min(4, P), share = E.values.map((v) => Math.max(v, 0) / tot);
    const ip = cols.findIndex((x) => this.CN[x.c] === 'proof level'), iy = cols.findIndex((x) => this.CN[x.c] === 'surprise level');
    const U = [];
    for (let k = 0; k < K; k++) { let u = E.vectors[k].slice(); let ref = k === 0 && ip >= 0 ? ip : k === 1 && iy >= 0 ? iy : -1;
      if (ref < 0) { let b = 0; u.forEach((x, j) => { if (Math.abs(x) > Math.abs(u[b])) b = j; }); ref = b; }
      if (u[ref] < 0) u = u.map((x) => -x); U.push(u); }
    const S = this.R.map((_, i) => U.map((u) => { let s = 0; for (let j = 0; j < P; j++) s += V[j][i] * u[j]; return s; }));
    const corr = (a, b) => { let ma = 0, mb = 0; for (const i of F) { ma += a[i]; mb += b[i]; } ma /= F.length; mb /= F.length; let s = 0, sa = 0, sb = 0;
      for (const i of F) { s += (a[i] - ma) * (b[i] - mb); sa += (a[i] - ma) ** 2; sb += (b[i] - mb) ** 2; } return s / Math.sqrt(sa * sb || 1); };
    const load = U.map((_, k) => { const sc = S.map((s) => s[k]); return cols.map((x, j) => ({ name: this.CN[x.c], r: corr(V[j], sc) })); });
    // shuffled baseline: each feature group's columns permuted across rows together, 8 runs
    let seed = 12345; const rnd = () => (seed = (seed * 1103515245 + 12345) % 2147483648) / 2147483648;
    const base = new Array(8).fill(0), RUNS = 8;
    for (let t = 0; t < RUNS; t++) { const perm = {}; for (const g in per) { const p = F.slice(); for (let i = p.length - 1; i > 0; i--) { const r = Math.floor(rnd() * (i + 1)); const tmp = p[i]; p[i] = p[r]; p[r] = tmp; } perm[g] = p; }
      const Vs = cols.map((x, j) => { const v = new Array(N).fill(0), p = perm[this.CG[x.c]]; F.forEach((i, n) => { v[i] = V[j][p[n]]; }); return v; });
      const Es = this.jacobi(this.cov(Vs, F)), ts = Es.values.reduce((s, v) => s + Math.max(v, 0), 0);
      for (let k = 0; k < 8 && k < P; k++) base[k] += Math.max(Es.values[k], 0) / ts / RUNS; }
    res = { ok: true, P, F, share, S, load, base, V, K };
  }
  this.cache = { key, res }; return res; }
cat(i, col, lg) { const d = this.R[i];
  if (col === 'proof') return d[3]; if (col === 'surprise') return d[2]; if (col === 'close') return d[4]; if (col === 'group') return d[7];
  if (col === 'kind') return d[9]; if (col === 'area') return d[10]; if (col === 'field') return d[13]; if (col === 'whose') return d[6];
  if (col === 'order') return d[11] < 0 ? 'none' : d[11] <= 80 ? 'a' : d[11] <= 160 ? 'b' : d[11] <= 240 ? 'c' : d[11] <= 320 ? 'd' : 'e';
  if (col === 'link') return lg ? lg[i] : 0; return 0; }
pal(col) {
  const PCOL = { 1: '#bfdbfe', 2: '#93c5fd', 3: '#60a5fa', 4: '#2563eb', 5: '#1e3a8a', 6: '#0b0b0c' };
  const CAT = ['#c2410c', '#2563eb', '#be185d', '#6d28d9', '#15803d', '#a16207', '#0f766e', '#0b0b0c', '#8a8a90'];
  if (col === 'proof') return { title: 'COLOUR = PROOF LEVEL', keys: [1, 2, 3, 4, 5, 6], c: (k) => PCOL[k], n: (k) => this.PN[k] };
  if (col === 'surprise') { const S = ['#d4d4d8', '#fde68a', '#fcd34d', '#f59e0b', '#d97706', '#b45309', '#92400e', '#451a03']; return { title: 'COLOUR = SURPRISE', keys: [0, 1, 2, 3, 4, 5, 6, 7], c: (k) => S[k], n: (k) => this.YN[k] }; }
  if (col === 'close') { const C = { '-1': '#a1a1aa', 0: '#ccfbf1', 1: '#5eead4', 2: '#14b8a6', 3: '#0f766e', 5: '#e4e4e7' }; return { title: 'COLOUR = CLOSENESS TO KNOWN WORK', keys: [0, 1, 2, 3, 5, -1], c: (k) => C[k], n: (k) => this.XN[k] }; }
  const AP = ['#257de0', '#f47230', '#00b894', '#f2a600', '#ee7fac', '#008a17', '#6a4ce2'];
  if (col === 'group') return { title: 'COLOUR = GROUP', keys: [0, 1, 2, 3, 4, 5], c: (k) => AP[k], n: (k) => this.CLN[k] };
  if (col === 'field') return { title: 'COLOUR = MATHS FIELD', keys: [0, 1, 2, 3, 4, 5, 6], c: (k) => AP[k], n: (k) => this.FN[k] };
  if (col === 'kind') { const K = ['proved', 'lean', 'observed', 'restatement', 'negative', 'opinion', 'external']; return { title: 'COLOUR = KIND', keys: K, c: (k) => CAT[K.indexOf(k)], n: (k) => k }; }
  if (col === 'area') { const A = ['math', 'lean', 'explore', 'review', 'board', 'lit', 'paper', 'other', 'outside']; return { title: 'COLOUR = SOURCE FOLDER', keys: A, c: (k) => CAT[A.indexOf(k)], n: (k) => k }; }
  if (col === 'whose') { const C = ['#2563eb', '#93c5fd', '#c2410c', '#fdba74']; const NM = ['result of ours', 'record of ours', 'outside fact', 'outside example']; return { title: 'COLOUR = WHOSE', keys: [0, 1, 2, 3], c: (k) => C[k], n: (k) => NM[k] }; }
  if (col === 'order') { const C = { a: '#e0e7ff', b: '#a5b4fc', c: '#6366f1', d: '#4338ca', e: '#1e1b4b', none: '#d4d4d8' }; const NM = { a: 'F001–F080', b: 'F081–F160', c: 'F161–F240', d: 'F241–F320', e: 'F321 on', none: 'outside example' }; return { title: 'COLOUR = ORDER FOUND', keys: ['a', 'b', 'c', 'd', 'e', 'none'], c: (k) => C[k], n: (k) => NM[k] }; }
  const L = ['#c2410c', '#2563eb', '#be185d', '#6d28d9', '#15803d', '#a16207', '#0f766e']; return { title: 'COLOUR = LINK GROUP', keys: [], c: (k) => (k >= 0 && k < 7 ? L[k] : '#d4d4d8'), n: (k) => '' }; }
links(st, U, vis, rho) { // union-find on plot units; returns group index per row (by size, -1 = alone) and segments
  const N = this.R.length, par = this.R.map((_, i) => i), f = (i) => (par[i] === i ? i : (par[i] = f(par[i]))), seg = [];
  const idx = this.R.map((_, i) => i).filter((i) => vis[i]);
  if (rho > 0) for (let a = 0; a < idx.length; a++) for (let b = a + 1; b < idx.length; b++) { const i = idx[a], k = idx[b], dx = U[i][0] - U[k][0], dy = U[i][1] - U[k][1];
    if (dx * dx + dy * dy <= rho * rho) { par[f(i)] = f(k); if (seg.length < 3000) seg.push([i, k]); } }
  const m = {}; idx.forEach((i) => { (m[f(i)] = m[f(i)] || []).push(i); });
  const G = Object.values(m).sort((a, b) => b.length - a.length), gi = new Array(N).fill(-1);
  G.forEach((g, k) => { if (g.length > 1) g.forEach((i) => { gi[i] = k; }); });
  return { G, gi, seg, n: G.length }; }
renderVals() {
  const st = this.state, R = this.R, N = R.length, W = ${W}, H = ${H};
  const base = (d) => d[6] === 0 || (d[6] === 1 && st.rec) || (d[6] >= 2 && st.out);
  const hid = st.hid[st.col] || {};
  // visibility before the link-group colour (link groups depend on visibility)
  const vis0 = R.map((d, i) => base(d) && (st.col === 'link' || !hid[String(this.cat(i, st.col))]));
  const res = this.pca(st, vis0);
  const sel = st.hover >= 0 ? st.hover : st.pin;
  const set = (o) => () => this.setState(o);
  const btn = (on, label, go, tip) => ({ label, go, tip: tip || '', on: on ? 'true' : 'false', style: 'font-size: 12px; height: 26px; padding: 0 9px; border-radius: 3px; border: 0; ' + (on ? 'background: #0b0b0c; color: #ffffff;' : 'background: transparent; color: #0b0b0c;') });
  const nOn = st.feat.filter(Boolean).length;
  const feats = this.GL.map((g, k) => btn(st.feat[k], (st.feat[k] ? '✓ ' : '') + g, () => { const f = this.state.feat.slice(); f[k] = f[k] ? 0 : 1; if (f.some(Boolean)) this.setState({ feat: f, ax: 0, ay: 1, pin: -1, hover: -1 }); }, 'Use this feature group in the PCA'));
  const wts = [['group', 'Each group equal'], ['col', 'Each column equal']].map(([v, l]) => btn(st.wt === v, l, set({ wt: v }), v === 'group' ? 'Each feature group carries the same total weight' : 'Every column counts once, so groups with many columns (folder, kind, text) weigh more'));
  const fits = [['all', 'Fit on all ' + N + ' rows'], ['shown', 'Fit on the dots shown']].map(([v, l]) => btn(st.fit === v, l, set({ fit: v, ax: 0, ay: 1 }), v === 'shown' ? 'A separate PCA of only the dots now shown, with its own axes' : ''));
  const tg = [['rec', 'Our records, checks and opinions (' + this.NC[1] + ')'], ['out', 'Outside facts and examples (' + (this.NC[2] + this.NC[3]) + ')']].map(([k, l]) => btn(st[k], (st[k] ? '● ' : '○ ') + l, () => this.setState({ [k]: !this.state[k] })));
  const empty = { summary: 'Fewer than two feature columns are on: turn on another feature group.', featNote: '', pts: [], labels: [], hulls: [], aleg: [], aTitle: '', areaTogLabel: '', areaTogGo: () => {}, leg: [], scree: [], loadBlocks: [], axX: [], axY: [] };
  const sh = res.ok ? res.share : [];
  const K = res.ok ? res.K : 0;
  const axX = [0, 1, 2, 3].filter((k) => k < K).map((k) => btn(st.ax === k, 'PC' + (k + 1) + ' ' + (100 * sh[k]).toFixed(0) + '%', set({ ax: k, cx: 0, cy: 0, zoom: 1 })));
  const axY = [0, 1, 2, 3].filter((k) => k < K).map((k) => btn(st.ay === k, 'PC' + (k + 1) + ' ' + (100 * sh[k]).toFixed(0) + '%', set({ ay: k, cx: 0, cy: 0, zoom: 1 })));
  const cols = [['proof', 'Proof level'], ['surprise', 'Surprise'], ['close', 'Closeness'], ['group', 'Group'], ['field', 'Maths field'], ['kind', 'Kind'], ['area', 'Source folder'], ['whose', 'Ours / outside'], ['order', 'Order found'], ['link', 'Link groups']].map(([v, l]) => btn(st.col === v, l, set({ col: v })));
  const sizes = [['same', 'Same'], ['surprise', 'Surprise'], ['proof', 'Proof level'], ['close', 'Closeness'], ['len', 'Text length']].map(([v, l]) => btn(st.size === v, l, set({ size: v })));
  const areasL = [['none', 'None'], ['group', 'Groups'], ['field', 'Maths field'], ['colour', 'By colour']].map(([v, l]) => btn(st.areas === v, l, set(v === 'none' ? { areas: v } : { areas: v, areasLast: v }), v === 'field' ? 'One region per field of mathematics, tagged from the text and source file of each finding' : v === 'group' ? 'One region per k-means group' : ''));
  const labsL = [['head', 'Headlines'], ['group', 'Group names'], ['both', 'Both'], ['none', 'None']].map(([v, l]) => btn(st.labs === v, l, set({ labs: v })));
  const zoomL = [btn(false, '+', () => this.setState({ zoom: Math.min(8, this.state.zoom * 1.5) }), 'Zoom in'), btn(false, '−', () => this.setState({ zoom: Math.max(1, this.state.zoom / 1.5) }), 'Zoom out'),
    btn(false, 'Centre on selected', () => { const s = this.state.pin >= 0 ? this.state.pin : this.state.hover; if (s >= 0 && this._U) this.setState({ cx: this._U[s][0], cy: this._U[s][1] }); }, 'Bring the kept dot to the centre of the view'),
    btn(false, 'Reset view', set({ zoom: 1, cx: 0, cy: 0, K: 0 }))];
  const arrL = [btn(st.arrows, (st.arrows ? '✓ ' : '') + 'Loadings arrows', set({ arrows: !st.arrows }), 'Biplot: an arrow per feature, pointing where that feature grows')];
  const ctl = { feats, wts, fits, tg, axX, axY, cols, sizes, areasL, labsL, zoomL, arrL, resetAll: () => { this.cache = {}; this.setState(this.fresh()); },
    q: st.q, search: (e) => { const v = e && e.target ? e.target.value : ''; if (v !== this.state.q) this.setState({ q: v }); },
    kInt: Math.round(st.K * 10), kTxt: st.K.toFixed(1), setK: (e) => this.setState({ K: +e.target.value / 10 }),
    rInt: Math.round(st.rho * 100), rTxt: st.rho.toFixed(2), setR: (e) => this.setState({ rho: +e.target.value / 100 }),
    featNote: nOn < 8 ? (8 - nOn) + ' group' + (8 - nOn > 1 ? 's' : '') + ' off · ' + res.P + ' columns in the PCA' : res.P + ' columns in the PCA',
    leave: () => { this._drag = null; if (this.state.hover !== -1) this.setState({ hover: -1 }); },
    down: (e) => { this._drag = { x: e.clientX, y: e.clientY, cx: this.state.cx, cy: this.state.cy, sc: (e.currentTarget.getBoundingClientRect().width || W) / W, moved: false }; },
    move: (e) => { const d = this._drag; if (!d) return; const dx = (e.clientX - d.x) / d.sc, dy = (e.clientY - d.y) / d.sc; if (!d.moved && Math.hypot(dx, dy) < 4) return; d.moved = true; this._moved = true;
      const z = this.state.zoom; this.setState({ cx: d.cx - dx / ((W / 2 - 24) * z), cy: d.cy + dy / ((H / 2 - 24) * z), hover: -1 }); },
    up: () => { this._drag = null; setTimeout(() => { this._moved = false; }, 0); },
    cursor: this._drag && this._drag.moved ? 'grabbing' : 'grab' };
  if (!res.ok) return Object.assign({}, empty, ctl, { spark: '', sparkX: 0, sparkY: 0, rGroups: '', yPos: '', axNote: '', xNeg: '', xPos: '', yNeg: '', legTitle: '', viewNote: '', gridMinor: '', gridZero: '', links: '', arrows: '', nn: '', sel: {}, hasSel: false, noSel: true, qNote: '', hits: [] });
  const ax = Math.min(st.ax, K - 1), ay = Math.min(st.ay, K - 1), S = res.S;
  // normalised plot units from the dots shown (before the legend filter, so hiding a class does not rescale)
  const shownBase = R.map((d, i) => i).filter((i) => base(R[i]));
  const ext = (k) => { let lo = Infinity, hi = -Infinity; for (const i of shownBase) { lo = Math.min(lo, S[i][k]); hi = Math.max(hi, S[i][k]); } return [(lo + hi) / 2, Math.max((hi - lo) / 2 * 1.06, 1e-6)]; };
  const [mx, hx] = ext(ax), [my, hy] = ext(ay);
  const U = S.map((s) => [(s[ax] - mx) / hx, (s[ay] - my) / hy]); this._U = U;
  const Kc = st.K, z = st.zoom, RX = W / 2 - 24, RY = H / 2 - 24;
  const warp = (u, v) => { let a = (u - st.cx) * z, b = (v - st.cy) * z; let f = 1; if (Kc > 0) { const r = Math.hypot(a, b); if (r > 1e-9) { const r2 = Math.tanh(Kc * r) / Math.tanh(Kc); f = r2 / r; a *= f; b *= f; } } return [a, b]; };
  const toPx = (u, v) => { const w = warp(u, v); return [W / 2 + w[0] * RX, H / 2 - w[1] * RY, Math.hypot(w[0], w[1])]; };
  const PX = U.map((u) => toPx(u[0], u[1]));
  // link groups
  const lk = this.links(st, U, vis0, st.rho);
  if (st.col === 'link') { /* legend chips for link groups are informative only */ }
  const pal = this.pal(st.col);
  const vis = R.map((d, i) => vis0[i] && (st.col !== 'link' || true));
  const colOf = (i) => st.col === 'link' ? pal.c(lk.gi[i]) : pal.c(this.cat(i, st.col));
  // search
  const q = st.q.trim().toLowerCase(), hit = R.map((d) => !!q && (d[0].toLowerCase() === q || d[0].toLowerCase().startsWith(q) || d[1].toLowerCase().includes(q) || (d[8] || '').toLowerCase().includes(q)));
  const nHit = R.filter((d, i) => hit[i] && vis[i]).length;
  // closest finding in the chosen (weighted) features
  let nnI = -1, nnD = 0;
  if (sel >= 0) { const V = res.V; let best = Infinity; for (let i = 0; i < N; i++) { if (i === sel) continue; let s = 0; for (let j = 0; j < V.length; j++) { const t = V[j][i] - V[j][sel]; s += t * t; } if (s < best) { best = s; nnI = i; } } nnD = Math.sqrt(best); }
  // dots
  const sizeOf = (d) => st.size === 'surprise' ? 5 + 1.6 * d[2] : st.size === 'proof' ? 4 + 2 * d[3] : st.size === 'close' ? (d[4] >= 0 && d[4] <= 3 ? 6 + 2.5 * d[4] : 6) : st.size === 'len' ? 5 + 9 * Math.sqrt(Math.min(d[12], 600) / 600) : (d[6] === 1 ? 8 : 9);
  const pts = R.map((d, i) => { const on = i === sel || (i === nnI && sel >= 0), head = !!d[8], p = PX[i], show = vis[i] && p[0] > -20 && p[0] < W + 20 && p[1] > -20 && p[1] < H + 20;
    const cf = Kc > 0 ? Math.max(0.35, 1 - 0.55 * Math.min(1, p[2]) ** 2) : 1;
    let sz = (head ? Math.max(12, sizeOf(d) + 2) : sizeOf(d)) * cf * Math.sqrt(Math.min(z, 3)); if (on) sz *= 1.6; sz = Math.max(3, sz);
    const c = colOf(i); let shape;
    if (d[6] >= 2) shape = 'transform: rotate(45deg); background: ' + c + '; border: 1.5px dashed #c2410c; border-radius: 1px;';
    else if (d[6] === 1) shape = 'border-radius: 50%; background: #ffffff; border: 2px solid ' + c + ';';
    else shape = 'border-radius: 50%; background: ' + c + '; border: 1px solid ' + (c === '#0b0b0c' ? '#0b0b0c' : '#1e3a8a') + ';' + (head ? ' box-shadow: 0 0 0 2px #ffffff, 0 0 0 3.5px #0b0b0c;' : '');
    if (hit[i]) shape += ' outline: 2px solid #9a3412; outline-offset: 2px;';
    const op = !show ? 0 : q && !hit[i] ? 0.18 : 1;
    return { enter: () => { if (!this._drag && this.state.hover !== i) this.setState({ hover: i }); }, pick: () => { if (this._moved) return; this.setState({ pin: this.state.pin === i ? -1 : i, hover: i }); },
      title: d[0] + (d[8] ? ' · ' + d[8] : '') + ' · ' + this.PN[d[3]],
      style: 'position: absolute; box-sizing: border-box; left: ' + (p[0] - sz / 2).toFixed(1) + 'px; top: ' + (p[1] - sz / 2).toFixed(1) + 'px; width: ' + sz.toFixed(1) + 'px; height: ' + sz.toFixed(1) + 'px; cursor: pointer; ' + shape + ' opacity: ' + op + ';' + (show ? '' : ' pointer-events: none; visibility: hidden;') + ' z-index: ' + (on ? 6 : hit[i] ? 5 : head ? 4 : 1 + d[3] / 10) + ';' }; });
  // grid: integer score lines (flat only) and the zero lines (curved with the lens)
  const pathPts = (fn) => { let s = ''; for (let t = 0; t <= 60; t++) { const p = fn(-3 + 6 * t / 60); s += (t ? 'L' : 'M') + p[0].toFixed(1) + ' ' + p[1].toFixed(1); } return s; };
  let gridMinor = '', gridZero = '';
  const sx = (v) => (v - mx) / hx, sy = (v) => (v - my) / hy;
  for (let v = Math.ceil(mx - 3 * hx); v <= mx + 3 * hx; v++) { const u = sx(v); const pth = pathPts((t) => toPx(u, t)); if (v === 0) gridZero += pth; else if (Kc === 0 || Math.abs(v) <= 6) gridMinor += pth; }
  for (let v = Math.ceil(my - 3 * hy); v <= my + 3 * hy; v++) { const u = sy(v); const pth = pathPts((t) => toPx(t, u)); if (v === 0) gridZero += pth; else gridMinor += pth; }
  // links
  let links = ''; for (const [a, b] of lk.seg) { const p = PX[a], r = PX[b]; links += 'M' + p[0].toFixed(1) + ' ' + p[1].toFixed(1) + 'L' + r[0].toFixed(1) + ' ' + r[1].toFixed(1); }
  // spark: number of groups as the radius grows
  const sk = this.cache.spark && this.cache.spark.key === this.cache.key + ax + ay + vis0.join('') ? this.cache.spark : null;
  let sp = sk ? sk.v : null;
  if (!sp) { sp = []; for (let t = 0; t <= 30; t += 2) sp.push([t / 100, this.links(st, U, vis0, t / 100).n]); this.cache.spark = { key: this.cache.key + ax + ay + vis0.join(''), v: sp }; }
  const nMax = Math.max(1, sp[0][1]), sX = (r) => 2 + r / 0.3 * 116, sY = (n) => 25 - (n - 1) / Math.max(1, nMax - 1) * 22;
  const spark = sp.map(([r, n], k) => (k ? 'L' : 'M') + sX(r).toFixed(1) + ' ' + sY(n).toFixed(1)).join('');
  // loadings arrows (biplot)
  let arrows = ''; const labels = [];
  const boxes = [], fits2 = (b) => b[0] > 2 && b[2] < W - 2 && b[1] > 2 && b[3] < H - 2 && boxes.every((o) => b[0] > o[2] || b[2] < o[0] || b[1] > o[3] || b[3] < o[1]);
  const lab = (x, y, text, anchor, sty) => { const tw = text.length * 6.4 + 8, b = anchor === 'end' ? [x - tw, y - 9, x, y + 9] : anchor === 'mid' ? [x - tw / 2, y - 9, x + tw / 2, y + 9] : [x, y - 9, x + tw, y + 9];
    if (!fits2(b)) return false; boxes.push(b); labels.push({ text, style: 'position: absolute; left: ' + b[0].toFixed(1) + 'px; top: ' + b[1].toFixed(1) + 'px; width: ' + tw.toFixed(0) + 'px; text-align: ' + (anchor === 'end' ? 'right' : anchor === 'mid' ? 'center' : 'left') + '; white-space: nowrap; font-size: 12px; line-height: 18px; pointer-events: none; z-index: 7; text-shadow: 0 0 3px #fff, 0 0 3px #fff, 0 0 4px #fff, 0 0 6px #fff; ' + sty }); return true; };
  if (st.arrows) { let o0 = toPx(sx(0), sy(0)); const L = 170; if (o0[0] < 60 || o0[0] > W - 60 || o0[1] < 60 || o0[1] > H - 60) o0 = [W / 2, H / 2]; const la = res.load[ax], lb = res.load[ay];
    const top = la.map((l, j) => ({ name: l.name, a: l.r, b: lb[j].r })).sort((p, q) => Math.hypot(q.a, q.b) - Math.hypot(p.a, p.b)).slice(0, 7);
    for (const t of top) { const ex = o0[0] + t.a * L, ey = o0[1] - t.b * L, ang = Math.atan2(ey - o0[1], ex - o0[0]);
      arrows += 'M' + o0[0].toFixed(1) + ' ' + o0[1].toFixed(1) + 'L' + ex.toFixed(1) + ' ' + ey.toFixed(1);
      for (const s of [-1, 1]) arrows += 'M' + ex.toFixed(1) + ' ' + ey.toFixed(1) + 'L' + (ex - 8 * Math.cos(ang + s * 0.45)).toFixed(1) + ' ' + (ey - 8 * Math.sin(ang + s * 0.45)).toFixed(1);
      const nm = t.name.length > 30 ? t.name.slice(0, 29) + '…' : t.name;
      lab(ex + (t.a >= 0 ? 6 : -6), ey + (t.b >= 0 ? -6 : 8), nm, t.a >= 0 ? 'start' : 'end', 'color: #9a3412; font-weight: 600;'); } }
  // closest-finding line
  let nn = ''; if (sel >= 0 && nnI >= 0 && vis[sel] && vis[nnI]) nn = 'M' + PX[sel][0].toFixed(1) + ' ' + PX[sel][1].toFixed(1) + 'L' + PX[nnI][0].toFixed(1) + ' ' + PX[nnI][1].toFixed(1);
  // areas: one soft region per group / maths field / colour class (core 85% of its shown dots, 75% for maths fields, padded, smoothed)
  const hulls = [], areaLabs = [], aleg = [], amode = st.areas;
  const apal = amode === 'group' ? this.pal('group') : amode === 'field' ? this.pal('field') : pal, ahid = st.ahid[amode] || {};
  const keyOf = (i) => amode === 'group' ? R[i][7] : amode === 'field' ? R[i][13] : st.col === 'link' ? lk.gi[i] : this.cat(i, st.col);
  if (amode !== 'none') { const A = {};
    R.forEach((d, i) => { if (!vis[i] || pts[i].style.indexOf('visibility: hidden') >= 0) return; const k = keyOf(i); if (st.col === 'link' && amode === 'colour' && (k < 0 || k > 6)) return; (A[k] = A[k] || []).push(i); });
    const cr = (o, a, b) => (a[0] - o[0]) * (b[1] - o[1]) - (a[1] - o[1]) * (b[0] - o[0]);
    for (const k in A) { const m = A[k]; if (m.length < 3 || ahid[String(k)]) continue;
      const med = (a) => { const t = a.slice().sort((x, y) => x - y); return t[t.length >> 1]; };
      const cx = med(m.map((i) => PX[i][0])), cy = med(m.map((i) => PX[i][1]));
      let core = m; if (m.length >= 8) core = m.map((i) => [Math.hypot(PX[i][0] - cx, PX[i][1] - cy), i]).sort((a, b) => a[0] - b[0]).slice(0, Math.ceil(m.length * (amode === 'field' ? 0.75 : 0.85))).map((t) => t[1]);
      const pp = []; for (const i of core) for (let a = 0; a < 10; a++) pp.push([PX[i][0] + 14 * Math.cos(a * Math.PI / 5), PX[i][1] + 14 * Math.sin(a * Math.PI / 5)]);
      pp.sort((p, q) => p[0] - q[0] || p[1] - q[1]); const lo = [], up = [];
      for (const p of pp) { while (lo.length > 1 && cr(lo[lo.length - 2], lo[lo.length - 1], p) <= 0) lo.pop(); lo.push(p); }
      for (const p of pp.reverse()) { while (up.length > 1 && cr(up[up.length - 2], up[up.length - 1], p) <= 0) up.pop(); up.push(p); }
      const h = lo.slice(0, -1).concat(up.slice(0, -1)), n = h.length; if (n < 3) continue;
      const mid = (p, q) => ((p[0] + q[0]) / 2).toFixed(1) + ' ' + ((p[1] + q[1]) / 2).toFixed(1);
      let dP = 'M' + mid(h[n - 1], h[0]);
      for (let t = 0; t < n; t++) dP += 'Q' + h[t][0].toFixed(1) + ' ' + h[t][1].toFixed(1) + ' ' + mid(h[t], h[(t + 1) % n]);
      const c = amode === 'colour' && st.col === 'link' ? pal.c(+k) : apal.c(isNaN(+k) ? k : +k);
      hulls.push({ d: dP + 'Z', c });
      if (amode !== 'colour') { const top = Math.min(...h.map((p) => p[1])), bot = Math.max(...h.map((p) => p[1])), mx2 = core.reduce((a, i) => a + PX[i][0], 0) / core.length, my2 = core.reduce((a, i) => a + PX[i][1], 0) / core.length;
        areaLabs.push({ name: apal.n(+k), c, cand: [[mx2, top - 11], [mx2, top + 14], [mx2, my2], [mx2, my2 - 26], [mx2, my2 + 26], [mx2, bot - 14], [mx2, bot + 11], [mx2 - 70, my2 - 40], [mx2 + 70, my2 - 40], [mx2 - 70, my2 + 40], [mx2 + 70, my2 + 40], [Math.max(...h.map((p) => p[0])), top - 11, 'end'], [Math.max(...h.map((p) => p[0])), bot + 11, 'end'], [Math.min(...h.map((p) => p[0])), bot + 11, 'start'], [Math.min(...h.map((p) => p[0])), top - 11, 'start']] }); } } }
  if (amode === 'group' || amode === 'field') aleg.push(...apal.keys.map((k) => { const nk = R.filter((d, i) => vis[i] && String(keyOf(i)) === String(k)).length, off = !!ahid[String(k)], c = apal.c(k);
    return { n: nk, label: apal.n(k) + ' ' + nk, on: off ? 'false' : 'true', go: () => { const h = Object.assign({}, this.state.ahid), cc = Object.assign({}, h[this.state.areas] || {}); cc[String(k)] = !cc[String(k)]; h[this.state.areas] = cc; this.setState({ ahid: h }); },
      sw: 'display: inline-block; width: 14px; height: 10px; border-radius: 3px; box-sizing: border-box; background: ' + c + '26; border: 1.5px solid ' + c + ';',
      style: 'display: inline-flex; align-items: center; gap: 5px; font-size: 12px; height: 24px; padding: 0 8px; border: 1px solid #e6e6e8; border-radius: 12px; background: #ffffff; color: #0b0b0c;' + (off ? ' opacity: 0.35; text-decoration: line-through;' : '') }; }).filter((g) => g.n > 0 || g.on === 'false'));
  const aTitle = amode === 'none' ? 'AREAS OFF' : amode === 'group' ? 'AREAS = GROUPS' : amode === 'field' ? 'AREAS = MATHS FIELD' : 'AREAS = COLOUR CLASSES (as the colour legend)';
  const areaTogLabel = amode === 'none' ? 'Show areas' : 'Hide areas', areaTogGo = () => this.setState(this.state.areas === 'none' ? { areas: this.state.areasLast || 'group' } : { areas: 'none' });
  // labels: selected dot, headlines, group names
  if (sel >= 0 && vis[sel]) { const p = PX[sel], r = p[0] < W * 0.62; lab(p[0] + (r ? 12 : -12), p[1], R[sel][0] + (R[sel][8] ? ' · ' + R[sel][8] : ''), r ? 'start' : 'end', 'color: #0b0b0c; font-weight: 600; font-size: 13px;'); }
  for (const a of areaLabs) for (const [x0, y0, an] of a.cand) { const tw = a.name.length * 6.4 + 8, x = an === 'end' ? Math.min(x0, W - 4) : an === 'start' ? Math.max(x0, 4) : Math.min(Math.max(x0, tw / 2 + 4), W - tw / 2 - 4), y = Math.min(Math.max(y0, 12), H - 12); if (lab(x, y, a.name, an || 'mid', 'color: #0b0b0c; font-weight: 600; font-size: 12px; text-align: left; border-left: 3px solid ' + a.c + '; padding-left: 4px; background: rgba(255,255,255,0.72); border-radius: 2px;')) break; }
  if (st.labs === 'head' || st.labs === 'both') R.forEach((d, i) => { if (!d[8] || !vis[i] || i === sel) return; const p = PX[i]; if (p[0] < 0 || p[0] > W || p[1] < 0 || p[1] > H) return; const t = d[8] + ' ' + d[0];
    for (const [dx, dy, an] of [[10, -10, 'start'], [-10, -10, 'end'], [10, 10, 'start'], [-10, 10, 'end'], [12, -28, 'start'], [-12, -28, 'end'], [12, 28, 'start'], [-12, 28, 'end'], [14, -46, 'start'], [-14, 46, 'end']]) if (lab(p[0] + dx, p[1] + dy, t, an, 'color: #0b0b0c; font-weight: 600;')) break; });
  if ((st.labs === 'group' || st.labs === 'both') && st.areas !== 'group') for (let k = 0; k < 6; k++) { const m = R.map((d, i) => i).filter((i) => vis[i] && R[i][7] === k); if (m.length < 3) continue;
    const x = m.reduce((s, i) => s + PX[i][0], 0) / m.length, y = m.reduce((s, i) => s + PX[i][1], 0) / m.length;
    lab(x, y, this.CLN[k], 'mid', 'color: #4b4b4f; font-weight: 600;') || lab(x, y - 30, this.CLN[k], 'mid', 'color: #4b4b4f; font-weight: 600;') || lab(x, y + 30, this.CLN[k], 'mid', 'color: #4b4b4f; font-weight: 600;'); }
  // legend chips (click hides a class)
  let leg;
  if (st.col === 'link') { const big = lk.G.filter((g) => g.length > 1);
    leg = big.slice(0, 5).map((g, k) => ({ label: g.length + ' · ' + R[g[0]][0] + ' …', on: 'true', go: () => {}, sw: 'display: inline-block; width: 9px; height: 9px; border-radius: 50%; background: ' + pal.c(k) + ';', style: 'display: inline-flex; align-items: center; gap: 5px; font-size: 12px; height: 24px; padding: 0 8px; border: 1px solid #e6e6e8; border-radius: 12px; background: #ffffff; color: #4b4b4f;' }));
    leg.unshift({ label: st.rho > 0 ? lk.n + ' groups, ' + (lk.n - big.length) + ' alone' : 'Raise the link radius to form groups', on: 'true', go: () => {}, sw: 'display: none;', style: 'font-size: 12px; height: 24px; padding: 0 4px; border: 0; background: transparent; color: #4b4b4f;' }); }
  else leg = pal.keys.map((k) => { const n = R.filter((d, i) => base(d) && String(this.cat(i, st.col)) === String(k)).length, off = !!hid[String(k)];
    return { label: pal.n(k) + ' ' + n, on: off ? 'false' : 'true', go: () => { const h = Object.assign({}, this.state.hid), c = Object.assign({}, h[this.state.col] || {}); c[String(k)] = !c[String(k)]; h[this.state.col] = c; this.setState({ hid: h }); },
      sw: 'display: inline-block; width: 9px; height: 9px; border-radius: 50%; border: 1px solid #cfcfd3; background: ' + pal.c(k) + ';', style: 'display: inline-flex; align-items: center; gap: 5px; font-size: 12px; height: 24px; padding: 0 8px; border: 1px solid #e6e6e8; border-radius: 12px; background: #ffffff; color: #0b0b0c;' + (off ? ' opacity: 0.35; text-decoration: line-through;' : '') }; }).filter((g) => !/ 0$/.test(g.label) || g.on === 'false');
  // scree and loadings
  const mxS = Math.max(...sh.slice(0, 8), ...res.base.slice(0, 8), 0.01);
  const scree = sh.slice(0, 8).map((s, k) => ({ pc: 'PC' + (k + 1), txt: (100 * s).toFixed(0) + '%', bar: 'width: 70%; height: ' + (s / mxS * 54).toFixed(1) + 'px; background: ' + (k === ax || k === ay ? '#0b0b0c' : '#cfcfd3') + ';',
    base: 'position: absolute; left: 8%; right: 8%; height: 0; border-top: 2px solid #c2410c; bottom: ' + (res.base[k] / mxS * 54).toFixed(1) + 'px;' }));
  const isDef = st.feat.every(Boolean) && st.wt === 'group' && st.fit === 'all';
  const name = (k, sgn) => { const L = res.load[k].slice().sort((a, b) => sgn * (b.r - a.r)).filter((l) => sgn * l.r > 0.2).slice(0, 2).map((l) => l.name.length > 28 ? l.name.slice(0, 27) + '…' : l.name); return L.length ? L.join(', ') : 'no strong feature'; };
  const DEF = { 0: ['← looser: opinions, records, outside facts', 'more formal and more surprising →'], 1: ['↓ earlier: liar logic and the literature', '↑ later: our Dimitrov-constant work'] };
  const xNeg = isDef && DEF[ax] ? DEF[ax][0] : '← PC' + (ax + 1) + ' −: ' + name(ax, -1), xPos = isDef && DEF[ax] ? DEF[ax][1] : 'PC' + (ax + 1) + ' +: ' + name(ax, 1) + ' →';
  const yPos = isDef && DEF[ay] ? DEF[ay][1] : '↑ PC' + (ay + 1) + ' +: ' + name(ay, 1), yNeg = isDef && DEF[ay] ? DEF[ay][0] : '↓ PC' + (ay + 1) + ' −: ' + name(ay, -1);
  const loadBlocks = [[ax, 'X'], [ay, 'Y']].filter((t, k) => k === 0 || ay !== ax).map(([k, w]) => ({ title: 'PC' + (k + 1) + ' (' + w + ') · ' + (100 * sh[k]).toFixed(1) + '% of the variation',
    rows: res.load[k].slice().sort((a, b) => Math.abs(b.r) - Math.abs(a.r)).slice(0, 5).map((l) => ({ name: l.name, txt: (l.r >= 0 ? '+' : '−') + Math.abs(l.r).toFixed(2),
      bar: 'position: absolute; top: 0; bottom: 0; ' + (l.r >= 0 ? 'left: 50%; background: #2563eb;' : 'right: 50%; background: #c2410c;') + ' width: ' + (Math.abs(l.r) * 50).toFixed(1) + '%;' })) }));
  const nShown = R.filter((d, i) => vis[i]).length;
  const summary = 'PC1 explains ' + (100 * sh[0]).toFixed(1) + '% of the variation, PC2 ' + (100 * sh[1]).toFixed(1) + '% (shuffled baseline ' + (100 * res.base[0]).toFixed(1) + '% and ' + (100 * res.base[1]).toFixed(1) + '%) · ' + (isDef ? 'all 8 feature groups, each weighted equally, fitted on all ' + N + ' rows' : res.P + ' feature columns' + (st.wt === 'col' ? ', each column equal' : ', each group equal') + (st.fit === 'shown' ? ', fitted on the ' + res.F.length + ' dots shown' : ', fitted on all rows')) + ' · ' + nShown + ' of ' + N + ' dots shown';
  let s = null;
  if (sel >= 0) { const d = R[sel];
    s = { id: d[0], head: d[8], isHead: !!d[8], text: d[1], y: this.YN[d[2]], p: this.PN[d[3]], x: this.XN[d[4]],
      who: d[6] === 3 ? 'outside example, not ours (shown in the grid for scale)' : d[6] === 2 ? 'outside fact, not ours' : d[6] === 1 ? 'ours: a record, check or opinion (not a result)' : 'ours: a result',
      cl: this.CLN[d[7]], fld: this.FN[d[13]], src: d[5], pos: S[sel].map((v, k) => 'PC' + (k + 1) + ' ' + (v >= 0 ? '+' : '−') + Math.abs(v).toFixed(2)).join('  ') + ' · kind: ' + d[9],
      nnId: nnI >= 0 ? R[nnI][0] : '', nnTxt: nnI >= 0 ? 'distance ' + nnD.toFixed(2) + (vis[nnI] ? ' (dashed line)' : ' (hidden now)') + ' · ' + R[nnI][1].slice(0, 60) + '…' : '',
      goNn: () => { if (nnI >= 0) this.setState({ pin: nnI, hover: -1 }); },
      pin: st.pin === sel ? 'kept · click again to let go' : 'click to keep',
      tStyle: 'font-size: 14px; line-height: 20px; ' + (d[6] >= 2 ? 'font-style: italic; color: #7c2d12;' : 'color: #0b0b0c;') }; }
  const hits = q ? R.map((d, i) => i).filter((i) => hit[i] && vis[i]).slice(0, 6).map((i) => ({ id: R[i][0], go: () => this.setState({ pin: i, hover: -1 }) })) : [];
  return Object.assign(ctl, { summary, pts, labels, hulls, aleg, aTitle, areaTogLabel, areaTogGo, leg, legTitle: pal.title, scree, loadBlocks, gridMinor, gridZero, links, arrows, nn, spark,
    sparkX: sX(st.rho).toFixed(1), sparkY: sY(this.links(st, U, vis0, st.rho).n).toFixed(1), rGroups: st.rho > 0 ? lk.n + ' groups' : 'off',
    yPos, yNeg, xNeg, xPos, axNote: 'PC' + (ay + 1) + ' up · PC' + (ax + 1) + ' across · units: standard deviations',
    viewNote: (z > 1 ? 'zoom ×' + z.toFixed(1) + ' · ' : '') + (Kc > 0 ? 'curvature ' + Kc.toFixed(1) + ' · ' : '') + (st.cx || st.cy ? 'moved · Reset view to return' : ''),
    qNote: q ? nHit + ' match' + (nHit === 1 ? '' : 'es') + ' shown' : '', hits, sel: s || {}, hasSel: !!s, noSel: !s });
}
}
</script>
</body>
</html>
`;
fs.writeFileSync(path.join(OUT, "FindingsPCA.dc.html"), html);
console.log("wrote FindingsPCA.dc.html", html.length, "bytes, FH", FH);
