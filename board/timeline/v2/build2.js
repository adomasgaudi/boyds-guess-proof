try { require(require('path').join(__dirname, '../../ds/hook.js')); } catch (e) { console.warn('design-system hook not loaded: ' + e.message); } // LiMA + Marks & Channels pass on every .dc.html written (board/DESIGN-SYSTEM-MAP.md)
// Builds AgentTimelineV2.dc.html (next version of mockup A) from grid2.json (prep2.js).
// Usage: node build2.js <outdir> <HH:MM stamp>
// Rows: orchestrators pinned on top, then one row per agent or per request that has no agent, newest first by the time the row
// appeared (a request's row appears when you gave it; its first agent takes that row over). Rows never leave and never reorder.
const fs = require("fs"), path = require("path");
const [outDir, stamp] = process.argv.slice(2);
const G = require("./grid2.json");
fs.mkdirSync(outDir, { recursive: true });
const WIN = 40, FUT = 8, ROWH = 62, LISTH = 1180, H = 1600;
const nReq = G.reqs.filter((q) => q.given).length;

const JS = `
const G = ${JSON.stringify(G)};
const FILL = { w: 'background: #0072b2;', q: 'background: #d55e00;', a: 'background: #c4c2bb;', b: 'background: repeating-linear-gradient(45deg, #d55e00 0 3px, #ffffff 3px 6px);' };
const SNAME = { w: 'working', q: 'waiting for you', a: 'waiting for an agent', b: 'blocked' };
const hm = (m) => { const v = Math.floor(m) + G.T0; return String(Math.floor(v / 60)).padStart(2, '0') + ':' + String(v % 60).padStart(2, '0'); };
const runAt = (a, t) => { for (const r of a.r) if (r[0] <= t && t < r[1]) return r; return null; };
const taskAt = (a, t) => { let l = -1; for (const r of a.r) { if (r[0] > t) break; if (r[3] >= 0) l = r[3]; } return l >= 0 ? G.labels[l] : ''; };
const stateLen = (a, t) => { let s = null, from = t; for (const r of a.r) { if (r[0] > t) break; if (r[2] !== s) { s = r[2]; from = r[0]; } } return t - from; };
const BTN = 'height: 44px; min-width: 52px; padding: 0 12px; border: 1px solid #d8d6cf; background: #fbfaf7; border-radius: 2px; font-size: 15px; color: #1b1c20;';
const PINS = G.agents.filter((a) => a.pin >= 0).sort((p, q) => p.pin - q.pin);
const LX = 360, RX = 1100, PX = (RX - LX) / (${WIN} + ${FUT}), ROWH = ${ROWH};
class Component extends DCLogic {
 constructor(p) { super(p); this.state = { t: G.TN, playing: false, speed: 1 }; }
 componentWillUnmount() { this.stop(); }
 stop() { if (this.timer) { clearInterval(this.timer); this.timer = null; } }
 play() {
  this.stop();
  if (this.state.t >= G.TN) this.setState({ t: 0 });
  this.timer = setInterval(() => { const t = Math.min(G.TN, this.state.t + 0.3 * this.state.speed); this.setState({ t, playing: t < G.TN }); if (t >= G.TN) this.stop(); }, 70);
  this.setState({ playing: true });
 }
 // the visible order at time t: pinned orchestrators that have started, then rows that have appeared, newest first
 order(t) {
  const pins = PINS.filter((a) => a.s <= t).map((a) => ({ pin: a }));
  const rest = [];
  for (let i = G.rows.length - 1; i >= 0; i--) if (G.rows[i].k <= t) rest.push(G.rows[i]);
  return pins.concat(rest);
 }
 renderVals() {
  const t = Math.max(0, Math.min(G.TN, this.state.t)), x0 = t - ${WIN};
  const X = (m) => LX + (m - x0) * PX;
  const inWin = (m) => m != null && m >= x0 && m <= t;
  const mark = (m) => 'position: absolute; top: 15px; width: 12px; height: 12px; margin-left: -6px; background: #1b1c20; transform: rotate(45deg); left: ' + X(m).toFixed(1) + 'px;';
  const live = G.agents.filter((a) => a.s <= t && t < a.e);
  const n = { w: 0, q: 0, a: 0, b: 0 }; for (const a of live) { const r = runAt(a, t); if (r) n[r[2]]++; }
  const counts = ['w', 'q', 'a', 'b'].map((k) => ({ n: n[k], label: SNAME[k], sw: 'display: inline-block; width: 22px; height: 22px; flex: none; ' + FILL[k], style: 'display: inline-flex; align-items: center; gap: 8px; font-size: 16px; line-height: 22px;' + (n[k] ? '' : ' color: #8a877f;') }));
  const ord = this.order(t);
  const rows = ord.map((o, i) => {
   const a0 = o.pin || (o.a >= 0 ? G.agents[o.a] : null), a = a0 && a0.s <= t ? a0 : null, q = o.pin ? (a.p >= 0 ? G.reqs[a.p] : null) : (o.q >= 0 ? G.reqs[o.q] : null);
   const base = 'position: absolute; left: 0; right: 0; height: ' + ROWH + 'px; top: ' + (i * ROWH) + 'px; border-top: 1px solid #ebe9e3;';
   const segs = [], marks = [];
   let name, model = '', tag = 'display: none;', nameStyle = 'font-size: 17px; line-height: 22px; font-weight: 600; white-space: nowrap; overflow: hidden; text-overflow: ellipsis;';
   let from = '', now = '', nowStyle = 'color: #575a63;', row = base;
   if (a) {
    const r = runAt(a, t), done = t >= a.e, st = r ? r[2] : null, fable = a.m === 'Fable';
    for (const u of a.r) { const p = Math.max(u[0], x0), e = Math.min(u[1], t); if (e <= p) continue; segs.push('position: absolute; top: 8px; height: 26px; left: ' + X(p).toFixed(1) + 'px; width: ' + Math.max(1, (e - p) * PX).toFixed(1) + 'px; ' + FILL[u[2]]); }
    name = a.n; model = a.m; if (a.n.length > 30) nameStyle = nameStyle.replace('font-size: 17px', 'font-size: 15px');
    tag = a.m ? 'margin-left: 6px; font-size: 12px; padding: 0 5px; ' + (fable ? 'background: #e69f00; box-shadow: inset 0 0 0 1px #1b1c20;' : 'border: 1px solid #d8d6cf; color: #575a63;') : 'display: none;';
    if (a.pin === 0) {
     // the top orchestrator gets every request: one mark per request given in the window
     let last = null; for (const g of G.reqs) if (g.given && g.m != null && g.m <= t) { last = g; if (inWin(g.m)) marks.push(mark(g.m)); }
     from = last ? '↳ latest: ' + last.label + ' · ' + hm(last.m) : '';
    } else if (q) {
     from = '↳ ' + q.label + (q.given && q.m != null ? ' · ' + hm(q.m) : '');
     if (q.given && q.m != null && q.m <= t && q.m >= x0 - 0.01) {
      marks.push(mark(Math.max(q.m, x0)));
      const s = Math.min(a.s, t); if (s > q.m + 0.2) segs.unshift('position: absolute; top: 20px; height: 0; border-top: 2px dashed #1b1c20; left: ' + X(q.m).toFixed(1) + 'px; width: ' + ((s - q.m) * PX).toFixed(1) + 'px;');
     }
    }
    now = done ? 'done at ' + hm(a.e) : st === 'w' ? taskAt(a, t) : SNAME[st] + ' · ' + Math.round(stateLen(a, t)) + ' min';
    nowStyle = done ? 'color: #575a63;' : st === 'w' ? 'color: #0b4a86; font-weight: 500;' : st === 'q' || st === 'b' ? 'color: #a1410d; font-weight: 600;' : 'color: #575a63;';
    if (done) row += ' opacity: 0.5;';
    if (a.pin >= 0) row += ' background: #f4f8fb;';
   } else {
    // a request with no agent: its label is the row's name
    name = q.label; nameStyle = 'font-size: 17px; line-height: 22px; font-weight: 600; font-style: italic; color: #3a3c42; white-space: nowrap; overflow: hidden; text-overflow: ellipsis;';
    from = 'given ' + hm(q.m);
    if (inWin(q.m)) marks.push(mark(q.m));
    const sent = q.sent.filter((s) => s[0] <= t);
    if (sent.length) { now = 'sent to ' + sent.slice(0, 2).map((s) => s[1]).join(', ') + (sent.length > 2 ? ' + ' + (sent.length - 2) + ' more' : ''); nowStyle = 'color: #575a63;'; }
    else { now = 'no agent yet'; nowStyle = 'color: #a1410d; font-weight: 600;'; }
    if (t - q.m > 30) row += ' opacity: 0.5;';
   }
   return { row, name, model, tag, nameStyle, from, segs, marks, now,
    nowStyle: 'position: absolute; top: 38px; right: ' + (1120 - X(t) + 6).toFixed(0) + 'px; max-width: ' + (X(t) - LX - 12).toFixed(0) + 'px; text-align: right; font-size: 15px; line-height: 20px; white-space: nowrap; overflow: hidden; text-overflow: ellipsis; ' + nowStyle };
  });
  const ticks = [];
  for (let m = Math.ceil(x0 / 10) * 10; m <= t + ${FUT}; m += 10) { const x = X(m); if (x < LX - 1) continue; ticks.push({ text: hm(m), line: 'position: absolute; top: 0; bottom: 0; width: 1px; background: #ebe9e3; left: ' + x.toFixed(1) + 'px;', lab: 'position: absolute; top: 6px; width: 60px; margin-left: -30px; text-align: center; font-family: IBM Plex Mono, monospace; font-size: 14px; color: #575a63; left: ' + x.toFixed(1) + 'px;' }); }
  return {
   clock: hm(t), tInt: Math.round(t), tMax: G.TN,
   playText: this.state.playing ? 'Pause' : (t >= G.TN ? 'Replay' : 'Play'),
   toggle: () => { if (this.state.playing) { this.stop(); this.setState({ playing: false }); } else this.play(); },
   scrub: (e) => { this.stop(); this.setState({ t: +e.target.value, playing: false }); },
   speeds: [1, 2, 4].map((s) => ({ label: s + '×', pick: () => this.setState({ speed: s }), style: BTN + (this.state.speed === s ? ' box-shadow: 0 0 0 2px #1b1c20;' : '') })),
   counts, rows, ticks,
   listStyle: 'position: relative; height: ' + (ord.length * ROWH + 8) + 'px;',
   nowLine: 'position: absolute; top: 0; bottom: 0; width: 3px; background: #1b1c20; z-index: 2; left: ' + (X(t) - 1).toFixed(1) + 'px;'
  };
 }
}`;

const html = `<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<title>Agent timeline v2</title>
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
</helmet>
<div style="width: 100%; height: ${H}px; box-sizing: border-box; padding: 28px 40px; background: #fbfaf7; font-family: Inter, 'Helvetica Neue', system-ui, sans-serif; color: #1b1c20; display: flex; flex-direction: column; gap: 16px; overflow: hidden">
<div style="font-size: 13px; line-height: 18px; color: #575a63">Updated ${stamp} Vilnius, 8 Dec · from the Claude Code session logs (${G.agents.length} agents) and your ${nReq} requests · version 2 of mockup A · notes ▶</div>
<h1 style="margin: 0; font-size: 32px; line-height: 38px; font-weight: 600">Who is doing what, right now</h1>
<div style="position: sticky; top: 0; z-index: 20; flex: none; display: flex; flex-direction: column; gap: 12px; border: 3px solid #0072b2; background: #ffffff; padding: 14px 18px; box-shadow: 0 4px 10px rgba(27,28,32,0.12)">
<div style="display: flex; align-items: center; gap: 18px; flex-wrap: wrap">
<button type="button" onClick="{{toggle}}" style="min-width: 116px; height: 48px; padding: 0 16px; border: 0; background: #0072b2; color: #ffffff; font-size: 18px; font-weight: 600; border-radius: 2px">{{playText}}</button>
<span style="font-family: 'IBM Plex Mono', monospace; font-size: 44px; line-height: 48px; font-weight: 600">{{clock}}</span>
<label for="scrub" style="position: absolute; left: -9999px">Clock</label>
<input id="scrub" type="range" min="0" max="{{tMax}}" step="1" value="{{tInt}}" onChange="{{scrub}}" onInput="{{scrub}}" style="flex: 1 1 300px; min-width: 220px; height: 32px">
<div style="display: flex; gap: 6px"><sc-for list="{{speeds}}" as="s" hint-placeholder-count="3"><button type="button" onClick="{{s.pick}}" style="{{s.style}}">{{s.label}}</button></sc-for></div>
</div>
<div style="display: flex; gap: 10px 28px; flex-wrap: wrap; align-items: center"><sc-for list="{{counts}}" as="c" hint-placeholder-count="4"><span style="{{c.style}}"><span style="{{c.sw}}"></span><span style="font-family: 'IBM Plex Mono', monospace; font-size: 26px; font-weight: 600; min-width: 30px; text-align: right">{{c.n}}</span><span>{{c.label}}</span></span></sc-for><span style="display: inline-flex; align-items: center; gap: 8px; font-size: 16px; line-height: 22px"><span style="display: inline-block; width: 12px; height: 12px; margin: 0 5px; background: #1b1c20; transform: rotate(45deg)"></span><span>given by you</span></span></div>
</div>
<section style="position: relative; flex: 1 1 auto; min-height: 0; display: flex; flex-direction: column; background: #ffffff; border: 1px solid #d8d6cf">
<div style="position: relative; flex: none; height: 30px; border-bottom: 1px solid #d8d6cf"><sc-for list="{{ticks}}" as="k" hint-placeholder-count="5"><div style="{{k.lab}}">{{k.text}}</div></sc-for></div>
<div style="position: relative; flex: 1 1 auto; min-height: 0; overflow-y: auto; overflow-x: hidden">
<div style="{{listStyle}}">
<sc-for list="{{ticks}}" as="k" hint-placeholder-count="5"><div style="{{k.line}}"></div></sc-for>
<div style="{{nowLine}}"></div>
<sc-for list="{{rows}}" as="r" hint-placeholder-count="12">
<div style="{{r.row}}">
<div style="position: absolute; left: 14px; top: 6px; width: 332px">
<div style="{{r.nameStyle}}">{{r.name}}<span style="{{r.tag}}">{{r.model}}</span></div>
<div style="font-size: 13px; line-height: 20px; color: #6b6e76; white-space: nowrap; overflow: hidden; text-overflow: ellipsis">{{r.from}}</div>
</div>
<sc-for list="{{r.segs}}" as="sg" hint-placeholder-count="3"><span style="{{sg}}"></span></sc-for>
<sc-for list="{{r.marks}}" as="mk" hint-placeholder-count="1"><span style="{{mk}}"></span></sc-for>
<div style="{{r.nowStyle}}">{{r.now}}</div>
</div>
</sc-for>
</div>
</div>
</section>
</div>
</x-dc>
<script type="text/x-dc" data-dc-script data-props='{"$preview":{"width":1200,"height":${H}}}'>
${JS}
</script>
</body>
</html>
`;
fs.writeFileSync(path.join(outDir, "AgentTimelineV2.dc.html"), html);
console.error("rows", G.rows.length, "agents", G.agents.length, "H", H);
