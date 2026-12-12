// Builds the "Prompts on a hyperbolic disk" frame and its dark notes frame.
// Usage: node build-frame.js "<HH:MM Vilnius build time>"   (reads prompts-raw.json, labels.js, pca.json, check-pca.out)
// Writes: out/HyperTopics.dc.html, out/HyperTopics-notes.dc.html, hyper-topics.json (data), stats.json
const fs = require("fs"), path = require("path");
const { L, LINKS } = require("./labels.js");
const P = require("./prompts-raw.json"), PCA = require("./pca.json");
const T = (() => { const p = new Intl.DateTimeFormat("en-GB", { timeZone: "Europe/Vilnius", hour: "2-digit", minute: "2-digit", day: "numeric", month: "short" }).formatToParts(new Date()); const g = (t) => p.find((x) => x.type === t).value; return { hm: g("hour") + ":" + g("minute"), day: g("day") + " " + g("month") }; })(); const NOW = process.argv[2] || T.hm;
const CATS = [
  { key: "godel", name: "Gödel mathematics", color: "#0b0b0c" },
  { key: "hunt", name: "Hunt for a result", color: "#2563eb" },
  { key: "board", name: "Progress board", color: "#15803d" },
  { key: "show", name: "Decks, post, paper", color: "#db2777" },
  { key: "team", name: "Running the team", color: "#6d28d9" },
];
const catIx = Object.fromEntries(CATS.map((c, i) => [c.key, i]));
const prompts = P.prompts;
const rows = PCA.ids.map((i, r) => {
  const p = prompts[i], [topic, label, lk] = L[i];
  const text = p.text.replace(/^\[pasted\] /, "(pasted) ").replace(/^Spoken on a voice call, by a caller who may not know of the latest messages above:\s*/, "(voice call) ");
  const kind = p.started.length ? "A" : /\?/.test(p.text) ? "Q" : "D";
  return { n: r + 1, idx: i, time: p.time, kind, topic, label, img: !!p.img, text: text.length > 300 ? text.slice(0, 297).replace(/\s+\S*$/, "") + " …" : text,
    started: p.started, link: lk ? LINKS[lk] : "", linkKey: lk, s: PCA.comps.map((c) => c.scores[r]) };
});
// ---- scale for the disk map: 85th percentile of |w| over all ten pairs -> hyperbolic distance 2.6 from the centre
const PAIRS = []; for (let a = 0; a < 5; a++) for (let b = a + 1; b < 5; b++) PAIRS.push([a, b]);
const radii = []; for (const [a, b] of PAIRS) for (const r of rows) radii.push(Math.hypot(r.s[a], r.s[b]));
radii.sort((x, y) => x - y); const p85 = radii[Math.floor(0.85 * radii.length)]; const SCALE = 2.6 / p85;
// ---- how well do categories separate? nearest category centre, leave-one-out, in each pair and in all five
function loo(dims) {
  let ok = 0;
  for (const r of rows) {
    let best = null, bd = 1e9;
    for (const c of CATS) { const mem = rows.filter((q) => q.topic === c.key && q !== r); if (!mem.length) continue;
      const cen = dims.map((k) => mem.reduce((s, q) => s + q.s[k], 0) / mem.length); const dd = dims.reduce((s, k, j) => s + (r.s[k] - cen[j]) ** 2, 0); if (dd < bd) { bd = dd; best = c.key; } }
    if (best === r.topic) ok++;
  }
  return ok / rows.length;
}
const cnt = Object.fromEntries(CATS.map((c) => [c.key, rows.filter((r) => r.topic === c.key).length]));
const baseRate = Math.max(...Object.values(cnt)) / rows.length;
const looPairs = PAIRS.map(([a, b]) => ({ pair: `PC${a + 1}×PC${b + 1}`, acc: loo([a, b]) }));
const loo5 = loo([0, 1, 2, 3, 4]);
const kinds = { Q: rows.filter((r) => r.kind === "Q").length, D: rows.filter((r) => r.kind === "D").length, A: rows.filter((r) => r.kind === "A").length };
const shuf = fs.existsSync(path.join(__dirname, "check-pca.out")) ? fs.readFileSync(path.join(__dirname, "check-pca.out"), "utf8") : "";
const shufMean = [...shuf.matchAll(/shuffled PC(\d): mean ([\d.]+)%, max ([\d.]+)%/g)].map((m) => ({ mean: +m[2], max: +m[3] }));
const comps = PCA.comps.map((c, k) => ({ k: k + 1, share: c.share, top: c.top.slice(0, 5), bottom: c.bottom.slice(0, 5), shufMax: shufMean[k] ? shufMean[k].max : null, shufMean: shufMean[k] ? shufMean[k].mean : null }));
const noLabel = JSON.parse(require("child_process").execFileSync(process.execPath, [path.join(__dirname, "pca.js"), "--nolabels"], { maxBuffer: 1 << 26 }).toString());
const stats = { noLink: rows.filter((r) => !r.link).length, sharesNoLabels: noLabel.comps.map((c) => c.share), built: NOW, prompts: rows.length, firstTime: rows[0].time, lastTime: rows[rows.length - 1].time, vocab: PCA.vocab, shares: comps.map((c) => c.share), sum5: comps.reduce((s, c) => s + c.share, 0), scale: SCALE, p85, cnt, kinds, baseRate, looPairs, loo5, shufMean };
fs.writeFileSync(path.join(__dirname, "stats.json"), JSON.stringify(stats, null, 1));
fs.writeFileSync(path.join(__dirname, "hyper-topics.json"), JSON.stringify({ about: "Every prompt the user typed to the executive orchestrator, labelled, coloured by topic, with its scores on the first five principal components of the prompts' wording. See board/HYPERBOLIC-PCA-CHECK.md and the notes frame.", built: NOW + " Vilnius, 8 Dec 2026", categories: CATS.map((c) => ({ ...c, count: cnt[c.key] })), components: comps, diskScale: SCALE, rows }, null, 1));

// ---- the frame
const pct = (x) => (100 * x).toFixed(1) + "%";
const esc = (s) => String(s).replace(/&/g, "&amp;").replace(/</g, "&lt;").replace(/>/g, "&gt;");
const DATA = rows.map((r) => [r.n, r.time, r.kind, catIx[r.topic], r.label, r.text, r.started.slice(0, 6).join(" · ") + (r.started.length > 6 ? ` · +${r.started.length - 6} more` : ""), r.link, r.s.map((x) => +x.toFixed(5)), r.img ? 1 : 0]);
const json = (o) => JSON.stringify(o).replace(/</g, "\\u003c").replace(/>/g, "\\u003e");
const D = 700, R = D / 2 - 4; // disk box and radius in px
// static hyperbolic grid: distance rings and geodesics perpendicular to the two axes (circles orthogonal to the rim)
let grid = "";
for (const rho of [1, 2, 3, 4]) grid += `<circle cx="${D / 2}" cy="${D / 2}" r="${(R * Math.tanh(rho / 2)).toFixed(2)}" fill="none" stroke="#e6e6e8" stroke-width="1"/>`;
for (const a of [-3, -2, -1, 1, 2, 3]) {
  const x0 = Math.tanh(Math.abs(a) / 2), c = (1 + x0 * x0) / (2 * x0), rr = Math.sqrt(c * c - 1), sg = Math.sign(a);
  grid += `<circle cx="${(D / 2 + sg * c * R).toFixed(2)}" cy="${D / 2}" r="${(rr * R).toFixed(2)}" fill="none" stroke="#efeff1" stroke-width="1"/>`;
  grid += `<circle cx="${D / 2}" cy="${(D / 2 + sg * c * R).toFixed(2)}" r="${(rr * R).toFixed(2)}" fill="none" stroke="#efeff1" stroke-width="1"/>`;
}
grid += `<line x1="${D / 2 - R}" x2="${D / 2 + R}" y1="${D / 2}" y2="${D / 2}" stroke="#cfcfd3" stroke-width="1"/><line y1="${D / 2 - R}" y2="${D / 2 + R}" x1="${D / 2}" x2="${D / 2}" stroke="#cfcfd3" stroke-width="1"/>`;
const svg = `<svg width="${D}" height="${D}" viewBox="0 0 ${D} ${D}" style="position: absolute; left: 0; top: 0; display: block" role="img" aria-label="Poincaré disk with rings at hyperbolic distance 1 to 4 from the centre and geodesics crossing the two axes"><defs><clipPath id="hdclip"><circle cx="${D / 2}" cy="${D / 2}" r="${R}"/></clipPath></defs><circle cx="${D / 2}" cy="${D / 2}" r="${R}" fill="#fafafa" stroke="#0b0b0c" stroke-width="1.5"/><g clip-path="url(#hdclip)">${grid}</g></svg>`;

const mono = "font-family: 'Geist Mono', ui-monospace, monospace; font-variant-numeric: tabular-nums";
const catRows = CATS.map((c) => `<div style="display: grid; grid-template-columns: 12px minmax(0, 1fr) 34px; column-gap: 8px; align-items: center; padding: 4px 0; border-bottom: 1px solid #e6e6e8"><span style="display: block; width: 10px; height: 10px; background: ${c.color}"></span><span style="font-size: 13px; line-height: 18px; color: #0b0b0c">${esc(c.name)}</span><span style="${mono}; font-size: 12px; color: #4b4b4f; text-align: right">${cnt[c.key]}</span></div>`).join("");
const compRows = comps.map((c) => `<div style="display: grid; grid-template-columns: 44px 150px 64px minmax(0, 1fr); column-gap: 12px; align-items: center; padding: 6px 0; border-bottom: 1px solid #e6e6e8"><span style="${mono}; font-size: 13px; font-weight: 600">PC${c.k}</span><span style="position: relative; display: block; height: 12px; background: #f3f3f4"><span style="position: absolute; left: 0; top: 0; bottom: 0; width: ${(c.share / 0.03 * 100).toFixed(1)}%; background: #0b0b0c"></span>${c.shufMax ? `<span title="highest of 20 shuffled runs" style="position: absolute; top: -3px; bottom: -3px; left: ${(c.shufMax / 100 / 0.03 * 100).toFixed(1)}%; width: 2px; background: #8a8a90"></span>` : ""}</span><span style="${mono}; font-size: 13px">${pct(c.share)}</span><span style="font-size: 12px; line-height: 16px; color: #4b4b4f"><b style="color: #0b0b0c; font-weight: 600">+</b> ${esc(c.top.join(", "))} &nbsp;<b style="color: #0b0b0c; font-weight: 600">−</b> ${esc(c.bottom.join(", "))}</span></div>`).join("");
const shapes = `<span style="display: flex; gap: 6px; align-items: center"><span style="display: block; width: 10px; height: 10px; border-radius: 50%; background: #4b4b4f"></span>Q · you asked (a question, no new session)</span><span style="display: flex; gap: 6px; align-items: center"><span style="display: block; width: 10px; height: 10px; background: #4b4b4f"></span>D · you decided or set a rule</span><span style="display: flex; gap: 6px; align-items: center"><span style="display: block; width: 11px; height: 10px; background: #4b4b4f; clip-path: polygon(50% 0, 100% 100%, 0 100%)"></span>A · started an agent task</span><span style="display: flex; gap: 6px; align-items: center"><span style="font-size: 18px; line-height: 10px; font-weight: 400; color: #4b4b4f">+</span>centre of a topic</span>`;

const html = `<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<title>Prompts on a hyperbolic disk</title>
<script src="./support.js"></script>
</head>
<body>
<x-dc>
<!--ds:lima-mc-1--><helmet>
<link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Geist:wght@400;500;600;700&amp;family=Geist+Mono:wght@400;500;600&amp;display=swap">
<style>
body{margin:0}
.hp-btn:hover{border-color:#cfcfd3 !important}
.hp-btn:focus-visible{outline:2px solid #0b0b0c;outline-offset:3px}
.hp-pt{transition: box-shadow .2s}
</style>
</helmet>
<div style="width: 100%; height: 1180px; box-sizing: border-box; padding: 32px 40px; background: #ffffff; font-family: Geist, 'Helvetica Neue', system-ui, sans-serif; color: #0b0b0c; display: flex; flex-direction: column; gap: 18px; overflow: hidden">
<!--stamp--><div style="font-size: 12px; line-height: 16px; color: #4b4b4f; border-bottom: 1px solid #e6e6e8; padding-bottom: 8px">Updated ${NOW} Vilnius time, ${T.day} · from all ${rows.length} prompts you typed to the orchestrator, ${stats.firstTime} to ${stats.lastTime} · data <span style="${mono}">board/hyper/hyper-topics.json</span> · check <span style="${mono}">board/HYPERBOLIC-PCA-CHECK.md</span> · <b style="color: #0b0b0c">notes ▶</b></div><!--/stamp-->
<div style="display: flex; flex-direction: column; gap: 6px"><span style="font-size: 12px; line-height: 16px; font-weight: 600; letter-spacing: 0.06em; color: #4b4b4f">YOUR PROMPTS · BY TOPIC · FIVE PRINCIPAL COMPONENTS ON A HYPERBOLIC DISK</span>
<h1 style="margin: 0; font-size: 22px; line-height: 28px; font-weight: 600">Where do your ${rows.length} prompts sit, seen from ten pairs of directions?</h1></div>
<div style="display: flex; flex-direction: column; gap: 8px"><div style="display: flex; align-items: center; gap: 10px; flex-wrap: wrap"><span style="font-size: 12px; font-weight: 600; letter-spacing: 0.06em; color: #4b4b4f">VIEW</span>
<div onClick="{{prev}}" class="hp-btn" tabindex="0" role="button" aria-label="previous pair" style="${mono}; font-size: 13px; padding: 5px 10px; border: 1px solid #e6e6e8; border-radius: 8px; cursor: pointer; user-select: none">◀</div>
<div style="display: flex; gap: 4px; flex-wrap: wrap; background: #fafafa; border: 1px solid #e6e6e8; border-radius: 10px; padding: 3px">
<sc-for list="{{pairs}}" as="b" hint-placeholder-count="10"><div onClick="{{b.pick}}" class="hp-btn" tabindex="0" role="button" style="{{b.style}}">{{b.label}} <span style="{{b.pctStyle}}">{{b.pct}}</span></div></sc-for>
</div>
<div onClick="{{next}}" class="hp-btn" tabindex="0" role="button" aria-label="next pair" style="${mono}; font-size: 13px; padding: 5px 10px; border: 1px solid #e6e6e8; border-radius: 8px; cursor: pointer; user-select: none">▶</div>
</div>
<div style="display: flex; gap: 6px 18px; flex-wrap: wrap; font-size: 12px; line-height: 16px; color: #4b4b4f; align-items: center"><div onClick="{{tour}}" class="hp-btn" tabindex="0" role="button" style="{{tourStyle}}">{{tourLabel}}</div>${shapes}<span style="color: #8a8a90">{{status}}</span></div></div>
<div style="display: flex; gap: 24px; align-items: flex-start">
<div style="position: relative; width: ${D}px; height: ${D}px; flex: none">
${svg}
<div style="position: absolute; inset: 0">
<sc-for list="{{cents}}" as="c" hint-placeholder-count="5"><div style="{{c.style}}"><span style="{{c.plus}}">+</span></div></sc-for>
<sc-for list="{{pts}}" as="p" hint-placeholder-count="20"><div class="hp-pt" onMouseEnter="{{p.enter}}" onMouseLeave="{{p.leave}}" onClick="{{p.pick}}" title="{{p.title}}" style="{{p.style}}"></div></sc-for>
<sc-for list="{{labels}}" as="l" hint-placeholder-count="10"><div style="{{l.style}}">{{l.text}}</div></sc-for>
<sc-for list="{{ends}}" as="e" hint-placeholder-count="4"><div style="{{e.style}}"><b style="${mono}; font-weight: 600; color: #0b0b0c">{{e.head}}</b> {{e.words}}</div></sc-for>
</div>
</div>
<div style="flex: 1 1 auto; min-width: 0; display: flex; flex-direction: column; gap: 14px">
<div style="border: 1px solid #e6e6e8; border-radius: 12px; padding: 14px 16px; min-height: 300px; box-sizing: border-box; display: flex; flex-direction: column; gap: 8px">
<sc-if value="{{noSel}}" hint-placeholder-val="{{ true }}"><span style="font-size: 12px; font-weight: 600; letter-spacing: 0.06em; color: #4b4b4f">PROMPT</span><span style="font-size: 14px; line-height: 20px; color: #4b4b4f">Point at a mark to read the prompt. Click it to keep it here, with a link to what came of it.</span></sc-if>
<sc-if value="{{hasSel}}" hint-placeholder-val="{{ false }}">
<div style="display: flex; justify-content: space-between; align-items: baseline; gap: 8px"><span style="{{sel.catStyle}}">{{sel.label}}</span><span style="${mono}; font-size: 12px; color: #4b4b4f; white-space: nowrap">{{sel.time}}</span></div>
<span style="font-size: 12px; line-height: 16px; color: #4b4b4f">{{sel.kindText}} · {{sel.topicName}} · {{sel.pinText}}</span>
<div style="font-size: 13px; line-height: 19px; color: #0b0b0c; max-height: 160px; overflow: hidden">“{{sel.text}}”</div>
<sc-if value="{{sel.hasStarted}}" hint-placeholder-val="{{ false }}"><span style="font-size: 12px; line-height: 16px; color: #4b4b4f"><b style="color: #0b0b0c; font-weight: 600">Sessions started:</b> {{sel.started}}</span></sc-if>
<span style="${mono}; font-size: 11px; line-height: 15px; color: #8a8a90">{{sel.coords}}</span>
<sc-if value="{{sel.hasLink}}" hint-placeholder-val="{{ false }}"><a href="{{sel.link}}" target="_blank" rel="noopener" style="align-self: flex-start; font-size: 14px; font-weight: 600; color: #0b0b0c; text-decoration: none; border: 1px solid #0b0b0c; border-radius: 8px; padding: 6px 12px">{{sel.linkText}} ↗</a></sc-if>
<sc-if value="{{sel.noLink}}" hint-placeholder-val="{{ false }}"><span style="font-size: 12px; color: #8a8a90">No page of its own: the result is in the project files.</span></sc-if>
</sc-if>
</div>
<div style="display: flex; flex-direction: column"><span style="font-size: 12px; font-weight: 600; letter-spacing: 0.06em; color: #4b4b4f; padding-bottom: 4px">TOPICS · prompts in each</span>${catRows}</div>
</div>
</div>
<div style="display: flex; flex-direction: column"><span style="font-size: 12px; font-weight: 600; letter-spacing: 0.06em; color: #4b4b4f; padding-bottom: 4px">FIVE COMPONENTS · share of the variation in wording (grey tick = best of 20 shuffled runs) · words at each end</span>${compRows}</div>
</div>
</x-dc>
<script type="text/x-dc" data-dc-script data-props='{"$preview":{"width":1200,"height":1180}}'>
class Component extends DCLogic {
constructor(props) { super(props); this.state = { pair: 0, hover: -1, pin: -1, tick: 0, touring: false };
  this.D = ${json(DATA)};
  this.CATS = ${json(CATS)};
  this.COMP = ${json(comps.map((c) => ({ share: c.share, top: c.top.slice(0, 3), bottom: c.bottom.slice(0, 3) })))};
  this.PAIRS = ${json(PAIRS)};
  this.S = ${SCALE.toFixed(6)}; this.R = ${R}; this.C = ${D / 2}; this.MS = 1800;
  this.cur = this.target(0); this.anim = null; this.labelsCache = null; }
componentWillUnmount() { this.dead = true; if (this.tourTimer) clearInterval(this.tourTimer); }
// screen places for pair k: the 135 prompts, then the five topic centres (mean in the flat plane, then the disk map)
target(k) { const p = this.PAIRS[k]; const w = this.D.map((d) => [d[8][p[0]], d[8][p[1]]]);
  const cen = this.CATS.map((c, ci) => { let u = 0, v = 0, m = 0; this.D.forEach((d, i) => { if (d[3] === ci) { u += w[i][0]; v += w[i][1]; m++; } }); return [u / m, v / m]; });
  return w.concat(cen).map((q) => this.disk(q[0], q[1])); }
go(k) {
  k = ((k % 10) + 10) % 10; if (k === this.state.pair && !this.anim) return;
  const from = this.positions(), to = this.target(k), t0 = (typeof performance !== 'undefined' ? performance.now() : Date.now());
  this.anim = { from, to, t0 }; this.labelsCache = null; this.setState({ pair: k });
  const step = () => { if (this.dead || !this.anim) return; const now = (typeof performance !== 'undefined' ? performance.now() : Date.now());
    if (now - this.anim.t0 >= this.MS) { this.cur = this.anim.to; this.anim = null; this.setState({ tick: this.state.tick + 1 }); return; }
    this.setState({ tick: this.state.tick + 1 }); requestAnimationFrame(step); };
  requestAnimationFrame(step);
}
positions() {
  if (!this.anim) return this.cur;
  const now = (typeof performance !== 'undefined' ? performance.now() : Date.now()); let t = Math.min(1, (now - this.anim.t0) / this.MS);
  const e = (1 - Math.cos(Math.PI * t)) / 2; // sine ease in and out
  return this.anim.from.map((f, i) => f.map((x, j) => x + (this.anim.to[i][j] - x) * e)); // straight glide on screen, eased
}
// Poincaré disk: a point w of the flat PCA plane goes to z = tanh(S|w|/2) w/|w|, so its hyperbolic distance from the centre is S|w|
disk(u, v) { const r = Math.hypot(u, v); if (r === 0) return [this.C, this.C, 0]; const z = Math.tanh(this.S * r / 2); return [this.C + this.R * z * u / r, this.C - this.R * z * v / r, z]; }
renderVals() {
  const st = this.state, all = this.positions(), moving = !!this.anim, mono = "font-family: 'Geist Mono', ui-monospace, monospace; font-variant-numeric: tabular-nums";
  const sel = st.hover >= 0 ? st.hover : st.pin;
  const XY = all.slice(0, this.D.length), CXY = all.slice(this.D.length);
  const pts = this.D.map((d, i) => { const [x, y, z] = XY[i]; const col = this.CATS[d[3]].color; const sz = Math.max(5, 13 * (1 - z * z) + 3);
    const shape = d[2] === 'Q' ? 'border-radius: 50%' : d[2] === 'D' ? 'border-radius: 1px' : 'clip-path: polygon(50% 0, 100% 100%, 0 100%)';
    const on = i === sel, dim = sel >= 0 && !on;
    return { title: d[4] + ' · ' + d[1],
      style: 'position: absolute; left: ' + (x - sz / 2).toFixed(1) + 'px; top: ' + (y - sz / 2).toFixed(1) + 'px; width: ' + sz.toFixed(1) + 'px; height: ' + sz.toFixed(1) + 'px; background: ' + col + '; ' + shape + '; cursor: pointer; opacity: ' + (dim ? 0.45 : 0.92) + (on && d[2] !== 'A' ? '; box-shadow: 0 0 0 2px #ffffff, 0 0 0 4px ' + col : '') + (on ? '; z-index: 3; transform: scale(1.6)' : ''),
      enter: () => this.setState({ hover: i }), leave: () => this.setState({ hover: -1 }), pick: () => this.setState({ pin: st.pin === i ? -1 : i }) }; });
  // category centres: mean of the members in the flat plane, then the same disk map
  const cents = this.CATS.map((c, ci) => { const [x, y] = CXY[ci];
    return { style: 'position: absolute; left: ' + (x - 15).toFixed(1) + 'px; top: ' + (y - 17).toFixed(1) + 'px; width: 30px; height: 30px; display: flex; align-items: center; justify-content: center; pointer-events: none; z-index: 2', plus: 'font-size: 40px; line-height: 30px; font-weight: 300; color: ' + c.color + '; text-shadow: 0 0 3px #ffffff, 0 0 3px #ffffff' }; });
  // labels: none while moving; when still, greedy from the centre outward, skipping any that would overlap
  let labels = [];
  if (!moving) {
    if (!this.labelsCache) { const out = []; const marks = XY.map((q, j) => { const sz = Math.max(5, 13 * (1 - q[2] * q[2]) + 3); return [q[0] - sz / 2, q[1] - sz / 2, sz, sz, j]; });
      const C = this.C, Dd = 2 * this.C; const placed = [[0, C + 4, 250, 20], [Dd - 250, C + 4, 250, 20], [C, 0, 250, 20], [C, Dd - 20, 250, 20]]; // the four axis-end captions
      const order = this.D.map((d, i) => i).sort((a, b) => XY[a][2] - XY[b][2]);
      for (const i of order) { const d = this.D[i], [x, y, z] = XY[i]; if (z > 0.93) continue; const w = d[4].length * 6.1 + 6, h = 15;
        for (const side of [1, -1]) { const bx = side > 0 ? x + 8 : x - 8 - w, by = y - h / 2; const dx = bx + w / 2 - this.C, dy = by + h / 2 - this.C;
          if (Math.hypot(Math.max(Math.abs(bx - this.C), Math.abs(bx + w - this.C)), dy) > this.R - 4) continue;
          const hit = (b) => bx < b[0] + b[2] + 3 && bx + w + 3 > b[0] && by < b[1] + b[3] + 1 && by + h + 1 > b[1];
          if (placed.some(hit) || marks.some((m) => m[4] !== i && hit(m))) continue;
          placed.push([bx, by, w, h]); out.push({ i, bx, by }); break; } }
      this.labelsCache = out; }
    labels = this.labelsCache.map((o) => ({ text: this.D[o.i][4], style: 'position: absolute; left: ' + o.bx.toFixed(1) + 'px; top: ' + o.by.toFixed(1) + 'px; font-size: 11px; line-height: 15px; white-space: nowrap; pointer-events: none; text-shadow: 0 0 2px #fafafa, 0 0 2px #fafafa, 0 0 3px #fafafa; color: ' + (sel >= 0 && o.i !== sel ? '#8a8a90' : '#4b4b4f') + '; z-index: 1' }));
  }
  if (sel >= 0) { const [x, y] = XY[sel]; const d = this.D[sel]; labels = labels.filter((l) => l.text !== d[4]).concat([{ text: d[4], style: 'position: absolute; left: ' + (x + 12).toFixed(1) + 'px; top: ' + (y - 10).toFixed(1) + 'px; font-size: 12px; line-height: 18px; font-weight: 600; white-space: nowrap; pointer-events: none; color: #ffffff; background: #0b0b0c; border-radius: 6px; padding: 1px 7px; z-index: 4' }]); }
  // axis ends: the words that weigh most at each end of the two components on view (they change with the pair)
  const p = this.PAIRS[st.pair], A = this.COMP[p[0]], B = this.COMP[p[1]];
  const box = 'position: absolute; font-size: 11px; line-height: 14px; color: #4b4b4f; background: rgba(255,255,255,0.9); padding: 1px 4px; pointer-events: none; z-index: 2; white-space: nowrap';
  const ends = [
    { head: 'PC' + (p[0] + 1) + ' +', words: A.top.join(', '), style: box + '; right: 6px; top: ' + (this.C + 6) + 'px' },
    { head: 'PC' + (p[0] + 1) + ' −', words: A.bottom.join(', '), style: box + '; left: 6px; top: ' + (this.C + 6) + 'px' },
    { head: 'PC' + (p[1] + 1) + ' +', words: B.top.join(', '), style: box + '; left: ' + (this.C + 8) + 'px; top: 2px' },
    { head: 'PC' + (p[1] + 1) + ' −', words: B.bottom.join(', '), style: box + '; left: ' + (this.C + 8) + 'px; bottom: 2px' } ];
  const pairs = this.PAIRS.map((q, k) => { const on = k === st.pair;
    return { label: 'PC' + (q[0] + 1) + '×PC' + (q[1] + 1), pct: (100 * (this.COMP[q[0]].share + this.COMP[q[1]].share)).toFixed(1) + '%', pick: () => this.go(k),
      pctStyle: mono + '; font-size: 11px; color: ' + (on ? '#4b4b4f' : '#8a8a90'),
      style: mono + '; font-size: 12px; line-height: 16px; padding: 5px 8px; border-radius: 7px; cursor: pointer; user-select: none; border: 1px solid ' + (on ? '#e6e6e8' : 'transparent') + '; background: ' + (on ? '#ffffff' : 'transparent') + '; color: ' + (on ? '#0b0b0c' : '#4b4b4f') + '; font-weight: ' + (on ? 600 : 400) + (on ? '; box-shadow: 0 1px 2px rgba(0,0,0,0.08)' : '') }; });
  const tour = () => { if (this.tourTimer) { clearInterval(this.tourTimer); this.tourTimer = null; this.setState({ touring: false }); } else { this.go(this.state.pair + 1); this.tourTimer = setInterval(() => this.go(this.state.pair + 1), 4500); this.setState({ touring: true }); } };
  let s = null;
  if (sel >= 0) { const d = this.D[sel], c = this.CATS[d[3]];
    s = { label: d[4], time: d[1] + ' Vilnius', text: d[5], started: d[6], hasStarted: !!d[6], link: d[7], hasLink: !!d[7], noLink: !d[7],
      linkText: /#page-/.test(d[7]) ? 'Open that board page' : /4Cuw8QSFQ5ZkRrg4c92j2b/.test(d[7]) ? 'Open the board' : 'Open what came of it',
      kindText: d[2] === 'Q' ? 'You asked' : d[2] === 'D' ? 'You decided' : 'Started agent work', topicName: c.name, pinText: st.pin === sel ? 'kept (click again to let go)' : 'click to keep',
      catStyle: 'font-size: 15px; line-height: 20px; font-weight: 600; color: ' + c.color,
      coords: d[8].map((x, k) => 'PC' + (k + 1) + ' ' + (x >= 0 ? '+' : '−') + Math.abs(x).toFixed(2)).join('  ') + (d[9] ? '  · with a screenshot' : '') }; }
  return { pts, cents, labels, ends, pairs, prev: () => this.go(this.state.pair - 1), next: () => this.go(this.state.pair + 1), tour,
    tourLabel: st.touring ? '■ Stop tour' : '▶ Tour all ten', tourStyle: "font-size: 13px; padding: 5px 12px; border-radius: 8px; cursor: pointer; user-select: none; border: 1px solid #0b0b0c; " + (st.touring ? 'background: #0b0b0c; color: #ffffff' : 'background: #ffffff; color: #0b0b0c'),
    status: moving ? 'moving…' : 'PC' + (p[0] + 1) + ' across, PC' + (p[1] + 1) + ' up · together ' + (100 * (A.share + B.share)).toFixed(1) + '% of the variation',
    sel: s || {}, hasSel: !!s, noSel: !s };
}
}
</script>
</body>
</html>
`;
fs.mkdirSync(path.join(__dirname, "out"), { recursive: true });
fs.writeFileSync(path.join(__dirname, "out", "HyperTopics.dc.html"), html);
fs.mkdirSync(path.join(__dirname, "test"), { recursive: true });
if (fs.existsSync(path.join(__dirname, "test", "support-test.js"))) fs.writeFileSync(path.join(__dirname, "test", "HyperTopics-test.html"), html.replace('<script src="./support.js"></script>', () => "<script>" + fs.readFileSync(path.join(__dirname, "test", "support-test.js"), "utf8") + "</script>"));
console.log("frame", html.length, "bytes; scale", SCALE.toFixed(3), "p85", p85.toFixed(4));
console.log(JSON.stringify({ cnt, kinds, baseRate, loo5, looPairs }, null, 0));
