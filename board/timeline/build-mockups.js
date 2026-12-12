// Builds three playable per-agent timeline mockups (board frames) from grid.json (prep.js <- extract-tl.js <- session logs).
// Usage: node build-mockups.js <outdir> <HH:MM stamp>
// A: moving window (camera follows the clock)   B: agent desks (cards)   C: whole day, all agents
const fs = require("fs"), path = require("path");
const [outDir, stamp] = process.argv.slice(2);
const G = require("./grid.json");
fs.mkdirSync(outDir, { recursive: true });

// ---- B: stable card slots (an agent keeps its desk from start until LINGER min after it ends)
const LINGER = 8;
{
  const free = []; const busy = []; // slot -> until
  const order = G.agents.map((a, i) => i).sort((x, y) => G.agents[x].s - G.agents[y].s);
  for (const i of order) {
    const a = G.agents[i]; let k = busy.findIndex((u) => u <= a.s);
    if (k < 0) { k = busy.length; busy.push(0); }
    busy[k] = a.e + LINGER; a.slot = k;
  }
  G.nSlots = busy.length;
}
// ---- A: most rows ever visible in the window
const WIN = 40, FUT = 8;
let maxRowsA = 0;
for (let t = 0; t <= G.TN; t += 0.5) maxRowsA = Math.max(maxRowsA, G.agents.filter((a) => a.s <= t && a.e > t - 6).length);
console.error("slots", G.nSlots, "maxRowsA", maxRowsA);

const COMMON_JS = `
const G = ${JSON.stringify(G)};
const FILL = { w: 'background: #0072b2;', q: 'background: #d55e00;', a: 'background: #c4c2bb;', b: 'background: repeating-linear-gradient(45deg, #d55e00 0 3px, #ffffff 3px 6px);' };
const SNAME = { w: 'working', q: 'waiting for you', a: 'waiting for an agent', b: 'blocked' };
const hm = (m) => { const v = Math.floor(m) + G.T0; return String(Math.floor(v / 60)).padStart(2, '0') + ':' + String(v % 60).padStart(2, '0'); };
const runAt = (a, t) => { for (const r of a.r) if (r[0] <= t && t < r[1]) return r; return null; };
const sums = (a, t) => { const o = { w: 0, q: 0, a: 0, b: 0 }; for (const r of a.r) { if (r[0] >= t) break; o[r[2]] += Math.min(r[1], t) - r[0]; } return o; };
const taskAt = (a, t) => { let l = -1; for (const r of a.r) { if (r[0] > t) break; if (r[3] >= 0) l = r[3]; } return l >= 0 ? G.labels[l] : ''; };
const reqAt = (a, t) => { let l = -1; for (const q of a.q) { if (q[0] > t) break; l = q[1]; } return l >= 0 ? G.reqLabels[l] : ''; };
const stateLen = (a, t) => { let s = null, from = t; for (const r of a.r) { if (r[0] > t) break; if (r[2] !== s) { s = r[2]; from = r[0]; } } return t - from; };
const BTN = 'height: 44px; min-width: 52px; padding: 0 12px; border: 1px solid #d8d6cf; background: #fbfaf7; border-radius: 2px; font-size: 15px; color: #1b1c20;';
class Base extends DCLogic {
 constructor(p) { super(p); this.state = { t: G.TN, playing: false, speed: 1 }; }
 componentWillUnmount() { this.stop(); }
 stop() { if (this.timer) { clearInterval(this.timer); this.timer = null; } }
 play() {
  this.stop();
  if (this.state.t >= G.TN) this.setState({ t: 0 });
  this.timer = setInterval(() => { const t = Math.min(G.TN, this.state.t + 0.3 * this.state.speed); this.setState({ t, playing: t < G.TN }); if (t >= G.TN) this.stop(); }, 70);
  this.setState({ playing: true });
 }
 controls(t) {
  const live = G.agents.filter((a) => a.s <= t && t < a.e);
  const n = { w: 0, q: 0, a: 0, b: 0 }; for (const a of live) { const r = runAt(a, t); if (r) n[r[2]]++; }
  const counts = ['w', 'q', 'a', 'b'].map((k) => ({ n: n[k], label: SNAME[k], sw: 'display: inline-block; width: 22px; height: 22px; flex: none; ' + FILL[k], style: 'display: inline-flex; align-items: center; gap: 8px; font-size: 16px; line-height: 22px;' + (n[k] ? '' : ' color: #8a877f;') }));
  return {
   clock: hm(t), tInt: Math.round(t), tMax: G.TN,
   playText: this.state.playing ? 'Pause' : (t >= G.TN ? 'Replay' : 'Play'),
   toggle: () => { if (this.state.playing) { this.stop(); this.setState({ playing: false }); } else this.play(); },
   scrub: (e) => { this.stop(); this.setState({ t: +e.target.value, playing: false }); },
   speeds: [1, 2, 4].map((s) => ({ label: s + '×', pick: () => this.setState({ speed: s }), style: BTN + (this.state.speed === s ? ' box-shadow: 0 0 0 2px #1b1c20;' : '') })),
   counts
  };
 }
}
`;

const head = (title) => `<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<title>${title}</title>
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
input[type=range]{accent-color:#0072b2}
</style>
</helmet>`;
const root = (H) => `<div style="width: 100%; min-height: ${H}px; box-sizing: border-box; padding: 28px 40px; background: #fbfaf7; font-family: Inter, 'Helvetica Neue', system-ui, sans-serif; color: #1b1c20; display: flex; flex-direction: column; gap: 16px">`;
const top = (h1, letter) => `
<div style="font-size: 13px; line-height: 18px; color: #575a63">Updated ${stamp} Vilnius, 8 Dec · from the Claude Code session logs (${G.agents.length} agents) · mockup ${letter} · notes ▶</div>
<h1 style="margin: 0; font-size: 32px; line-height: 38px; font-weight: 600">${h1}</h1>
<div style="position: sticky; top: 0; z-index: 20; display: flex; flex-direction: column; gap: 12px; border: 3px solid #0072b2; background: #ffffff; padding: 14px 18px; box-shadow: 0 4px 10px rgba(27,28,32,0.12)">
<div style="display: flex; align-items: center; gap: 18px; flex-wrap: wrap">
<button type="button" onClick="{{toggle}}" style="min-width: 116px; height: 48px; padding: 0 16px; border: 0; background: #0072b2; color: #ffffff; font-size: 18px; font-weight: 600; border-radius: 2px">{{playText}}</button>
<span style="font-family: 'IBM Plex Mono', monospace; font-size: 44px; line-height: 48px; font-weight: 600">{{clock}}</span>
<label for="scrub" style="position: absolute; left: -9999px">Clock</label>
<input id="scrub" type="range" min="0" max="{{tMax}}" step="1" value="{{tInt}}" onChange="{{scrub}}" onInput="{{scrub}}" style="flex: 1 1 300px; min-width: 220px; height: 32px">
<div style="display: flex; gap: 6px"><sc-for list="{{speeds}}" as="s" hint-placeholder-count="3"><button type="button" onClick="{{s.pick}}" style="{{s.style}}">{{s.label}}</button></sc-for></div>
</div>
<div style="display: flex; gap: 10px 28px; flex-wrap: wrap"><sc-for list="{{counts}}" as="c" hint-placeholder-count="4"><span style="{{c.style}}"><span style="{{c.sw}}"></span><span style="font-family: 'IBM Plex Mono', monospace; font-size: 26px; font-weight: 600; min-width: 30px; text-align: right">{{c.n}}</span><span>{{c.label}}</span></span></sc-for></div>
</div>`;
const tail = (H, js) => `
</div>
</x-dc>
<script type="text/x-dc" data-dc-script data-props='{"$preview":{"width":1200,"height":${H}}}'>
${COMMON_JS}
${js}
</script>
</body>
</html>
`;

// ================= A: moving window =================
{
  const ROWH = 62, H = 330 + maxRowsA * ROWH + 40;
  const html = head("Agents A moving window") + root(H) + top("Who is doing what, right now", "A") + `
<section style="position: relative; height: ${maxRowsA * ROWH + 40}px; background: #ffffff; border: 1px solid #d8d6cf; overflow: hidden">
<sc-for list="{{ticks}}" as="k" hint-placeholder-count="5"><div style="{{k.line}}"></div><div style="{{k.lab}}">{{k.text}}</div></sc-for>
<div style="{{nowLine}}"></div>
<sc-for list="{{rows}}" as="r" hint-placeholder-count="10">
<div style="{{r.row}}">
<div style="position: absolute; left: 14px; top: 6px; width: 272px">
<div style="{{r.nameStyle}}">{{r.name}}<span style="{{r.tag}}">{{r.model}}</span></div>
<div style="font-family: 'IBM Plex Mono', monospace; font-size: 13px; line-height: 18px; color: #3a3c42; white-space: nowrap"><span style="color: #0b4a86; font-weight: 600">{{r.wk}}</span> worked · <span style="color: #a1410d; font-weight: 600">{{r.wt}}</span> waited</div>
</div>
<sc-for list="{{r.segs}}" as="sg" hint-placeholder-count="3"><span style="{{sg}}"></span></sc-for>
<div style="{{r.nowStyle}}"><span style="{{r.reqStyle}}">{{r.req}}</span>{{r.now}}</div>
</div>
</sc-for>
</section>` + tail(H, `
const LX = 300, RX = 1100, PX = (RX - LX) / (${WIN} + ${FUT}), ROWH = ${ROWH};
class Component extends Base {
 renderVals() {
  const t = Math.max(0, Math.min(G.TN, this.state.t)), x0 = t - ${WIN};
  const X = (m) => LX + (m - x0) * PX;
  const anim = this.state.playing ? ' transition: top 500ms ease;' : '';
  const vis = G.agents.filter((a) => a.s <= t && a.e > t - 6).sort((p, q) => p.s - q.s);
  const rows = vis.map((a, i) => {
   const r = runAt(a, t), done = t >= a.e, S = sums(a, t);
   const segs = [];
   for (const u of a.r) { const p = Math.max(u[0], x0), q = Math.min(u[1], t); if (q <= p) continue; segs.push('position: absolute; top: 10px; height: 26px; left: ' + X(p).toFixed(1) + 'px; width: ' + Math.max(1, (q - p) * PX).toFixed(1) + 'px; ' + FILL[u[2]]); }
   const st = r ? r[2] : null;
   const now = done ? 'done at ' + hm(a.e) : st === 'w' ? taskAt(a, t) : SNAME[st] + ' · ' + Math.round(stateLen(a, t)) + ' min';
   const fable = a.m === 'Fable';
   return {
    row: 'position: absolute; left: 0; right: 0; height: ' + ROWH + 'px; top: ' + (34 + i * ROWH) + 'px; border-top: 1px solid #ebe9e3;' + (done ? ' opacity: 0.45;' : '') + anim,
    name: a.n, model: a.m, tag: a.m ? 'margin-left: 6px; font-size: 12px; padding: 0 5px; ' + (fable ? 'background: #e69f00; box-shadow: inset 0 0 0 1px #1b1c20;' : 'border: 1px solid #d8d6cf; color: #575a63;') : 'display: none;',
    nameStyle: 'font-size: 17px; line-height: 22px; font-weight: 600; white-space: nowrap; overflow: hidden; text-overflow: ellipsis;',
    wk: Math.round(S.w) + 'm', wt: Math.round(S.q + S.a + S.b) + 'm',
    segs,
    req: reqAt(a, t) ? reqAt(a, t) + '  ·  ' : '', reqStyle: 'font-weight: 600; color: #1b1c20;', now, nowStyle: 'position: absolute; top: 38px; right: ' + (1120 - X(t) + 6).toFixed(0) + 'px; max-width: 760px; text-align: right; font-size: 15px; line-height: 20px; white-space: nowrap; overflow: hidden; text-overflow: ellipsis; ' + (done ? 'color: #575a63;' : st === 'w' ? 'color: #0b4a86; font-weight: 500;' : st === 'q' || st === 'b' ? 'color: #a1410d; font-weight: 600;' : 'color: #575a63;')
   };
  });
  const ticks = [];
  for (let m = Math.ceil(x0 / 10) * 10; m <= t + ${FUT}; m += 10) { if (m < 0 && m < x0) continue; const x = X(m); if (x < LX - 1) continue; ticks.push({ text: hm(m), line: 'position: absolute; top: 26px; bottom: 0; width: 1px; background: #ebe9e3; left: ' + x.toFixed(1) + 'px;', lab: 'position: absolute; top: 6px; width: 60px; margin-left: -30px; text-align: center; font-family: IBM Plex Mono, monospace; font-size: 14px; color: #575a63; left: ' + x.toFixed(1) + 'px;' }); }
  return Object.assign(this.controls(t), { rows, ticks, nowLine: 'position: absolute; top: 0; bottom: 0; width: 3px; background: #1b1c20; left: ' + (X(t) - 1).toFixed(1) + 'px;' });
 }
}`);
  fs.writeFileSync(path.join(outDir, "TimelineMockA.dc.html"), html);
  console.error("A height", H);
}

// ================= B: agent desks =================
{
  const COLS = 4, CW = 268, CH = 222, GAPC = 16, rowsN = Math.ceil(G.nSlots / COLS);
  const SH = rowsN * (CH + GAPC);
  const H = 330 + SH + 30;
  const html = head("Agents B desks") + root(H) + top("Every agent at its desk", "B") + `
<section style="position: relative; height: ${SH}px">
<sc-for list="{{cards}}" as="c" hint-placeholder-count="12">
<div style="{{c.box}}">
<div style="{{c.band}}"><span>{{c.state}}</span><span style="font-family: 'IBM Plex Mono', monospace">{{c.since}}</span></div>
<div style="padding: 10px 14px 0; display: flex; flex-direction: column; gap: 6px">
<div style="font-size: 19px; line-height: 24px; font-weight: 600; white-space: nowrap; overflow: hidden; text-overflow: ellipsis">{{c.name}}<span style="{{c.tag}}">{{c.model}}</span></div>
<div style="font-size: 15px; line-height: 20px; font-weight: 600; white-space: nowrap; overflow: hidden; text-overflow: ellipsis">{{c.req}}</div>
<div style="{{c.taskStyle}}">{{c.task}}</div>
<div style="display: flex; height: 16px; width: 100%; background: #f3f2ee"><sc-for list="{{c.bar}}" as="sg" hint-placeholder-count="3"><span style="{{sg}}"></span></sc-for></div>
<div style="font-family: 'IBM Plex Mono', monospace; font-size: 14px; line-height: 18px; white-space: nowrap"><span style="color: #0b4a86; font-weight: 600">{{c.wk}}</span> worked · <span style="color: #a1410d; font-weight: 600">{{c.wt}}</span> waited</div>
</div>
</div>
</sc-for>
</section>` + tail(H, `
const CW = ${CW}, CH = ${CH}, GAPC = ${GAPC}, COLS = ${COLS}, LINGER = ${LINGER};
class Component extends Base {
 renderVals() {
  const t = Math.max(0, Math.min(G.TN, this.state.t));
  const anim = this.state.playing ? ' transition: opacity 400ms ease;' : '';
  const cards = G.agents.filter((a) => a.s <= t && t < a.e + LINGER).map((a) => {
   const r = runAt(a, t), done = t >= a.e, st = done ? null : r ? r[2] : 'a', S = sums(a, t);
   const tot = Math.max(0.01, S.w + S.q + S.a + S.b);
   const bar = ['w', 'q', 'a', 'b'].filter((k) => S[k] > 0).map((k) => 'display: block; height: 100%; width: ' + (S[k] / tot * 100).toFixed(2) + '%; ' + FILL[k]);
   const col = a.slot % COLS, row = Math.floor(a.slot / COLS), fable = a.m === 'Fable';
   const band = done ? 'background: #ebe9e3; color: #575a63;' : st === 'w' ? 'background: #0072b2; color: #ffffff;' : st === 'q' ? 'background: #d55e00; color: #ffffff;' : st === 'b' ? FILL.b + ' color: #1b1c20;' : 'background: #c4c2bb; color: #1b1c20;';
   return {
    box: 'position: absolute; box-sizing: border-box; width: ' + CW + 'px; height: ' + CH + 'px; left: ' + (col * (CW + GAPC)) + 'px; top: ' + (row * (CH + GAPC)) + 'px; background: #ffffff; border: 1px solid #d8d6cf;' + (fable ? ' box-shadow: 0 0 0 3px #e69f00;' : '') + (done ? ' opacity: 0.5;' : '') + anim,
    band: 'display: flex; justify-content: space-between; align-items: center; height: 40px; padding: 0 14px; font-size: 15px; font-weight: 600; white-space: nowrap; text-transform: uppercase; letter-spacing: 0.02em; ' + band,
    state: done ? 'done ' + hm(a.e) : ({ w: 'working', q: 'waiting for you', a: 'waiting on agent', b: 'blocked' })[st], since: done ? '' : Math.round(stateLen(a, t)) + ' min',
    name: a.n, model: a.m, tag: a.m ? 'margin-left: 6px; font-size: 12px; font-weight: 500; padding: 0 5px; vertical-align: 2px; ' + (fable ? 'background: #e69f00; box-shadow: inset 0 0 0 1px #1b1c20;' : 'border: 1px solid #d8d6cf; color: #575a63;') : 'display: none;',
    req: reqAt(a, t), task: taskAt(a, t),
    taskStyle: 'font-size: 15px; line-height: 20px; height: 40px; overflow: hidden; ' + (st === 'w' ? 'color: #0b4a86;' : 'color: #8a877f;'),
    bar, wk: Math.round(S.w) + 'm', wt: Math.round(S.q + S.a + S.b) + 'm'
   };
  });
  return Object.assign(this.controls(t), { cards });
 }
}`);
  fs.writeFileSync(path.join(outDir, "TimelineMockB.dc.html"), html);
  console.error("B height", H);
}

// ================= C: whole day, all agents =================
{
  const ROWH = 28, N = G.agents.length, SH = 30 + N * ROWH + 10, H = 330 + SH + 30;
  const html = head("Agents C whole day") + root(H) + top("The whole day, every agent", "C") + `
<section style="position: relative; height: ${SH}px; background: #ffffff; border: 1px solid #d8d6cf">
<sc-for list="{{ticks}}" as="k" hint-placeholder-count="8"><div style="{{k.line}}"></div><div style="{{k.lab}}">{{k.text}}</div></sc-for>
<sc-for list="{{rows}}" as="r" hint-placeholder-count="20">
<div style="{{r.row}}">
<span style="{{r.nameStyle}}">{{r.name}}</span>
<sc-for list="{{r.segs}}" as="sg" hint-placeholder-count="3"><span style="{{sg}}"></span></sc-for>
<span style="{{r.nowStyle}}"><span style="font-weight: 600; color: #1b1c20">{{r.req}}</span>{{r.now}}</span>
</div>
</sc-for>
<div style="{{nowLine}}"></div>
</section>` + tail(H, `
const LX = 250, RX = 850, PX = (RX - LX) / G.TN, ROWH = ${ROWH};
const ORD = G.agents.slice().sort((p, q) => p.s - q.s);
class Component extends Base {
 renderVals() {
  const t = Math.max(0, Math.min(G.TN, this.state.t));
  const X = (m) => LX + m * PX;
  const rows = ORD.map((a, i) => {
   const started = a.s <= t, done = t >= a.e, r = started && !done ? runAt(a, t) : null, st = r ? r[2] : null;
   const segs = [];
   if (started) for (const u of a.r) { const q = Math.min(u[1], t); if (q <= u[0]) break; segs.push('position: absolute; top: 5px; height: 18px; left: ' + X(u[0]).toFixed(1) + 'px; width: ' + Math.max(1, (q - u[0]) * PX).toFixed(1) + 'px; ' + FILL[u[2]]); }
   return {
    row: 'position: absolute; left: 0; right: 0; height: ' + ROWH + 'px; top: ' + (30 + i * ROWH) + 'px;' + (st ? ' background: #f4f8fb;' : ''),
    name: a.n + (a.m ? ' · ' + a.m : ''),
    nameStyle: 'position: absolute; left: 10px; width: ' + (LX - 18) + 'px; font-size: 15px; line-height: ' + ROWH + 'px; white-space: nowrap; overflow: hidden; text-overflow: ellipsis; text-align: right; ' + (!started ? 'color: #c4c2bb;' : st ? 'font-weight: 600;' : 'color: #575a63;') + (a.m === 'Fable' ? ' color: #1b1c20; box-shadow: inset 3px 0 0 #e69f00;' : ''),
    segs,
    req: st && reqAt(a, t) ? reqAt(a, t) + '  ·  ' : '', now: st ? (st === 'w' ? taskAt(a, t) : SNAME[st] + ' ' + Math.round(stateLen(a, t)) + 'm') : '',
    nowStyle: 'position: absolute; left: ' + (X(t) + 8).toFixed(0) + 'px; max-width: ' + (1110 - X(t) - 8).toFixed(0) + 'px; font-size: 15px; line-height: ' + ROWH + 'px; white-space: nowrap; overflow: hidden; text-overflow: ellipsis; ' + (st === 'w' ? 'color: #0b4a86;' : 'color: #a1410d; font-weight: 600;')
   };
  });
  const ticks = [];
  for (let m = 30; m <= G.TN; m += 30) { const x = X(m); ticks.push({ text: hm(m), line: 'position: absolute; top: 24px; bottom: 0; width: 1px; background: #ebe9e3; left: ' + x.toFixed(1) + 'px;', lab: 'position: absolute; top: 4px; width: 60px; margin-left: -30px; text-align: center; font-family: IBM Plex Mono, monospace; font-size: 14px; color: #575a63; left: ' + x.toFixed(1) + 'px;' }); }
  return Object.assign(this.controls(t), { rows, ticks, nowLine: 'position: absolute; top: 0; bottom: 0; width: 3px; background: #1b1c20; left: ' + (X(t) - 1).toFixed(1) + 'px;' });
 }
}`);
  fs.writeFileSync(path.join(outDir, "TimelineMockC.dc.html"), html);
  console.error("C height", H);
}
