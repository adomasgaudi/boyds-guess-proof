// Builds the RecordRace.dc.html board frame from race-data.json (made by extract.js).
// Usage: node board/race/build-race.js <out.html> <HH:MM Vilnius now>
// Bar race: cumulative WORKING minutes per agent session, split by activity (from the gaps between log events; > 5 min = idle).
// Line race: cumulative findings per area, each dated by the first write of its source file in the session logs.
const fs = require("fs"), path = require("path");
const [OUT, NOW] = process.argv.slice(2);
const D = require("./race-data.json");
const T0 = 15 * 60 + 30; // 15:30 Vilnius
const [nh, nm] = NOW.split(":").map(Number);
const TN = nh * 60 + nm - T0; // minutes on the clock
const vmin = (iso) => { const d = new Date(iso); return d.getUTCHours() * 60 + d.getUTCMinutes() + 120 - T0; }; // Vilnius = UTC+2

// ---------- bar race data ----------
const nice = (t) => t.replace(/^Godel - /, "").replace(/^Gödel(ian)? incompleteness and /i, "Early chat: ").replace(/^Orchestrator - Godel$/, "Orchestrator");
const MOD = { "claude-opus-5-5": "Opus", "claude-fable-5-2": "Fable", "claude-sonnet-5-5": "Sonnet", "claude-haiku-5-5": "Haiku" };
const CATS = [["writing files", "#1b1c20"], ["running code and commands", "#0072b2"], ["reading and searching", "#56b4e9"], ["browser and board", "#009e73"], ["delegating to agents", "#cc79a7"], ["thinking and replying", "#c4c2bb"]];
const r2 = (x) => Math.round(x * 100) / 100;
const bars = D.sessions.map((s) => {
  const w = {}; // Vilnius minute index -> 6 fractions (sparse)
  for (const [k, v] of Object.entries(s.work)) { const m = +k + 120 - T0; if (m < 0 || m > TN) continue; w[m] = v.map(r2); }
  const acts = s.acts.map(([k, t]) => [+k + 120 - T0, t]).filter(([m]) => m >= 0 && m <= TN);
  const tot = Object.values(w).reduce((a, v) => a + v.reduce((p, q) => p + q, 0), 0);
  return { n: nice(s.title), m: MOD[s.model] || s.model, w, a: acts, tot };
}).filter((b) => b.tot >= 0.5).sort((a, b) => b.tot - a.tot);
const totalMin = bars.reduce((a, b) => a + b.tot, 0);
bars.forEach((b) => delete b.tot);

// ---------- line race data ----------
const AREAS = [
  ["Explorations", /^explore\//, "#0072b2"],
  ["Core mathematics", /^math\//, "#1b1c20"],
  ["Reviews and rethinks", /^(review|rethink|audit)\//, "#009e73"],
  ["Literature and research", /^(lit|research|insights)\//, "#cc79a7"],
  ["Paper and write-up", /^(paper\/|WRITEUP)/, "#8a5a00"],
  ["Ledger, plan, handoff", /^(ledger\/|PLAN|HANDOFF)/, "#8a877f"],
  ["Lean and tooling", /^(lean|tooling)\//, "#56b4e9"],
];
const left = [];
const lines = AREAS.map(([name, re, col]) => ({ name, col, ev: [] }));
for (const f of D.findings) {
  const a = AREAS.findIndex(([, re]) => re.test(f.file || ""));
  if (!f.born || a < 0) { left.push(f.n); continue; }
  const m = Math.max(0, vmin(f.born));
  const own = !/external/.test(f.kind || "");
  lines[a].ev.push([m, own && f.S + f.I >= 2 ? f.S + f.I : 0, f.n]);
}
for (const l of lines) l.ev.sort((x, y) => x[0] - y[0]);
const nFind = lines.reduce((a, l) => a + l.ev.length, 0);
// decisions from the Record's own list (board/gen2/build-record.js R), Vilnius time
const DEC = [["16:23", "Stop trying to beat Gödel; write up"], ["16:51", "Drop Dimitrov as a Lean target"], ["17:07", "Drop the Weyl target"], ["17:35", "Dimitrov constant becomes the lead"]]
  .map(([h, t]) => { const [a, b] = h.split(":").map(Number); return { m: a * 60 + b - T0, h, t }; });

// ---------- layout constants ----------
const BW = 1120, NAMEW = 230, ROWH = 42, TOP = 10, BARMAX = 640; // bar area
const LW = 1120, LH = 470, PL = 48, PR = 210, PT = 16, PB = 34; // line chart (PR leaves room for end labels)
const hm = (m) => { const v = m + T0; return String(Math.floor(v / 60)).padStart(2, "0") + ":" + String(v % 60).padStart(2, "0"); };
const gx = (m) => PL + (m / TN) * (LW - PL - PR);
// static axis parts of the line chart
let axis = "";
for (let m = 30; m <= TN; m += 30) { const x = gx(m).toFixed(1); axis += `<line x1="${x}" y1="${PT}" x2="${x}" y2="${LH - PB}" stroke="#ebe9e3" stroke-width="1"></line><text x="${x}" y="${LH - PB + 18}" font-size="12" fill="#575a63" text-anchor="middle">${hm(m)}</text>`; }
for (const d of DEC) { const x = gx(d.m).toFixed(1); axis += `<line x1="${x}" y1="${PT}" x2="${x}" y2="${LH - PB}" stroke="#575a63" stroke-width="1" stroke-dasharray="3 3"></line>`; }
const esc = (s) => String(s).replace(/&/g, "&amp;").replace(/</g, "&lt;").replace(/>/g, "&gt;");
const decLabels = DEC.map((d, i) => `<div style="position: absolute; left: ${(gx(d.m) + 4).toFixed(0)}px; top: ${PT + 2 + i * 17}px; font-size: 11px; line-height: 15px; color: #3a3c42; background: rgba(251,250,247,0.85); padding: 0 3px; white-space: nowrap">${d.h} ${esc(d.t)}</div>`).join("");
const paths = lines.map((l, i) => `<path d="{{lp.p${i}}}" fill="none" stroke="${l.col}" stroke-width="${i < 2 ? 3 : 2}" stroke-linejoin="round"></path><path d="{{lp.d${i}}}" fill="${l.col}" stroke="#fbfaf7" stroke-width="1"></path>`).join("");
const gridY = `<path d="{{lp.grid}}" fill="none" stroke="#ebe9e3" stroke-width="1"></path>`;

const DATA = { TN, T0, cats: CATS, bars, lines: lines.map((l) => ({ n: l.name, c: l.col, e: l.ev })) };
const stampTime = NOW;
const html = `<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<title>Record race</title>
<script src="./support.js"></script>
</head>
<body>
<x-dc>
<helmet>
<link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600&amp;family=IBM+Plex+Mono:wght@400;500;600&amp;display=swap">
<style>
body{margin:0}
button{font:inherit;cursor:pointer}
button:focus-visible,input:focus-visible{outline:2px solid #1b1c20;outline-offset:2px}
a{color:#0b4a86}a:hover{color:#1b1c20}
input[type=range]{accent-color:#0072b2}
</style>
</helmet>
<div style="width: 100%; min-height: 1780px; box-sizing: border-box; padding: 28px 40px; background: #fbfaf7; font-family: Inter, 'Helvetica Neue', system-ui, sans-serif; color: #1b1c20; display: flex; flex-direction: column; gap: 16px">
<div style="font-size: 12px; line-height: 16px; color: #575a63; border-bottom: 1px solid #ebe9e3; padding-bottom: 6px">Updated ${stampTime} Vilnius time, 8 Dec · from the Claude Code session logs of this project (every message's output tokens and file writes, timestamps converted from UTC) and FINDINGS.md (${D.findings.length} rows) · built by board/race/extract.js and build-race.js · all times Vilnius · mockup</div>
<div style="display: flex; align-items: baseline; gap: 16px; flex-wrap: wrap">
<h1 style="margin: 0; font-size: 30px; line-height: 36px; font-weight: 600">The day as a race</h1>
<span style="font-size: 15px; line-height: 22px; color: #3a3c42">The same day as the <a href="Record.dc.html">Record</a>, replayed from 15:30 to ${NOW}: what each agent spent its time on, and where the findings came from.</span>
</div>
<div style="display: flex; align-items: center; gap: 18px; flex-wrap: wrap; border: 3px solid #0072b2; background: #ffffff; padding: 12px 18px">
<button type="button" onClick="{{toggle}}" aria-label="{{playLabel}}" style="min-width: 108px; height: 44px; padding: 0 16px; border: 0; background: #0072b2; color: #ffffff; font-size: 16px; font-weight: 600; border-radius: 2px">{{playText}}</button>
<span style="font-family: 'IBM Plex Mono', monospace; font-size: 40px; line-height: 44px; font-weight: 600; letter-spacing: -0.01em">{{clock}}</span>
<span style="font-size: 12px; line-height: 16px; color: #575a63">Vilnius<br>8 Dec 2026</span>
<label for="scrub" style="position: absolute; left: -9999px">Clock</label>
<input id="scrub" type="range" min="0" max="${TN}" step="1" value="{{tInt}}" onChange="{{scrub}}" onInput="{{scrub}}" style="flex: 1 1 360px; min-width: 240px; height: 32px">
<div style="display: flex; gap: 6px"><sc-for list="{{speeds}}" as="s" hint-placeholder-count="3"><button type="button" onClick="{{s.pick}}" style="{{s.style}}">{{s.label}}</button></sc-for></div>
</div>
<div style="font-size: 12px; line-height: 16px; color: #575a63; margin-top: -8px">On the canvas this frame shows the end of the day. To watch it run: select the frame and press Play (or open it full screen), then the blue Play button. Drag the slider to scrub.</div>

<section style="display: flex; flex-direction: column; gap: 8px; background: #ffffff; border: 1px solid #d8d6cf; padding: 18px 20px">
<div style="display: flex; align-items: baseline; gap: 14px; flex-wrap: wrap"><h2 style="margin: 0; font-size: 20px; line-height: 26px; font-weight: 600">1 · Bar race: time each agent spent working, and on what</h2><span style="font-size: 14px; color: #3a3c42">{{totalText}}</span></div>
<div style="font-size: 12px; line-height: 17px; color: #575a63">Minutes each agent session was actually working, read from its log: the time between consecutive events, where a gap over 5 minutes counts as idle, and so does waiting for a message from you or from another session. Composing a tool call counts as that tool's activity (writing a file's text is "writing files"). Subagents are inside their parent's "delegating" time. Top 12 of ${bars.length} sessions; under each bar, what the agent was doing at the clock time. <span style="background: #e69f00; color: #1b1c20; padding: 0 4px; box-shadow: inset 0 0 0 1px #1b1c20">Fable</span> sessions have an orange outline.</div>
<div style="display: flex; gap: 6px 16px; flex-wrap: wrap; font-size: 12px; line-height: 18px"><sc-for list="{{legend}}" as="g" hint-placeholder-count="6"><span style="display: inline-flex; align-items: center; gap: 5px"><span style="{{g.sw}}"></span><span>{{g.label}}</span><span style="font-family: 'IBM Plex Mono', monospace; color: #575a63">{{g.share}}</span></span></sc-for></div>
<div style="position: relative; height: ${TOP + 12 * ROWH + 6}px; overflow: hidden">
<sc-for list="{{bars}}" as="b" hint-placeholder-count="12">
<div style="{{b.row}}">
<span style="{{b.nameStyle}}">{{b.name}}<span style="{{b.tag}}">{{b.model}}</span></span>
<span style="display: flex; flex-direction: column; gap: 3px; min-width: 0; flex: 1 1 auto">
<span style="display: flex; align-items: center; height: 18px"><span style="{{b.barBox}}"><sc-for list="{{b.segs}}" as="sg" hint-placeholder-count="3"><span style="{{sg}}"></span></sc-for></span><span style="font-family: 'IBM Plex Mono', monospace; font-size: 13px; font-weight: 500; padding-left: 8px; white-space: nowrap">{{b.val}}</span></span>
<span style="{{b.doingStyle}}">{{b.doing}}</span>
</span>
</div>
</sc-for>
</div>
<div style="font-family: 'IBM Plex Mono', monospace; font-size: 13px; color: #575a63">{{leaderText}}</div>
</section>

<section style="display: flex; flex-direction: column; gap: 8px; background: #ffffff; border: 1px solid #d8d6cf; padding: 18px 20px">
<div style="display: flex; align-items: baseline; gap: 14px; flex-wrap: wrap"><h2 style="margin: 0; font-size: 20px; line-height: 26px; font-weight: 600">2 · Line race: findings by where they came from</h2><span style="font-size: 14px; color: #3a3c42">{{findText}}</span></div>
<div style="font-size: 12px; line-height: 17px; color: #575a63">Cumulative findings in FINDINGS.md, grouped by the folder of their source file and dated when that file was first written (a finding cannot be older than its file; the log harvested most rows later). Dots: our own findings with weight S + I ≥ 2, bigger = heavier. Dashed lines: your decisions from the Record. ${left.length ? left.length + " row left out (no source file: " + left.join(", ") + ")." : ""}</div>
<div style="position: relative; width: ${LW}px; height: ${LH}px">
<svg width="${LW}" height="${LH}" viewBox="0 0 ${LW} ${LH}" role="img" aria-label="Cumulative findings per area over the day" style="position: absolute; left: 0; top: 0">
${gridY}
${axis}
<line x1="${PL}" y1="${LH - PB}" x2="${LW - PR}" y2="${LH - PB}" stroke="#575a63" stroke-width="1"></line>
${paths}
<line x1="{{lp.cx}}" y1="${PT}" x2="{{lp.cx}}" y2="${LH - PB}" stroke="#0072b2" stroke-width="2"></line>
</svg>
${decLabels}
<sc-for list="{{yTicks}}" as="y" hint-placeholder-count="5"><div style="{{y.style}}">{{y.v}}</div></sc-for>
<sc-for list="{{ends}}" as="e" hint-placeholder-count="7"><div style="{{e.style}}"><span style="{{e.sw}}"></span><span>{{e.name}}</span><span style="font-family: 'IBM Plex Mono', monospace; font-weight: 600">{{e.v}}</span></div></sc-for>
</div>
</section>

<section style="display: flex; flex-direction: column; gap: 6px; border-top: 1px solid #d8d6cf; padding-top: 12px">
<h2 style="margin: 0; font-size: 16px; line-height: 22px; font-weight: 600">What else could be raced (from the same sources)</h2>
<ul style="margin: 0; padding-left: 20px; font-size: 13px; line-height: 20px; color: #3a3c42">
<li>Findings weighted by value (sum of 10^(S+I)): honest by FINDINGS.md's own scale, but one row counting solved Lean benchmark problems (F227, S + I = 3, worth about 1,000 rows of weight 0) outweighs all the rest, so that race is a single jump at 17:01.</li>
<li>Tokens: output tokens each agent wrote (the first version of this mockup raced these; the user preferred time).</li>
<li>Leads rising and dying: each research target as a line of findings that stops when it is dropped (Lean Dimitrov 16:51, Weyl 17:07) while the Dimitrov constant climbs.</li>
<li>Models: Opus, Fable, Sonnet, Haiku tokens as four lines, or all token kinds including cache reads, against the weekly subscription window.</li>
</ul>
</section>
</div>
</x-dc>
<script type="text/x-dc" data-dc-script data-props='{"$preview":{"width":1200,"height":1780}}'>
const RD = ${JSON.stringify(DATA)};
const RBW = ${BW}, RNAMEW = ${NAMEW}, RROWH = ${ROWH}, RTOP = ${TOP}, RBARMAX = ${BARMAX};
// cumulative minutes per category per clock minute, built once
const RCUM = RD.bars.map((b) => { const out = []; const acc = [0, 0, 0, 0, 0, 0]; for (let m = 0; m <= RD.TN; m++) { const v = b.w[m]; if (v) for (let k = 0; k < 6; k++) acc[k] += v[k]; out.push(acc.slice()); } return out; });
const RLW = ${LW}, RLH = ${LH}, RPL = ${PL}, RPR = ${PR}, RPT = ${PT}, RPB = ${PB};
class Component extends DCLogic {
constructor(p) { super(p); this.state = { t: RD.TN, playing: false, speed: 1 }; }
componentWillUnmount() { this.stop(); }
stop() { if (this.timer) { clearInterval(this.timer); this.timer = null; } }
play() {
 this.stop();
 if (this.state.t >= RD.TN) this.setState({ t: 0 });
 this.timer = setInterval(() => {
  const t = Math.min(RD.TN, this.state.t + 0.25 * this.state.speed);
  this.setState({ t, playing: t < RD.TN });
  if (t >= RD.TN) this.stop();
 }, 50);
 this.setState({ playing: true });
}
renderVals() {
 const TN = RD.TN, t = Math.max(0, Math.min(TN, this.state.t)), i0 = Math.floor(t), fr = t - i0, i1 = Math.min(TN, i0 + 1);
 const at = (c) => c[i0] + (c[i1] - c[i0]) * fr;
 const hm = (m) => { const v = Math.floor(m) + RD.T0; return String(Math.floor(v / 60)).padStart(2, '0') + ':' + String(v % 60).padStart(2, '0'); };
 const fmtMin = (x) => x >= 60 ? Math.floor(x / 60) + ' h ' + String(Math.round(x % 60)).padStart(2, '0') + ' min' : Math.round(x) + ' min';
 const lerp = (c) => c[i0].map((v, k) => v + (c[i1][k] - v) * fr);
 const vals = RD.bars.map((b, i) => { const cat = lerp(RCUM[i]); const v = cat.reduce((p, q) => p + q, 0); const recent = v - RCUM[i][Math.max(0, i0 - 5)].reduce((p, q) => p + q, 0); return { b, i, cat, v, act: recent > 0.2 }; });
 const order = vals.slice().sort((a, b) => b.v - a.v || a.i - b.i);
 const rank = new Map(order.map((x, r) => [x.i, r]));
 const max = Math.max(1, order[0].v);
 const anim = this.state.playing ? 'transition: top 350ms ease, opacity 350ms ease;' : '';
 const bars = vals.map((x) => {
  const r = rank.get(x.i), shown = r < 12 && x.v > 0;
  const fable = x.b.m === 'Fable';
  const W = (x.v / max) * RBARMAX;
  const segs = x.cat.map((c, k) => 'display: block; height: 100%; flex: none; width: ' + (x.v > 0 ? (c / x.v) * W : 0).toFixed(1) + 'px; background: ' + RD.cats[k][1] + ';').filter((st, k) => x.cat[k] > 0);
  let last = null; for (const a of x.b.a) { if (a[0] <= t) last = a; else break; }
  const now = last && t - last[0] <= 5 && x.act;
  return {
   row: 'position: absolute; left: 0; right: 0; height: ' + (RROWH - 4) + 'px; top: ' + (RTOP + Math.min(r, 12) * RROWH) + 'px; display: flex; align-items: flex-start; opacity: ' + (shown ? 1 : 0) + '; ' + anim,
   nameStyle: 'width: ' + RNAMEW + 'px; flex: none; padding-right: 10px; box-sizing: border-box; text-align: right; font-size: 13px; line-height: 18px; white-space: nowrap; overflow: hidden; text-overflow: ellipsis;' + (fable ? ' font-weight: 600;' : ''),
   name: x.b.n,
   barBox: 'display: flex; height: 18px; width: ' + W.toFixed(1) + 'px; flex: none;' + (fable ? ' box-shadow: 0 0 0 2px #e69f00;' : ''),
   segs,
   val: fmtMin(x.v),
   doing: last ? (now ? 'now: ' : 'last: ') + last[1] : '',
   doingStyle: 'font-size: 11px; line-height: 14px; white-space: nowrap; overflow: hidden; text-overflow: ellipsis; max-width: 860px; ' + (now ? 'color: #0b4a86;' : 'color: #8a877f;'),
   model: x.b.m === 'Opus' ? '' : x.b.m,
   tag: x.b.m === 'Opus' ? 'display: none;' : 'margin-left: 6px; font-size: 11px; padding: 0 4px; ' + (fable ? 'background: #e69f00; color: #1b1c20; box-shadow: inset 0 0 0 1px #1b1c20;' : 'color: #575a63; border: 1px solid #d8d6cf;')
  };
 });
 const total = vals.reduce((a, x) => a + x.v, 0);
 const catTot = [0, 0, 0, 0, 0, 0]; vals.forEach((x) => x.cat.forEach((c, k) => (catTot[k] += c)));
 const legend = RD.cats.map(([label, col], k) => ({ label, sw: 'display: inline-block; width: 12px; height: 12px; background: ' + col + ';', share: total > 0 ? Math.round((catTot[k] / total) * 100) + '%' : '' }));
 const running = vals.filter((x) => x.act).length;
 const lead = order[0];
 // lines
 const gx = (m) => RPL + (m / TN) * (RLW - RPL - RPR);
 const counts = RD.lines.map((l) => l.e.filter((e) => e[0] <= t).length);
 const ymax = Math.max(10, Math.ceil(Math.max.apply(null, counts) * 1.12 / 10) * 10);
 const gy = (v) => RLH - RPB - (v / ymax) * (RLH - RPB - RPT - 40);
 const lp = { cx: gx(t).toFixed(1) };
 const ends = [];
 RD.lines.forEach((l, k) => {
  let n = 0, d = 'M' + RPL + ' ' + gy(0).toFixed(1), dots = '';
  for (const e of l.e) {
   if (e[0] > t) break;
   const x = gx(e[0]).toFixed(1);
   d += ' H' + x + ' V' + gy(n + 1).toFixed(1);
   n++;
   if (e[1] >= 2) { const r = 2 + e[1] * 1.5, y = gy(n); dots += 'M' + (+x - r) + ' ' + y.toFixed(1) + ' a' + r + ' ' + r + ' 0 1 0 ' + 2 * r + ' 0 a' + r + ' ' + r + ' 0 1 0 ' + -2 * r + ' 0 '; }
  }
  d += ' H' + gx(t).toFixed(1);
  lp['p' + k] = d; lp['d' + k] = dots || 'M0 0';
  if (n > 0) ends.push({ k, n, y: gy(n), name: l.n, col: l.c });
 });
 // end labels: stack so they do not collide
 ends.sort((a, b) => a.y - b.y);
 let last = -99; for (const e of ends) { e.ly = Math.max(e.y - 9, last + 19); last = e.ly; }
 const lx = gx(t) + 8;
 const endsOut = ends.map((e) => ({ name: e.name, v: e.n, style: 'position: absolute; left: ' + lx.toFixed(0) + 'px; top: ' + e.ly.toFixed(0) + 'px; display: flex; align-items: center; gap: 5px; font-size: 12px; line-height: 18px; white-space: nowrap; background: rgba(255,255,255,0.85);' + (e.n === Math.max.apply(null, counts) ? ' font-weight: 600;' : ''), sw: 'display: inline-block; width: 10px; height: 10px; background: ' + e.col + ';' }));
 let grid = '', yTicks = [];
 const step = ymax <= 20 ? 5 : ymax <= 60 ? 10 : 20;
 for (let v = step; v <= ymax; v += step) { const y = gy(v).toFixed(1); grid += 'M' + RPL + ' ' + y + ' H' + (RLW - RPR) + ' '; yTicks.push({ v, style: 'position: absolute; left: 0; width: ' + (RPL - 8) + 'px; text-align: right; top: ' + (gy(v) - 8).toFixed(0) + 'px; font-size: 12px; line-height: 16px; color: #575a63; font-family: \\'IBM Plex Mono\\', monospace;' }); }
 lp.grid = grid || 'M0 0';
 const nf = counts.reduce((a, b) => a + b, 0);
 const top = RD.lines[counts.indexOf(Math.max.apply(null, counts))];
 const btn = 'height: 44px; min-width: 44px; padding: 0 10px; border: 1px solid #d8d6cf; background: #fbfaf7; border-radius: 2px; font-size: 13px; color: #1b1c20;';
 const speeds = [1, 2, 4].map((s) => ({ label: s + '×', pick: () => this.setState({ speed: s }), style: btn + (this.state.speed === s ? ' box-shadow: 0 0 0 2px #1b1c20;' : '') }));
 return {
  clock: hm(t), tInt: Math.round(t),
  playText: this.state.playing ? 'Pause' : (t >= TN ? 'Replay' : 'Play'),
  playLabel: this.state.playing ? 'Pause the race' : 'Play the race',
  toggle: () => { if (this.state.playing) { this.stop(); this.setState({ playing: false }); } else this.play(); },
  scrub: (ev) => { this.stop(); this.setState({ t: +ev.target.value, playing: false }); },
  speeds, bars, legend,
  totalText: fmtMin(total) + ' of agent work by ' + hm(t) + ' · ' + running + ' agents working now',
  leaderText: lead && lead.v > 0 ? 'Most time at ' + hm(t) + ': ' + lead.b.n + ' (' + lead.b.m + '), ' + fmtMin(lead.v) : 'Nobody has started yet',
  lp, ends: endsOut, yTicks,
  findText: nf + ' findings on file by ' + hm(t) + (nf ? ' · most from ' + top.n.toLowerCase() : '')
 };
}
}
</script>
</body>
</html>
`;
fs.writeFileSync(OUT, html);
console.log("wrote", OUT, "bars", bars.length, "findings", nFind, "left out", left, "TN", TN, "agent minutes", Math.round(totalMin));
