// Builds version 2 of "Prompts on a hyperbolic disk": out/HyperTopicsV2.dc.html (+ data hyper-topics-v2.json).
// Reads: ../prompts-raw-v2.json, labels-v2.js, emb.json, model.json, names.js. The notes frame is build-notes-v2.js.
// Usage: node build-v2.js
const fs = require("fs"), path = require("path");
const { L, LINKS } = require("./labels-v2.js");
const P = require("../prompts-raw-v2.json").prompts, E = require("./emb.json"), M = require("./model.json"), NM = require("./names.js");
const vil = (iso, o) => new Intl.DateTimeFormat("en-GB", Object.assign({ timeZone: "Europe/Vilnius" }, o)).format(new Date(iso));
const NOWISO = new Date().toISOString(); const NOW = vil(NOWISO, { hour: "2-digit", minute: "2-digit" }), TODAY = vil(NOWISO, { day: "numeric", month: "short" });
const TOPICS = [
  { key: "godel", name: "Gödel mathematics", color: "#0b0b0c" }, { key: "hunt", name: "Hunt for a result", color: "#2563eb" },
  { key: "board", name: "Progress board", color: "#15803d" }, { key: "show", name: "Decks, post, paper", color: "#db2777" }, { key: "team", name: "Running the team", color: "#6d28d9" }];
const tIx = Object.fromEntries(TOPICS.map((t, i) => [t.key, i]));
// guard: names were written for this clustering
const sizes = []; M.lab.forEach((c) => (sizes[c] = (sizes[c] || 0) + 1));
if (sizes.length !== NM.groups.length || NM.groups.some((g, c) => g.expect !== sizes[c])) throw new Error("clusters changed: sizes " + sizes + " — re-read the members and update names.js");
NM.groups.forEach((g, c) => { if (!g.subs) return; for (const s in g.subs) { const k = M.lab.filter((l, i) => l === c && M.sub[i] === +s).length; if (k !== g.subs[s].expect) throw new Error("sub-group changed in cluster " + c); } });
const rows = E.ids.map((id, r) => {
  const p = P[id], [topic, label, lk] = L[id];
  const text0 = p.text.replace(/^\[pasted\] /, "(pasted) ").replace(/^Spoken on a voice call, by a caller who may not know of the latest messages above:\s*/, "(voice call) ");
  const kind = p.started.length ? "A" : /\?/.test(p.text) ? "Q" : "D";
  const text = text0.length > 300 ? text0.slice(0, 297).replace(/\s+\S*$/, "") + " …" : text0;
  return { n: r + 1, idx: id, iso: p.iso, time: vil(p.iso, { hour: "2-digit", minute: "2-digit" }), day: vil(p.iso, { day: "numeric", month: "short" }), kind, topic, label, img: !!p.img, text,
    started: p.started, link: lk ? LINKS[lk] : "", y: M.Y[r], cluster: M.lab[r], sub: M.sub[r] };
});
// hyperbolic strengths: the 85th percentile of |w| over all 20 two-axis views lands at hyperbolic distance 1.3 / 2.0 / 2.6 from the centre (V1 used 2.6)
const radii = []; for (let a = 0; a < 5; a++) for (let b = 0; b < 5; b++) if (a !== b) for (const r of rows) radii.push(Math.hypot(r.y[a], r.y[b]));
radii.sort((x, y) => x - y); const p85 = radii[Math.floor(0.85 * radii.length)];
const STRENGTH = [{ name: "Mild", dist: 1.3 }, { name: "Medium", dist: 2.0 }, { name: "Strong", dist: 2.6 }].map((s) => ({ ...s, S: +(s.dist / p85).toFixed(6) }));
const GROUPS = NM.groups.map((g, c) => ({ name: g.name, color: g.color, count: sizes[c], subs: g.subs ? Object.keys(g.subs).map((s) => ({ s: +s, name: g.subs[s].name, count: g.subs[s].expect })) : [] }));
const AXES = NM.axes.map((a, k) => ({ ...a, eta: M.eta[k], share: M.shares[k] }));
const kinds = { Q: 0, D: 0, A: 0 }; rows.forEach((r) => kinds[r.kind]++);
const tcount = TOPICS.map((t) => rows.filter((r) => r.topic === t.key).length);
const first = rows[0], last = rows[rows.length - 1];
const stats = { built: NOW + " " + TODAY, n: rows.length, first: first.time + " " + first.day, last: last.time + " " + last.day, lastIso: last.iso, p85, STRENGTH, kinds, tcount, sizes,
  clK: M.clK, shares: M.shares, share5: M.share5, shares10: M.shares10, eta: M.eta, sil5: M.sil5, pairSil: M.pairSil, subInfo: M.subInfo, clSil: M.clSil };
fs.writeFileSync(path.join(__dirname, "stats-v2.json"), JSON.stringify(stats, null, 1));
fs.writeFileSync(path.join(__dirname, "hyper-topics-v2.json"), JSON.stringify({ about: "Every prompt the user typed to the executive orchestrator, with its place on the five discriminant axes of V2, its cluster and sub-group. See board/HYPERBOLIC-V2-CHECK.md and the notes frame.", built: stats.built, groups: GROUPS, axes: AXES, topics: TOPICS, strengths: STRENGTH, rows }, null, 1));

const json = (o) => JSON.stringify(o).replace(/</g, "\\u003c").replace(/>/g, "\\u003e");
const esc = (s) => String(s).replace(/&/g, "&amp;").replace(/</g, "&lt;").replace(/>/g, "&gt;");
const DATA = rows.map((r) => [r.n, r.time + (r.day !== first.day ? " · " + r.day : ""), r.kind, tIx[r.topic], r.label, r.text, r.started.slice(0, 6).join(" · ") + (r.started.length > 6 ? " · +" + (r.started.length - 6) + " more" : ""), r.link, r.y.map((x) => +x.toFixed(4)), r.img ? 1 : 0, r.cluster, r.sub]);
const mono = "font-family: 'Geist Mono', ui-monospace, monospace; font-variant-numeric: tabular-nums";
const cap = "font-size: 11px; line-height: 14px; font-weight: 600; letter-spacing: 0.06em; color: #4b4b4f";
const DSZ = 720, R = 356; // disk window and disk radius in px
const shapes = `<span style="display: flex; gap: 5px; align-items: center"><span style="display: block; width: 9px; height: 9px; border-radius: 50%; background: #4b4b4f"></span>asked</span><span style="display: flex; gap: 5px; align-items: center"><span style="display: block; width: 9px; height: 9px; background: #4b4b4f"></span>decided</span><span style="display: flex; gap: 5px; align-items: center"><span style="display: block; width: 10px; height: 9px; background: #4b4b4f; clip-path: polygon(50% 0, 100% 100%, 0 100%)"></span>started a task</span>`;
const seg = (list, label, key) => `<div data-tut="${key}" style="display: flex; align-items: center; gap: 8px"><span style="${cap}; width: 64px">${label}</span><div style="display: flex; gap: 3px; background: #fafafa; border: 1px solid #e6e6e8; border-radius: 9px; padding: 3px; flex-wrap: wrap">${list}</div></div>`;
const btn = (h) => `<div onClick="{{${h}.pick}}" class="h2-btn" data-k="{{${h}.k}}" tabindex="0" role="button" style="{{${h}.style}}">{{${h}.label}}</div>`;

const html = `<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<title>Prompts on a hyperbolic disk, V2</title>
<script src="./support.js"></script>
</head>
<body>
<x-dc>
<!--ds:lima-mc-1--><helmet>
<link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Geist:wght@400;500;600;700&amp;family=Geist+Mono:wght@400;500;600&amp;display=swap">
<style>
body{margin:0}
.h2-btn:hover{background:#ffffff !important; color:#0b0b0c !important}
.h2-btn:focus-visible{outline:2px solid #0b0b0c;outline-offset:2px}
.h2-row:hover{background:#fafafa}
</style>
</helmet>
<div data-tut-root="1" style="position: relative; width: 100%; height: 1184px; box-sizing: border-box; padding: 28px 40px; background: #ffffff; font-family: Geist, 'Helvetica Neue', system-ui, sans-serif; color: #0b0b0c; display: flex; flex-direction: column; gap: 14px; overflow: hidden">
<!--stamp--><div style="font-size: 12px; line-height: 16px; color: #4b4b4f; border-bottom: 1px solid #e6e6e8; padding-bottom: 8px">Updated ${NOW} Vilnius time, ${TODAY} · from all ${rows.length} prompts you typed to the orchestrator, ${stats.first} to ${stats.last} · data <span style="${mono}">board/hyper/v2/hyper-topics-v2.json</span> · check <span style="${mono}">board/HYPERBOLIC-V2-CHECK.md</span> · <b style="color: #0b0b0c">notes ▶</b></div><!--/stamp-->
<div style="display: flex; justify-content: space-between; align-items: flex-end; gap: 16px"><div style="display: flex; flex-direction: column; gap: 4px"><span style="${cap}">YOUR PROMPTS · GROUPS FOUND IN FIVE DIMENSIONS · HYPERBOLIC DISK · V2</span>
<h1 style="margin: 0; font-size: 22px; line-height: 28px; font-weight: 600">${rows.length} prompts, ${GROUPS.length} groups</h1></div>
<div style="display: flex; gap: 14px; font-size: 12px; line-height: 16px; color: #4b4b4f; align-items: center">${shapes}</div></div>
<div style="position: relative; display: flex; flex-direction: column; gap: 6px">
${seg(`<sc-for list="{{xs}}" as="b" hint-placeholder-count="5">${btn("b")}</sc-for>`, "X AXIS", "x")}
${seg(`<sc-for list="{{ys}}" as="b" hint-placeholder-count="5">${btn("b")}</sc-for>`, "Y AXIS", "y")}
<div style="display: flex; align-items: center; gap: 18px; flex-wrap: wrap">
${seg(`<sc-for list="{{strengths}}" as="b" hint-placeholder-count="3">${btn("b")}</sc-for>`, "STRENGTH", "str")}
<div data-tut="colour" style="display: flex; align-items: center; gap: 8px"><span style="${cap}">COLOUR</span><div style="display: flex; gap: 3px; background: #fafafa; border: 1px solid #e6e6e8; border-radius: 9px; padding: 3px"><sc-for list="{{colours}}" as="b" hint-placeholder-count="2">${btn("b")}</sc-for></div></div>
<div data-tut="zoom" style="display: flex; align-items: center; gap: 4px"><div onClick="{{zoomOut}}" class="h2-btn" tabindex="0" role="button" aria-label="zoom out" style="${mono}; font-size: 14px; width: 30px; text-align: center; padding: 4px 0; border: 1px solid #e6e6e8; border-radius: 8px; cursor: pointer; user-select: none">−</div><span style="${mono}; font-size: 12px; color: #4b4b4f; width: 44px; text-align: center">{{zoomText}}</span><div onClick="{{zoomIn}}" class="h2-btn" tabindex="0" role="button" aria-label="zoom in" style="${mono}; font-size: 14px; width: 30px; text-align: center; padding: 4px 0; border: 1px solid #e6e6e8; border-radius: 8px; cursor: pointer; user-select: none">+</div></div>
<div onClick="{{reset}}" class="h2-btn" tabindex="0" role="button" style="font-size: 13px; padding: 5px 12px; border: 1px solid #0b0b0c; border-radius: 8px; cursor: pointer; user-select: none">Reset view</div>
<div onClick="{{tutorial}}" data-tut="tut" class="h2-btn" tabindex="0" role="button" style="{{tutStyle}}">{{tutLabel}}</div>
</div>
</div>
<div style="display: flex; gap: 24px; align-items: flex-start">
<div data-tut="disk" style="position: relative; width: ${DSZ}px; height: ${DSZ}px; flex: none">
<div onPointerDown="{{down}}" onPointerMove="{{move}}" onPointerLeave="{{leave}}" onWheel="{{wheel}}" style="{{diskStyle}}">
<div style="{{layerStyle}}"></div>
<sc-for list="{{pts}}" as="p" hint-placeholder-count="20"><div style="{{p.style}}"></div></sc-for>
<sc-for list="{{names}}" as="g" hint-placeholder-count="7"><div style="{{g.style}}">{{g.text}}</div></sc-for>
<sc-for list="{{hoverTag}}" as="h" hint-placeholder-count="0"><div style="{{h.style}}">{{h.text}}</div></sc-for>
</div>
</div>
<div style="flex: 1 1 auto; min-width: 0; display: flex; flex-direction: column; gap: 14px; position: relative">
<div data-tut="groups" style="display: flex; flex-direction: column"><div style="display: flex; justify-content: space-between; padding-bottom: 4px"><span style="${cap}">GROUPS · prompts in each</span><span style="${cap}; font-weight: 400; color: #8a8a90">{{groupHint}}</span></div>
<sc-for list="{{groupRows}}" as="g" hint-placeholder-count="9"><div onClick="{{g.pick}}" class="h2-row" data-g="{{g.key}}" tabindex="0" role="button" style="{{g.style}}"><span style="{{g.chip}}"></span><span style="{{g.nameStyle}}">{{g.name}}</span><span style="position: relative; display: block; height: 8px; background: #f3f3f4"><span style="{{g.bar}}"></span></span><span style="${mono}; font-size: 12px; color: #4b4b4f; text-align: right">{{g.count}}</span></div></sc-for>
</div>
<div style="{{topicBox}}"><span style="${cap}; padding-bottom: 4px">TOPICS · the five first-round topics</span>
<sc-for list="{{topicRows}}" as="t" hint-placeholder-count="5"><div style="display: grid; grid-template-columns: 12px minmax(0, 1fr) 34px; column-gap: 8px; align-items: center; padding: 3px 0; border-bottom: 1px solid #e6e6e8"><span style="{{t.chip}}"></span><span style="font-size: 13px; line-height: 18px">{{t.name}}</span><span style="${mono}; font-size: 12px; color: #4b4b4f; text-align: right">{{t.count}}</span></div></sc-for>
</div>
<div data-tut="prompt" style="border: 1px solid #e6e6e8; border-radius: 12px; padding: 12px 14px; height: 236px; box-sizing: border-box; display: flex; flex-direction: column; gap: 6px; overflow: hidden">
<span style="${cap}">PROMPT</span>
<sc-for list="{{selList}}" as="s" hint-placeholder-count="1">
<div style="display: flex; justify-content: space-between; align-items: baseline; gap: 8px"><span style="{{s.catStyle}}">{{s.label}}</span><span style="${mono}; font-size: 12px; color: #4b4b4f; white-space: nowrap">{{s.time}}</span></div>
<span style="font-size: 12px; line-height: 16px; color: #4b4b4f">{{s.meta}}</span>
<div style="font-size: 13px; line-height: 19px; color: #0b0b0c; max-height: 95px; overflow: hidden">“{{s.text}}”</div>
<span style="{{s.startedStyle}}"><b style="color: #0b0b0c; font-weight: 600">Sessions started:</b> {{s.started}}</span>
<a href="{{s.link}}" target="_blank" rel="noopener" style="{{s.linkStyle}}">{{s.linkText}} ↗</a>
<span style="{{s.noLinkStyle}}">No page of its own: the result is in the project files.</span>
</sc-for>
</div>
</div>
</div>
<div data-tut="axes" style="display: flex; flex-direction: column"><span style="${cap}; padding-bottom: 4px">FIVE AXES · share of all variation · how much of each axis the groups explain · ends</span>
<sc-for list="{{axisRows}}" as="a" hint-placeholder-count="5"><div style="display: grid; grid-template-columns: 30px 170px 48px 130px 44px minmax(0, 1fr); column-gap: 12px; align-items: center; padding: 4px 0; border-bottom: 1px solid #e6e6e8"><span style="${mono}; font-size: 13px; font-weight: 600">{{a.k}}</span><span style="font-size: 13px">{{a.short}}</span><span style="${mono}; font-size: 12px; color: #4b4b4f">{{a.share}}</span><span style="position: relative; display: block; height: 10px; background: #f3f3f4"><span style="{{a.bar}}"></span></span><span style="${mono}; font-size: 12px">{{a.pct}}</span><span style="font-size: 12px; line-height: 16px; color: #4b4b4f"><b style="color: #0b0b0c">+</b> {{a.plus}} &nbsp;<b style="color: #0b0b0c">−</b> {{a.minus}}</span></div></sc-for>
</div>
<sc-for list="{{tutBox}}" as="t" hint-placeholder-count="0"><div style="{{t.hl}}"></div><div role="dialog" aria-live="polite" style="{{t.style}}"><div style="font-size: 14px; line-height: 19px; font-weight: 600; color: #0b0b0c">{{t.title}}</div><div style="font-size: 13px; line-height: 18px; color: #4b4b4f">{{t.text}}</div><div style="display: flex; align-items: center; gap: 6px; margin-top: 4px"><span style="flex: 1; font-size: 12px; color: #8a8a90; ${mono}">{{t.count}}</span><div onClick="{{t.back}}" data-tut-btn="back" class="h2-btn" tabindex="0" role="button" style="{{t.backStyle}}">Back</div><div onClick="{{t.next}}" data-tut-btn="next" class="h2-btn" tabindex="0" role="button" style="font-size: 12px; padding: 4px 10px; border-radius: 7px; cursor: pointer; user-select: none; background: #0b0b0c; color: #ffffff; border: 1px solid #0b0b0c">{{t.nextLabel}}</div><div onClick="{{t.close}}" data-tut-btn="close" class="h2-btn" tabindex="0" role="button" aria-label="Close the tutorial" style="font-size: 12px; padding: 4px 8px; border-radius: 7px; cursor: pointer; user-select: none; border: 1px solid #e6e6e8">✕</div></div></div></sc-for>
</div>
</x-dc>
<script type="text/x-dc" data-dc-script data-props='{"$preview":{"width":1200,"height":1184}}'>
class Component extends DCLogic {
constructor(props) { super(props);
  this.D = ${json(DATA)};
  this.G = ${json(GROUPS)};
  this.T = ${json(TOPICS)};
  this.AX = ${json(AXES.map((a) => ({ short: a.short, plus: a.plus, minus: a.minus, eta: a.eta, share: a.share })))};
  this.ST = ${json(STRENGTH.map((s) => ({ name: s.name, S: s.S })))};
  this.W = ${DSZ}; this.R = ${R}; this.C = ${DSZ / 2}; this.MS = 1800;
  this.state = { ax: 0, ay: 1, str: 0, colour: 'g', hover: -1, pin: -1, focus: -1, tut: -1, tutRect: null, tick: 0 };
  this.TUT = [['disk', 'The disk', 'Each mark is one prompt. Prompts about the same thing sit close together. Poincaré disk: the rim is infinitely far from the centre.'],
    ['disk', 'Group areas', 'Each coloured area is one group found in five dimensions, named from its prompts. Dashed outlines inside are sub-groups.'],
    ['x', 'X axis', 'Which of the five axes runs across. Its two ends are written at the left and right of the disk.'],
    ['y', 'Y axis', 'Which axis runs up. The same axis on both puts the marks on the diagonal.'],
    ['str', 'Strength', 'How strongly far-out prompts are squeezed toward the rim. Mild is the default. Changes glide over 1.8 s.'],
    ['colour', 'Colour', 'Groups found in the data, or the five topics of version 1.'],
    ['disk', 'Pan and zoom', 'Drag the disk to slide it; the point you hold stays under the pointer. The wheel zooms at the pointer.'],
    ['zoom', 'Zoom and reset', '+ and − zoom from the centre. Reset view glides back to the start.'],
    ['disk', 'Hover and click', 'Point at a mark to see its title and prompt. Click to keep it; click it again to let go.'],
    ['groups', 'Groups list', 'Prompts per group. Click a group to glide to it and fade the others; click again to clear.'],
    ['prompt', 'Prompt panel', 'The prompt under the pointer or the kept one: time, group, topic, text, sessions started, link.'],
    ['axes', 'Five axes', 'Share of all variation each axis carries, and how much of each axis the groups explain.'],
    ['tut', 'That is all', 'Press Tutorial to see this again.']];
  // view: a disk automorphism as a matrix [p, q] (complex numbers as [re, im]): z -> (p z + q) / (conj(q) z + conj(p)), then a zoom
  this.view = { p: [1, 0], q: [0, 0], zoom: 1 };
  this.cur = { ax: 0, ay: 1, S: this.ST[0].S, view: this.view };
  this.anim = null; this.drag = null; }
componentWillUnmount() { this.dead = true; this.unbind(); this.tutKeys(false); }
// tutorial: one popup per step, pointing at a real control (found by its data-tut mark); Back, Next, close at any step; arrow keys and Escape
tutGo(i, dir) { if (i < 0 || i >= this.TUT.length) return this.tutEnd(); const root = document.querySelector('[data-tut-root]'); const el = document.querySelector('[data-tut="' + this.TUT[i][0] + '"]');
  if (!root || !el) { const j = i + (dir || 1); return j >= 0 && j < this.TUT.length ? this.tutGo(j, dir) : this.tutEnd(); }
  const r = root.getBoundingClientRect(), e = el.getBoundingClientRect(), k = (r.width / (root.offsetWidth || r.width)) || 1;
  this.tutKeys(true); this.setState({ tut: i, tutRect: { x: (e.left - r.left) / k, y: (e.top - r.top) / k, w: e.width / k, h: e.height / k, W: r.width / k, H: r.height / k } }); }
tutEnd() { this.tutKeys(false); this.setState({ tut: -1, tutRect: null }); }
tutKeys(on) { if (on && !this.kd) { this.kd = (e) => { if (this.state.tut < 0) return; if (e.key === 'Escape') this.tutEnd(); else if (e.key === 'ArrowRight') this.tutGo(this.state.tut + 1, 1); else if (e.key === 'ArrowLeft') this.tutGo(Math.max(0, this.state.tut - 1), -1); }; window.addEventListener('keydown', this.kd); }
  if (!on && this.kd) { window.removeEventListener('keydown', this.kd); this.kd = null; } }
now() { return typeof performance !== 'undefined' ? performance.now() : Date.now(); }
// ---- complex numbers and disk automorphisms
cm(a, b) { return [a[0] * b[0] - a[1] * b[1], a[0] * b[1] + a[1] * b[0]]; }
cj(a) { return [a[0], -a[1]]; }
cd(a, b) { const d = b[0] * b[0] + b[1] * b[1]; return [(a[0] * b[0] + a[1] * b[1]) / d, (a[1] * b[0] - a[0] * b[1]) / d]; }
apply(v, z) { const num = [v.p[0] * z[0] - v.p[1] * z[1] + v.q[0], v.p[0] * z[1] + v.p[1] * z[0] + v.q[1]]; const qc = this.cj(v.q), pc = this.cj(v.p);
  const den = [qc[0] * z[0] - qc[1] * z[1] + pc[0], qc[0] * z[1] + qc[1] * z[0] + pc[1]]; return this.cd(num, den); }
compose(a, b) { // a after b
  const p = this.cm(a.p, b.p), q1 = this.cm(a.q, this.cj(b.q)); const q = this.cm(a.p, b.q), q2 = this.cm(a.q, this.cj(b.p));
  let P = [p[0] + q1[0], p[1] + q1[1]], Q = [q[0] + q2[0], q[1] + q2[1]]; const n = Math.sqrt(Math.max(1e-12, P[0] * P[0] + P[1] * P[1] - Q[0] * Q[0] - Q[1] * Q[1])); return { p: [P[0] / n, P[1] / n], q: [Q[0] / n, Q[1] / n] }; }
trans(c) { const n = Math.sqrt(1 - c[0] * c[0] - c[1] * c[1]); return { p: [1 / n, 0], q: [c[0] / n, c[1] / n] }; } // z -> (z + c) / (conj(c) z + 1)
inv(v) { return { p: this.cj(v.p), q: [-v.q[0], -v.q[1]] }; }
// part t of the hyperbolic motion from view a to view b
between(a, b, t) { const d = this.compose(b, this.inv(a)); const rot = this.cd(d.p, this.cj(d.p)); const c = this.cd(d.q, d.p); const r = Math.hypot(c[0], c[1]);
  const ang = Math.atan2(rot[1], rot[0]) * t; const rt = r > 1e-12 ? Math.tanh(t * Math.atanh(Math.min(r, 0.999999))) / r : 0;
  const tr = this.trans([c[0] * rt, c[1] * rt]); const ro = { p: [Math.cos(ang / 2), Math.sin(ang / 2)], q: [0, 0] };
  const m = this.compose(ro, tr); return { p: m.p, q: m.q, zoom: a.zoom * Math.pow(b.zoom / a.zoom, t) }; }
// ---- placing the prompts
flat(d, ax, ay) { const y = d[8]; return ax === ay ? [y[ax] / Math.SQRT2, y[ay] / Math.SQRT2] : [y[ax], y[ay]]; }
toDisk(w, S) { const r = Math.hypot(w[0], w[1]); if (r === 0) return [0, 0]; const z = Math.tanh(S * r / 2); return [z * w[0] / r, z * w[1] / r]; }
screen(z, v) { const m = this.apply(v, z); return [this.C + this.R * v.zoom * m[0], this.C - this.R * v.zoom * m[1], Math.hypot(m[0], m[1])]; }
easeT() { if (!this.anim) return 1; const t = Math.min(1, (this.now() - this.anim.t0) / this.MS); return (1 - Math.cos(Math.PI * t)) / 2; }
frameState() { // the interpolated state on screen now
  if (!this.anim) return { a: this.cur, b: this.cur, e: 1, S: this.cur.S, view: this.cur.view };
  const e = this.easeT(), A = this.anim.from, B = this.anim.to; const S = A.S + (B.S - A.S) * e; const view = this.between(A.view, B.view, e);
  return { a: A, b: B, e, S, view }; }
positions() { const r = this.positions0(); if (!this.dup) { this.dup = this.D.map((d, i) => this.D.slice(0, i).filter((e) => e[8].join() === d[8].join()).length); } r.xy = r.xy.map((q, i) => (this.dup[i] ? [q[0] + 7 * this.dup[i], q[1], q[2]] : q)); return r; }
positions0() { const f = this.frameState();
  const pa = this.D.map((d) => this.screen(this.toDisk(this.flat(d, f.a.ax, f.a.ay), f.S), f.view));
  if (f.a.ax === f.b.ax && f.a.ay === f.b.ay) return { xy: pa, f };
  const pb = this.D.map((d) => this.screen(this.toDisk(this.flat(d, f.b.ax, f.b.ay), f.S), f.view));
  return { xy: pa.map((q, i) => [q[0] + (pb[i][0] - q[0]) * f.e, q[1] + (pb[i][1] - q[1]) * f.e, q[2] + (pb[i][2] - q[2]) * f.e]), f }; }
glide(to) { const f = this.frameState(); const from = { ax: f.e < 0.5 ? f.a.ax : f.b.ax, ay: f.e < 0.5 ? f.a.ay : f.b.ay, S: f.S, view: f.view };
  if (this.anim && (f.a.ax !== f.b.ax || f.a.ay !== f.b.ay) && (to.ax !== f.b.ax || to.ay !== f.b.ay)) { /* axis change interrupted: restart from the nearer end */ }
  this.anim = { from, to, t0: this.now() }; this.cur = to; this.view = to.view; this.pump(); }
pump() { if (this.pumping) return; this.pumping = true; const step = () => { if (this.dead) return; if (this.anim && this.now() - this.anim.t0 >= this.MS) this.anim = null;
    this.setState({ tick: this.state.tick + 1 }); if (this.anim) requestAnimationFrame(step); else this.pumping = false; }; requestAnimationFrame(step); }
target(o) { const st = this.state; return { ax: o.ax != null ? o.ax : st.ax, ay: o.ay != null ? o.ay : st.ay, S: this.ST[o.str != null ? o.str : st.str].S, view: o.view || this.cur.view }; }
setAxis(which, k) { const o = which === 'x' ? { ax: k } : { ay: k }; const t = this.target(o); this.setState(o); this.glide(t); }
setStrength(k) { this.setState({ str: k }); this.glide(this.target({ str: k })); }
setZoom(z, at) { z = Math.max(1, Math.min(8, z)); const v = this.cur.view; let nv = { p: v.p, q: v.q, zoom: z };
  if (at) { const d = [(at[0] - this.C) / (this.R * v.zoom), -(at[1] - this.C) / (this.R * v.zoom)]; const r = Math.hypot(d[0], d[1]);
    if (r < 0.97) { const d2 = [d[0] * v.zoom / z, d[1] * v.zoom / z]; const T = this.compose(this.trans(d2), this.trans([-d[0], -d[1]])); const m = this.compose(T, v); nv = { p: m.p, q: m.q, zoom: z }; } }
  return nv; }
// ---- the group areas: convex hull of each group's core members, as an SVG picture drawn under the marks
hull(pts) { if (pts.length < 3) return pts; pts = pts.slice().sort((a, b) => a[0] - b[0] || a[1] - b[1]); const cr = (o, a, b) => (a[0] - o[0]) * (b[1] - o[1]) - (a[1] - o[1]) * (b[0] - o[0]);
  const lo = [], up = []; for (const p of pts) { while (lo.length >= 2 && cr(lo[lo.length - 2], lo[lo.length - 1], p) <= 0) lo.pop(); lo.push(p); }
  for (let i = pts.length - 1; i >= 0; i--) { const p = pts[i]; while (up.length >= 2 && cr(up[up.length - 2], up[up.length - 1], p) <= 0) up.pop(); up.push(p); }
  return lo.slice(0, -1).concat(up.slice(0, -1)); }
core(idx, xy) { const ps = idx.map((i) => xy[i]); if (ps.length <= 3) return ps; const mx = ps.map((p) => p[0]).sort((a, b) => a - b)[ps.length >> 1], my = ps.map((p) => p[1]).sort((a, b) => a - b)[ps.length >> 1];
  const ds = ps.map((p) => Math.hypot(p[0] - mx, p[1] - my)); const med = ds.slice().sort((a, b) => a - b)[ds.length >> 1]; const keep = ps.filter((p, j) => ds[j] <= 2.2 * med + 6); return keep.length >= 3 ? keep : ps; }
areas(xy) { const out = []; const byG = this.state.colour === 'g';
  const sets = byG ? this.G.map((g, c) => ({ c, color: g.color, name: g.name, count: g.count, idx: this.D.map((d, i) => (d[10] === c ? i : -1)).filter((i) => i >= 0), subs: g.subs }))
    : this.T.map((t, c) => ({ c, color: t.color, name: t.name, count: this.D.filter((d) => d[3] === c).length, idx: this.D.map((d, i) => (d[3] === c ? i : -1)).filter((i) => i >= 0), subs: [] }));
  for (const s of sets) { const k = this.core(s.idx, xy); const h = this.hull(k); const cx = k.reduce((a, p) => a + p[0], 0) / k.length, cy = k.reduce((a, p) => a + p[1], 0) / k.length;
    const subs = (s.subs || []).map((sb) => { const id = s.idx.filter((i) => this.D[i][11] === sb.s); const kk = this.core(id, xy); return { name: sb.name, count: sb.count, h: this.hull(kk), cx: kk.reduce((a, p) => a + p[0], 0) / kk.length, cy: kk.reduce((a, p) => a + p[1], 0) / kk.length }; });
    out.push({ c: s.c, color: s.color, name: s.name, count: s.count, h, cx, cy, top: Math.min.apply(null, k.map((p) => p[1])), bottom: Math.max.apply(null, k.map((p) => p[1])), subs }); }
  return out; }
pathOf(h) { if (h.length === 1) return 'M' + (h[0][0] - 0.1).toFixed(1) + ' ' + h[0][1].toFixed(1) + 'h0.2'; return 'M' + h.map((p) => p[0].toFixed(1) + ' ' + p[1].toFixed(1)).join('L') + (h.length > 2 ? 'Z' : ''); }
layer(ar, v, ends) { const W = this.W, C = this.C, R = this.R, z = v.zoom; const f = this.state.focus; let s = '';
  s += '<circle cx="' + C + '" cy="' + C + '" r="' + R + '" fill="#fafafa"/>';
  // grid: rings at hyperbolic distance 1..4 from the data centre, the two axes, geodesics crossing them at distance 1..3 (all moved by the view)
  const line = (pts, col, w) => { let d = ''; let pen = false; for (const p of pts) { const q = this.screen(p, v); const ok = Math.abs(q[0] - C) < W && Math.abs(q[1] - C) < W; d += (ok && pen ? 'L' : 'M') + q[0].toFixed(1) + ' ' + q[1].toFixed(1); pen = ok; } return '<path d="' + d + '" fill="none" stroke="' + col + '" stroke-width="' + w + '"/>'; };
  for (const rho of [1, 2, 3, 4]) { const r = Math.tanh(rho / 2); const pts = []; for (let k = 0; k <= 120; k++) pts.push([r * Math.cos(k * Math.PI / 60), r * Math.sin(k * Math.PI / 60)]); s += line(pts, '#e6e6e8', 1); }
  const diam = (ang) => { const pts = []; for (let k = -60; k <= 60; k++) { const r = Math.tanh(k / 10); pts.push([r * Math.cos(ang), r * Math.sin(ang)]); } return pts; };
  s += line(diam(0), '#cfcfd3', 1) + line(diam(Math.PI / 2), '#cfcfd3', 1);
  for (const a of [-3, -2, -1, 1, 2, 3]) { const x0 = Math.tanh(a / 2); const T1 = this.trans([x0, 0]), T2 = this.trans([0, x0]);
    s += line(diam(Math.PI / 2).map((p) => this.apply(T1, p)), '#efeff1', 1) + line(diam(0).map((p) => this.apply(T2, p)), '#efeff1', 1); }
  // areas
  for (const a of ar) { const on = f < 0 || f === a.c; const op = on ? 1 : 0.25;
    s += '<path d="' + this.pathOf(a.h) + '" fill="' + a.color + '" fill-opacity="' + (0.10 * op).toFixed(3) + '" stroke="' + a.color + '" stroke-opacity="' + (0.10 * op).toFixed(3) + '" stroke-width="26" stroke-linejoin="round" stroke-linecap="round"/>';
    s += '<path d="' + this.pathOf(a.h) + '" fill="none" stroke="' + a.color + '" stroke-opacity="' + (0.45 * op).toFixed(3) + '" stroke-width="1.2" stroke-linejoin="round" transform="translate(0 0)"/>';
    for (const sb of a.subs) if (sb.h.length) s += '<path d="' + this.pathOf(sb.h) + '" fill="none" stroke="' + a.color + '" stroke-opacity="' + (0.7 * op).toFixed(3) + '" stroke-width="1.2" stroke-dasharray="4 3" stroke-linejoin="round" stroke-linecap="round"/>'; }
  for (const e of ends || []) s += '<text x="' + e.x.toFixed(1) + '" y="' + e.y.toFixed(1) + '" text-anchor="' + e.a + '" font-family="Helvetica, Arial, sans-serif" font-size="11" fill="#4b4b4f" stroke="#fafafa" stroke-width="3" paint-order="stroke" stroke-linejoin="round">' + e.text.replace(/&/g, '&amp;').replace(/</g, '&lt;') + '</text>';
  if (z <= 1.001) s += '<circle cx="' + C + '" cy="' + C + '" r="' + R + '" fill="none" stroke="#0b0b0c" stroke-width="1.5"/>'; else s += '<circle cx="' + C + '" cy="' + C + '" r="' + (R * z) + '" fill="none" stroke="#0b0b0c" stroke-width="1.5"/>';
  return 'data:image/svg+xml;charset=utf-8,' + encodeURIComponent('<svg xmlns="http://www.w3.org/2000/svg" width="' + W + '" height="' + W + '" viewBox="0 0 ' + W + ' ' + W + '"><defs><clipPath id="c"><circle cx="' + C + '" cy="' + C + '" r="' + R + '"/></clipPath></defs><g clip-path="url(#c)">' + s + '</g></svg>'); }
// ---- pointer: drag pans (a hyperbolic translation taking the point under the pointer along with it), wheel zooms at the pointer
local(e) { const el = e.currentTarget || e.target; const b = el.getBoundingClientRect(); return [(e.clientX - b.left) * this.W / b.width, (e.clientY - b.top) * this.W / b.height]; }
toD(pt, v) { let d = [(pt[0] - this.C) / (this.R * v.zoom), -(pt[1] - this.C) / (this.R * v.zoom)]; const r = Math.hypot(d[0], d[1]); if (r > 0.96) d = [d[0] * 0.96 / r, d[1] * 0.96 / r]; return d; }
nearest(pt) { const xy = this.positions().xy; let best = -1, bd = 12 * 12; for (let i = 0; i < xy.length; i++) { const dx = xy[i][0] - pt[0], dy = xy[i][1] - pt[1], dd = dx * dx + dy * dy; if (dd < bd) { bd = dd; best = i; } } return best; }
unbind() { if (this.mm) { window.removeEventListener('pointermove', this.mm); window.removeEventListener('pointerup', this.mu); this.mm = null; } }
onDown(e) { if (e.button != null && e.button !== 0) return; const el = e.currentTarget || e.target; const b = el.getBoundingClientRect(); const sx = this.W / b.width;
  const pt = this.local(e); this.drag = { b, sx, start: pt, last: pt, moved: false };
  if (this.anim) { const f = this.frameState(); this.cur = Object.assign({}, this.cur, { view: f.view }); this.anim.from = Object.assign({}, this.anim.from, { view: f.view }); this.anim.to = this.cur; } // a glide in progress keeps its axes and strength, the view stops where it is
  this.unbind(); this.mm = (ev) => this.onDrag(ev); this.mu = (ev) => this.onUp(ev); window.addEventListener('pointermove', this.mm); window.addEventListener('pointerup', this.mu); if (e.preventDefault) e.preventDefault(); }
onDrag(e) { const g = this.drag; if (!g) return; const pt = [(e.clientX - g.b.left) * g.sx, (e.clientY - g.b.top) * g.sx];
  if (!g.moved && Math.hypot(pt[0] - g.start[0], pt[1] - g.start[1]) < 4) return; g.moved = true;
  const v = this.cur.view; const d0 = this.toD(g.last, v), d1 = this.toD(pt, v); const T = this.compose(this.trans(d1), this.trans([-d0[0], -d0[1]])); const m = this.compose(T, v);
  const nv = { p: m.p, q: m.q, zoom: v.zoom }; this.cur = Object.assign({}, this.cur, { view: nv });
  if (this.anim) { this.anim.from = Object.assign({}, this.anim.from, { view: nv }); this.anim.to = this.cur; } g.last = pt; this.setState({ tick: this.state.tick + 1, hover: -1 }); }
onUp(e) { const g = this.drag; this.unbind(); this.drag = null; if (!g) return;
  if (!g.moved) { const i = this.nearest(g.start); if (i >= 0) this.setState({ pin: this.state.pin === i ? -1 : i }); else this.setState({ pin: -1 }); } }
onMove(e) { if (this.drag) return; const i = this.nearest(this.local(e)); if (i !== this.state.hover) this.setState({ hover: i }); }
freeze() { if (!this.anim) return; const f = this.frameState(); this.cur = Object.assign({}, this.cur, { view: f.view }); this.anim.from = Object.assign({}, this.anim.from, { view: f.view }); this.anim.to = this.cur; }
setView(nv) { this.cur = Object.assign({}, this.cur, { view: nv }); if (this.anim) { this.anim.from = Object.assign({}, this.anim.from, { view: nv }); this.anim.to = this.cur; } }
onWheel(e) { if (e.preventDefault) e.preventDefault(); this.freeze(); const f = e.deltaY < 0 ? 1.25 : 0.8; this.setView(this.setZoom(this.cur.view.zoom * f, this.local(e))); this.setState({ tick: this.state.tick + 1 }); }
zoomBy(f) { const nv = this.setZoom(this.cur.view.zoom * f, null); this.glide(Object.assign({}, this.cur, { view: nv })); }
focusGroup(c) { if (this.state.focus === c) { this.setState({ focus: -1 }); return; } this.setState({ focus: c });
  // glide: move the group's centre (mean of its members in the flat plane, then the disk map) to the middle, zoom so its core fits
  const st = this.state, mem = this.D.filter((d) => (st.colour === 'g' ? d[10] === c : d[3] === c)); const w = mem.map((d) => this.flat(d, st.ax, st.ay));
  const m = [w.reduce((s, q) => s + q[0], 0) / w.length, w.reduce((s, q) => s + q[1], 0) / w.length]; const S = this.ST[st.str].S;
  const g = this.toDisk(m, S); const T = this.trans([-g[0], -g[1]]); const zs = w.map((q) => { const z = this.apply(T, this.toDisk(q, S)); return Math.hypot(z[0], z[1]); }).sort((a, b) => a - b);
  const r80 = zs[Math.floor(0.8 * (zs.length - 1))] || 0.3; const zoom = Math.max(1, Math.min(4, 0.62 / Math.max(r80, 0.05)));
  this.glide(this.target({ view: { p: T.p, q: T.q, zoom } })); }
renderVals() {
  const st = this.state, mono = "font-family: 'Geist Mono', ui-monospace, monospace; font-variant-numeric: tabular-nums";
  const { xy, f } = this.positions(); const v = f.view, moving = !!this.anim; const byG = st.colour === 'g';
  const sel = st.hover >= 0 ? st.hover : st.pin; const colOf = (d) => (byG ? this.G[d[10]].color : this.T[d[3]].color); const grpOf = (d) => (byG ? d[10] : d[3]);
  const ar = this.areas(xy);
  const pts = this.D.map((d, i) => { const [x, y, r] = xy[i]; const k = Math.max(0, 1 - r * r); const sz = Math.max(4, Math.min(16, (10 * k + 3) * Math.sqrt(v.zoom)));
    const shape = d[2] === 'Q' ? 'border-radius: 50%' : d[2] === 'D' ? 'border-radius: 1px' : 'clip-path: polygon(50% 0, 100% 100%, 0 100%)';
    const on = i === sel, dim = (st.focus >= 0 && grpOf(d) !== st.focus) || (sel >= 0 && !on);
    return { style: 'position: absolute; left: ' + (x - sz / 2).toFixed(1) + 'px; top: ' + (y - sz / 2).toFixed(1) + 'px; width: ' + sz.toFixed(1) + 'px; height: ' + sz.toFixed(1) + 'px; background: ' + colOf(d) + '; ' + shape + '; pointer-events: none; z-index: 2; opacity: ' + (dim ? 0.3 : 0.9) + (on ? '; transform: scale(1.7); z-index: 4' + (d[2] !== 'A' ? '; box-shadow: 0 0 0 2px #ffffff, 0 0 0 3.5px ' + colOf(d) : '') : '') }; });
  // group names: at the top of each area, largest group first; a name that would overlap a placed one moves down, then hides
  const placed = [], names = [];
  const order = ar.slice().sort((a, b) => b.count - a.count);
  for (const a of order) { const txt = a.name + ' · ' + a.count; const w = txt.length * 6.6 + 10, h = 18; let x = 0, y = 0; let ok = false;
    const cand = []; for (const dx of [0, -60, 60, -120, 120]) for (const yy of [a.top - 24, a.bottom + 8, a.top - 44, a.bottom + 28, a.cy - 9, a.top - 4, a.bottom - 12]) cand.push([a.cx - w / 2 + dx, yy]);
    for (const [x0, y0] of cand) { const xx = Math.max(4, Math.min(this.W - w - 4, x0)), yy = Math.max(2, Math.min(this.W - h - 2, y0)); if (Math.hypot(Math.max(Math.abs(xx - this.C), Math.abs(xx + w - this.C)), yy + h / 2 - this.C) > this.R - 2) continue; if (!placed.some((b) => xx < b[0] + b[2] + 4 && xx + w + 4 > b[0] && yy < b[1] + b[3] + 2 && yy + h + 2 > b[1])) { x = xx; y = yy; ok = true; break; } }
    if (!ok) continue; placed.push([x, y, w, h]); const dimmed = st.focus >= 0 && st.focus !== a.c;
    names.push({ text: txt, style: 'position: absolute; left: ' + x.toFixed(1) + 'px; top: ' + y.toFixed(1) + 'px; font-size: 12px; line-height: 18px; font-weight: 600; white-space: nowrap; pointer-events: none; z-index: 1; color: ' + a.color + '; opacity: ' + (dimmed ? 0.35 : 1) + '; text-shadow: 0 0 3px #ffffff, 0 0 3px #ffffff, 0 0 3px #ffffff' });
    for (const sb of a.subs) { const t2 = sb.name + ' · ' + sb.count; const w2 = t2.length * 5.9 + 8; let x2 = Math.max(4, Math.min(this.W - w2 - 4, sb.cx - w2 / 2)), y2 = sb.cy + 10;
      if (placed.some((b) => x2 < b[0] + b[2] + 4 && x2 + w2 + 4 > b[0] && y2 < b[1] + b[3] + 2 && y2 + 16 > b[1])) continue; placed.push([x2, y2, w2, 16]);
      names.push({ text: t2, style: 'position: absolute; left: ' + x2.toFixed(1) + 'px; top: ' + y2.toFixed(1) + 'px; font-size: 11px; line-height: 16px; font-style: italic; white-space: nowrap; pointer-events: none; z-index: 1; color: ' + a.color + '; opacity: ' + (dimmed ? 0.35 : 0.9) + '; text-shadow: 0 0 3px #ffffff, 0 0 3px #ffffff' }); } }
  const hoverTag = []; if (sel >= 0) { const [x, y] = xy[sel]; const d = this.D[sel]; const right = x < this.W - 230;
    hoverTag.push({ text: d[4], style: 'position: absolute; ' + (right ? 'left: ' + (x + 12).toFixed(1) : 'right: ' + (this.W - x + 12).toFixed(1)) + 'px; top: ' + (y - 10).toFixed(1) + 'px; font-size: 12px; line-height: 18px; font-weight: 600; white-space: nowrap; pointer-events: none; color: #ffffff; background: #0b0b0c; border-radius: 6px; padding: 1px 7px; z-index: 5' }); }
  const A = this.AX[st.ax], B = this.AX[st.ay];
  const box = 'position: absolute; font-size: 11px; line-height: 14px; color: #4b4b4f; padding: 1px 4px; pointer-events: none; z-index: 1; white-space: nowrap; text-shadow: 0 0 3px #ffffff, 0 0 3px #ffffff, 0 0 3px #ffffff';
  const same = st.ax === st.ay;
  const C = this.C, Rr = this.R; const ends = same ? [{ text: (st.ax + 1) + ' +  ' + A.plus + ' (both axes: diagonal)', x: C + 0.5 * Rr, y: C - 0.62 * Rr, a: 'middle' }, { text: (st.ax + 1) + ' −  ' + A.minus, x: C - 0.5 * Rr, y: C + 0.66 * Rr, a: 'middle' }]
    : [{ text: 'x ' + (st.ax + 1) + ' +  ' + A.plus, x: C + Rr - 10, y: C + 16, a: 'end' }, { text: 'x ' + (st.ax + 1) + ' −  ' + A.minus, x: C - Rr + 10, y: C + 16, a: 'start' },
       { text: 'y ' + (st.ay + 1) + ' +  ' + B.plus, x: C + 8, y: C - Rr + 22, a: 'start' }, { text: 'y ' + (st.ay + 1) + ' −  ' + B.minus, x: C + 8, y: C + Rr - 12, a: 'start' }]; this.lastEnds = ends;
  const segStyle = (on) => 'font-size: 12px; line-height: 16px; padding: 4px 9px; border-radius: 7px; cursor: pointer; user-select: none; white-space: nowrap; border: 1px solid ' + (on ? '#e6e6e8' : 'transparent') + '; background: ' + (on ? '#ffffff' : 'transparent') + '; color: ' + (on ? '#0b0b0c' : '#4b4b4f') + '; font-weight: ' + (on ? 600 : 400) + (on ? '; box-shadow: 0 1px 2px rgba(0,0,0,0.08)' : '');
  const xs = this.AX.map((a, k) => ({ k: 'x' + k, label: (k + 1) + ' ' + a.short, pick: () => this.setAxis('x', k), style: segStyle(k === st.ax) }));
  const ys = this.AX.map((a, k) => ({ k: 'y' + k, label: (k + 1) + ' ' + a.short, pick: () => this.setAxis('y', k), style: segStyle(k === st.ay) }));
  const strengths = this.ST.map((s, k) => ({ k: 's' + k, label: s.name, pick: () => this.setStrength(k), style: segStyle(k === st.str) }));
  const colours = [['g', 'Groups'], ['t', 'Topics']].map(([c, l]) => ({ k: 'c' + c, label: l, pick: () => { this.setState({ colour: c, focus: -1 }); }, style: segStyle(st.colour === c) }));
  // groups list (and sub-groups), click glides to the group
  const maxN = Math.max.apply(null, this.G.map((g) => g.count));
  const groupRows = []; const gl = byG ? this.G : this.T.map((t, c) => ({ name: t.name, color: t.color, count: this.D.filter((d) => d[3] === c).length, subs: [] }));
  gl.forEach((g, c) => { const on = st.focus === c, dim = st.focus >= 0 && !on;
    groupRows.push({ key: 'g' + c, name: g.name, count: g.count, pick: () => this.focusGroup(c), chip: 'display: block; width: 11px; height: 11px; border-radius: 3px; background: ' + g.color + '; opacity: ' + (dim ? 0.35 : 1),
      nameStyle: 'font-size: 13px; line-height: 18px; font-weight: ' + (on ? 600 : 400) + '; color: ' + (dim ? '#8a8a90' : '#0b0b0c'), bar: 'position: absolute; left: 0; top: 0; bottom: 0; width: ' + (100 * g.count / maxN).toFixed(1) + '%; background: ' + g.color + '; opacity: ' + (dim ? 0.3 : 0.8),
      style: 'display: grid; grid-template-columns: 12px minmax(0, 1fr) 70px 28px; column-gap: 8px; align-items: center; padding: 4px 6px; border-bottom: 1px solid #e6e6e8; cursor: pointer; user-select: none; border-radius: 4px' + (on ? '; background: #f3f3f4' : '') });
    for (const sb of g.subs || []) groupRows.push({ key: 'g' + c + 's' + sb.s, name: '↳ ' + sb.name, count: sb.count, pick: () => this.focusGroup(c), chip: 'display: block; width: 9px; height: 9px; border-radius: 2px; border: 1.5px dashed ' + g.color + '; box-sizing: border-box; opacity: ' + (dim ? 0.35 : 1),
      nameStyle: 'font-size: 12px; line-height: 16px; font-style: italic; color: ' + (dim ? '#8a8a90' : '#4b4b4f') + '; padding-left: 6px', bar: 'position: absolute; left: 0; top: 0; bottom: 0; width: ' + (100 * sb.count / maxN).toFixed(1) + '%; background: ' + g.color + '; opacity: ' + (dim ? 0.2 : 0.45),
      style: 'display: grid; grid-template-columns: 12px minmax(0, 1fr) 70px 28px; column-gap: 8px; align-items: center; padding: 2px 6px; border-bottom: 1px solid #f3f3f4; cursor: pointer; user-select: none' }); });
  const topicRows = this.T.map((t, c) => ({ name: t.name, count: this.D.filter((d) => d[3] === c).length, chip: 'display: block; width: 10px; height: 10px; background: ' + t.color }));
  const selList = []; if (sel >= 0) { const d = this.D[sel], g = this.G[d[10]], t = this.T[d[3]]; const sb = d[11] >= 0 && g.subs.find((x) => x.s === d[11]);
    selList.push({ label: d[4], time: d[1], text: d[5], started: d[6], link: d[7] || '#',
      meta: (d[2] === 'Q' ? 'You asked' : d[2] === 'D' ? 'You decided' : 'Started agent work') + ' · group: ' + g.name + (sb ? ' / ' + sb.name : '') + ' · topic: ' + t.name + ' · ' + (st.pin === sel ? 'kept (click it again to let go)' : 'click to keep'),
      catStyle: 'font-size: 15px; line-height: 20px; font-weight: 600; color: ' + colOf(d), startedStyle: 'font-size: 12px; line-height: 16px; color: #4b4b4f; display: ' + (d[6] ? 'block' : 'none'),
      linkText: /#page-/.test(d[7]) ? 'Open that board page' : /4Cuw8QSFQ5ZkRrg4c92j2b/.test(d[7]) ? 'Open the board' : 'Open what came of it',
      linkStyle: 'align-self: flex-start; font-size: 13px; font-weight: 600; color: #0b0b0c; text-decoration: none; border: 1px solid #0b0b0c; border-radius: 8px; padding: 5px 11px; display: ' + (d[7] ? 'inline-block' : 'none'),
      noLinkStyle: 'font-size: 12px; color: #8a8a90; display: ' + (d[7] ? 'none' : 'block') }); }
  const axisRows = this.AX.map((a, k) => ({ k: k + 1, short: a.short, share: (100 * a.share).toFixed(1) + '%', plus: a.plus, minus: a.minus, pct: Math.round(100 * a.eta) + '%', bar: 'position: absolute; left: 0; top: 0; bottom: 0; width: ' + (100 * a.eta).toFixed(1) + '%; background: ' + (k === st.ax || k === st.ay ? '#0b0b0c' : '#8a8a90') }));
  // the tutorial popup and the outline round its control
  const tutBox = []; if (st.tut >= 0 && st.tutRect) { const q = st.tutRect, [, title, text] = this.TUT[st.tut]; const PW = 300, PH = 150;
    let px, py; if (q.h > 260) { px = q.x + 16; py = q.y + 16; } else { px = Math.max(12, Math.min(q.x + Math.min(q.w, 400) / 2 - PW / 2, q.W - PW - 12)); py = q.y + q.h + 12 + PH < q.H ? q.y + q.h + 12 : q.y - PH - 12; }
    px = Math.max(12, Math.min(px, q.W - PW - 12)); py = Math.max(8, Math.min(py, q.H - PH - 30));
    tutBox.push({ title, text, count: (st.tut + 1) + ' / ' + this.TUT.length, nextLabel: st.tut === this.TUT.length - 1 ? 'Done' : 'Next',
      back: () => this.tutGo(Math.max(0, this.state.tut - 1), -1), next: () => this.tutGo(this.state.tut + 1, 1), close: () => this.tutEnd(),
      backStyle: 'font-size: 12px; padding: 4px 10px; border-radius: 7px; user-select: none; border: 1px solid #e6e6e8; ' + (st.tut === 0 ? 'color: #cfcfd3; cursor: default' : 'color: #0b0b0c; cursor: pointer'),
      hl: 'position: absolute; left: ' + (q.x - 4).toFixed(1) + 'px; top: ' + (q.y - 4).toFixed(1) + 'px; width: ' + (q.w + 8).toFixed(1) + 'px; height: ' + (q.h + 8).toFixed(1) + 'px; border: 2px solid #0b0b0c; border-radius: 10px; pointer-events: none; z-index: 29; box-sizing: border-box',
      style: 'position: absolute; left: ' + px.toFixed(1) + 'px; top: ' + Math.max(8, py).toFixed(1) + 'px; width: ' + PW + 'px; box-sizing: border-box; z-index: 30; background: #ffffff; border: 1px solid #cfcfd3; border-radius: 12px; padding: 12px 14px 10px; box-shadow: 0 6px 20px rgba(0,0,0,0.16); display: flex; flex-direction: column; gap: 4px' }); }
  return { pts, names, hoverTag: hoverTag, xs, ys, strengths, colours, groupRows, topicRows, selList, axisRows, tutBox,
    layerStyle: 'position: absolute; left: 0; top: 0; width: ' + this.W + 'px; height: ' + this.W + 'px; pointer-events: none; background-repeat: no-repeat; background-size: 100% 100%; background-image: url("' + this.layer(ar, v, ends) + '")', zoomText: v.zoom.toFixed(1) + '×',
    diskStyle: 'position: absolute; inset: 0; overflow: hidden; clip-path: circle(' + this.R + 'px at ' + this.C + 'px ' + this.C + 'px); cursor: ' + (this.drag && this.drag.moved ? 'grabbing' : sel >= 0 && st.hover >= 0 ? 'pointer' : 'grab') + '; touch-action: none; user-select: none',
    down: (e) => this.onDown(e), move: (e) => this.onMove(e), leave: () => { if (!this.drag && this.state.hover !== -1) this.setState({ hover: -1 }); }, wheel: (e) => this.onWheel(e),
    zoomIn: () => this.zoomBy(1.5), zoomOut: () => this.zoomBy(1 / 1.5),
    reset: () => { this.setState({ focus: -1 }); this.glide(this.target({ view: { p: [1, 0], q: [0, 0], zoom: 1 } })); },
    tutorial: () => (this.state.tut >= 0 ? this.tutEnd() : this.tutGo(0, 1)), tutLabel: st.tut >= 0 ? '✕ Close tutorial' : '? Tutorial',
    tutStyle: 'font-size: 13px; padding: 5px 12px; border-radius: 8px; cursor: pointer; user-select: none; border: 1px solid #0b0b0c; ' + (st.tut >= 0 ? 'background: #0b0b0c; color: #ffffff' : 'background: #ffffff; color: #0b0b0c'),
    groupHint: byG ? 'click to glide' : 'coloured by topic', topicBox: 'display: none' };
}
}
</script>
</body>
</html>
`;
fs.writeFileSync(path.join(__dirname, "..", "out", "HyperTopicsV2.dc.html"), html);
console.log("frame", html.length, "bytes;", rows.length, "prompts;", GROUPS.length, "groups; p85", p85.toFixed(3), JSON.stringify(STRENGTH));
// test copy for a hidden browser pane (where requestAnimationFrame does not run): identical, plus a timer-based requestAnimationFrame before support.js
fs.mkdirSync(path.join(__dirname, "..", "test"), { recursive: true });
fs.writeFileSync(path.join(__dirname, "..", "test", "HyperTopicsV2-raf.html"), html.replace('<script src="./support.js"></script>', '<script>window.requestAnimationFrame = (cb) => setTimeout(() => cb(performance.now()), 16);</script>\n<script src="./support.js"></script>'));
