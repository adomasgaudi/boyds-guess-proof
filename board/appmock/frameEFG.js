// Mockups E (line race), F (activity bars by tree), G (goal view). Extra data from act.json (activity.js).
const fs = require('fs'), path = require('path');
module.exports = (ctx) => {
 const { HEAD, MOCK_BASE, POPFOR, POP, BAR, ROW, TICKS, D, ENGINE } = ctx;
 const A = JSON.parse(fs.readFileSync(path.join(__dirname, 'act.json'), 'utf8'));
 const idx = new Map(D.ss.map((s, i) => [s.id, i]));
 const FIND = A.findings.filter((f) => idx.has(f.id)).map((f) => ({ n: f.n, m: f.m, a: idx.get(f.id), S: f.S, I: f.I, o: f.ours ? 1 : 0, nw: f.isNew ? 1 : 0, x: f.text })).sort((a, b) => a.m - b.m);
 const tail = (extraData, cls, init, h) => `</x-dc>
<script type="text/x-dc" data-dc-script data-props='{"$preview":{"width":1200,"height":${h}}}'>
const G = ${JSON.stringify(D)};
${extraData}
${ENGINE}
${MOCK_BASE}
${POPFOR}
${cls}
class Component extends ${init} {}
</script>
</body>
</html>
`;
 const shell = (inner, bar) => `<div class="lx" style="width: 100%; height: 1500px; box-sizing: border-box; background: #0f0f10; color: #f2f2f2; font-family: Geist, 'Helvetica Neue', system-ui, sans-serif; display: flex; flex-direction: column; overflow: hidden">
${inner}
${bar}
</div>
`;
 const seg2 = `<div style="display: inline-flex; gap: 2px; padding: 3px; background: #0f0f10; border: 1px solid #26262a; border-radius: 10px;"><sc-for list="{{modes}}" as="b"><button type="button" onClick="{{b.pick}}" style="{{b.st}}">{{b.label}}</button></sc-for></div>`;
 const keyRow = `<div style="display: inline-flex; gap: 12px; flex-wrap: wrap"><sc-for list="{{keys}}" as="k"><span style="display: inline-flex; align-items: center; gap: 6px; font-size: 13px; color: #b5b5ba"><span style="{{k.sw}}"></span>{{k.name}}</span></sc-for></div>`;

 // ---------- E: line race ----------
 const E = HEAD('Mockup E: line race by agent and by topic') + shell(`<div class="lx" style="position: relative; flex: 1 1 auto; min-height: 0; overflow: hidden">
<div style="position: absolute; left: 0; right: 0; top: 0; bottom: 0">
<sc-for list="{{grid}}" as="g"><div style="{{g.st}}"></div><div style="{{g.labSt}}">{{g.lab}}</div></sc-for>
<sc-for list="{{segs}}" as="s"><div style="{{s.st}}"></div></sc-for>
<sc-for list="{{dots}}" as="d"><div style="{{d.st}}" onMouseEnter="{{d.enter}}" onMouseLeave="{{d.leave}}"></div><div style="{{d.labSt}}">{{d.lab}}</div></sc-for>
<sc-for list="{{ends}}" as="e"><div style="{{e.st}}"><span style="{{e.sw}}"></span><span style="{{e.nameSt}}">{{e.name}}</span><span style="font-family: 'Geist Mono', ui-monospace, monospace; color: #f2f2f2; font-weight: 600">{{e.n}}</span></div></sc-for>
<sc-for list="{{reqs}}" as="r"><div style="{{r.st}}" onMouseEnter="{{r.enter}}" onMouseLeave="{{r.leave}}">▼</div></sc-for>
<div style="{{nowSt}}"></div>
${POP}
</div>
</div>`, BAR(seg2 + keyRow, { noOrch: true })) + tail('const F = ' + JSON.stringify(FIND) + ';', String.raw`
const PAL = ['#60a5fa', '#f59e0b', '#34d399', '#e48fc3', '#a78bfa', '#f87171', '#22d3ee', '#facc15', '#fb923c', '#4ade80', '#c084fc', '#94a3b8'];
class E extends Mock {
 constructor(p) { super(p); this.state.mode = 'agent'; this.state.win = 1440; }
 renderVals() {
  const s = this.state, t = s.t, c = this.common(), x0 = T0, W = Math.max(30, t - T0), LX = 60, LW = 800, TOP = 40, CH = 1090, X = (m) => LX + (m - x0) / W * LW;
  const fs = F.filter((f) => f.m <= t);
  // series: the 11 agents with most findings by the end (fixed, so colours and order never change) + all others; or the five topics
  let series, of;
  if (s.mode === 'agent') {
   const tot = {}; for (const f of F) tot[f.a] = (tot[f.a] || 0) + 1;
   const top = Object.keys(tot).map(Number).sort((a, b) => tot[b] - tot[a] || a - b).slice(0, 11);
   series = top.map((a, k) => ({ key: a, name: SS[a].n, col: PAL[k] })).concat([{ key: -1, name: 'all other agents', col: '#6b7280' }]);
   of = (f) => top.includes(f.a) ? f.a : -1;
  } else {
   series = TOPICS.map((k) => ({ key: k, name: TOPIC[k][0], col: TOPIC[k][1] }));
   of = (f) => { const r = SS[f.a].root; return r != null ? RQ[r].cat : 'team'; };
  }
  const max = Math.max(5, ...series.map((q) => fs.filter((f) => of(f) === q.key).length));
  const ymax = Math.ceil(max / 10) * 10, Y = (n) => TOP + CH - Math.sqrt(n / ymax) * CH;
  const segs = [], dots = [], ends = [];
  for (const q of series) {
   let n = 0, px = X(x0), py = Y(0);
   for (const f of fs) { if (of(f) !== q.key) continue; const x = X(f.m); segs.push({ st: 'position: absolute; top: ' + py.toFixed(1) + 'px; left: ' + px.toFixed(1) + 'px; width: ' + Math.max(0, x - px).toFixed(1) + 'px; height: 2px; background: ' + q.col + ';' }); n++; const ny = Y(n); segs.push({ st: 'position: absolute; left: ' + x.toFixed(1) + 'px; top: ' + ny.toFixed(1) + 'px; height: ' + (py - ny).toFixed(1) + 'px; width: 2px; background: ' + q.col + ';' }); px = x; py = ny;
    if (f.nw) { const key = 'f:' + f.n; dots.push({ key, enter: () => this.hover(key), leave: () => this.hover(null), st: 'position: absolute; z-index: 4; left: ' + (x - 7).toFixed(1) + 'px; top: ' + (ny - 7).toFixed(1) + 'px; width: 14px; height: 14px; border-radius: 50%; background: #3b82f6; box-shadow: 0 0 0 2px #0f0f10, 0 0 0 4px #f2f2f2;' + (s.hov === key ? ' transform: scale(1.4);' : ''), lab: f.n, lx: x + 9, ly: ny - 22 }); } }
   segs.push({ st: 'position: absolute; top: ' + py.toFixed(1) + 'px; left: ' + px.toFixed(1) + 'px; width: ' + Math.max(0, X(t) - px).toFixed(1) + 'px; height: 2px; background: ' + q.col + ';' });
   ends.push({ q, n, y: py });
  }
  // finding labels: pushed apart where they would touch
  const dl = dots.slice().sort((a, b) => a.ly - b.ly); for (let k = 0; k < dl.length; k++) for (let q = 0; q < k; q++) if (Math.abs(dl[q].lx - dl[k].lx) < 48 && dl[k].ly < dl[q].ly + 17) dl[k].ly = dl[q].ly + 17;
  for (const d of dots) d.labSt = 'position: absolute; z-index: 4; left: ' + d.lx.toFixed(1) + 'px; top: ' + d.ly.toFixed(1) + 'px; font-size: 13px; line-height: 16px; font-weight: 700; color: #93c5fd; ' + MONO;
  // end labels: in series order (stable), pushed apart so they never overlap
  const lab = ends.slice().sort((a, b) => a.y - b.y); for (let k = 1; k < lab.length; k++) if (lab[k].y < lab[k - 1].y + 22) lab[k].y = lab[k - 1].y + 22;
  const over = lab.length ? lab[lab.length - 1].y - (TOP + CH) : 0; if (over > 0) for (const e of lab) e.y -= over;
  for (let k = lab.length - 2; k >= 0; k--) if (lab[k].y > lab[k + 1].y - 22) lab[k].y = lab[k + 1].y - 22;
  const endsV = ends.map((e) => ({ name: e.q.name, n: e.n, sw: 'display: inline-block; width: 12px; height: 3px; background: ' + e.q.col + ';', nameSt: 'max-width: 230px; white-space: nowrap; overflow: hidden; text-overflow: ellipsis; color: ' + e.q.col + ';', st: 'position: absolute; left: ' + (LX + LW + 14) + 'px; top: ' + (e.y - 10).toFixed(1) + 'px; height: 20px; display: flex; align-items: center; gap: 8px; font-size: 14px; line-height: 20px;' }));
  const grid = []; for (const v of [0, 1, 5, 10, 25, 50, 100, 150, 200, 300].filter((v) => v <= ymax)) grid.push({ st: 'position: absolute; left: ' + LX + 'px; width: ' + LW + 'px; top: ' + Y(v).toFixed(1) + 'px; height: 1px; background: #26262a;', lab: String(v), labSt: 'position: absolute; left: 10px; width: 40px; text-align: right; top: ' + (Y(v) - 9).toFixed(1) + 'px; font-size: 13px; color: #8a8a92; ' + MONO });
  const step = W <= 120 ? 15 : W <= 300 ? 30 : 60; for (let m = Math.ceil(x0 / step) * step; m <= t; m += step) grid.push({ st: 'position: absolute; top: ' + TOP + 'px; height: ' + CH + 'px; width: 1px; background: #1c1c1f; left: ' + X(m).toFixed(1) + 'px;', lab: hm(m), labSt: 'position: absolute; top: ' + (TOP + CH + 30) + 'px; width: 50px; margin-left: -25px; text-align: center; font-size: 13px; color: #8a8a92; ' + MONO + ' left: ' + X(m).toFixed(1) + 'px;' });
  const reqs = RQ.filter((r) => r.m <= t).map((r) => { const key = 'r:' + r.i; return { enter: () => this.hover(key), leave: () => this.hover(null), st: 'position: absolute; top: ' + (TOP + CH + 6) + 'px; left: ' + (X(r.m) - 6).toFixed(1) + 'px; width: 12px; text-align: center; font-size: 13px; line-height: 16px; color: ' + TOPIC[r.cat][1] + '; cursor: default;' + (s.hov === key ? ' transform: scale(1.6);' : '') }; });
  let pop = { st: 'display: none;' };
  if (s.hov && s.hov[0] === 'f') { const f = F.find((q) => 'f:' + q.n === s.hov); pop = { head: f.n + ' · ' + hm(f.m) + ' · S' + f.S + ' I' + f.I + ' · new discovery of ours', label: SS[f.a].n, labSt: 'font-size: 13px; font-weight: 600; color: #93c5fd;', text: f.x, foot: SS[f.a].root != null ? 'from your request ' + RQ[SS[f.a].root].label + ' · ' + RQ[SS[f.a].root].hm : '' }; }
  else if (s.hov) pop = this.pop(s.hov, t);
  if (pop.head) pop.st = 'position: absolute; z-index: 30; left: 80px; top: 60px; width: 520px; box-sizing: border-box; padding: 12px 14px; display: flex; flex-direction: column; gap: 6px; background: #1c1c1f; border: 1px solid #3a3a40; border-radius: 12px; box-shadow: 0 10px 30px rgba(0,0,0,0.5); pointer-events: none;';
  const b = (on) => 'height: 32px; padding: 0 11px; white-space: nowrap; border: 0; border-radius: 7px; font-size: 14px; ' + (on ? 'background: #26262a; color: #f2f2f2; font-weight: 600;' : 'background: transparent; color: #b5b5ba;');
  return Object.assign(c, this.controls(), { segs, dots, ends: endsV, grid, reqs, pop, nowSt: 'position: absolute; top: ' + TOP + 'px; height: ' + CH + 'px; width: 2px; background: #f2f2f2; left: ' + (X(t) - 1).toFixed(1) + 'px;',
   modes: [['agent', 'By agent'], ['topic', 'By topic']].map(([v, l]) => ({ label: l, st: b(s.mode === v), pick: () => this.setState({ mode: v }) })),
   keys: [{ name: 'new discovery of ours', sw: 'display: inline-block; width: 12px; height: 12px; border-radius: 50%; background: #3b82f6; box-shadow: 0 0 0 2px #f2f2f2;' }, { name: 'your request', sw: 'display: inline-block; width: 0; height: 0; border-left: 6px solid transparent; border-right: 6px solid transparent; border-top: 9px solid #b5b5ba;' }],
   wins: [] });
 }
}`, 'E', 1500);

 // ---------- F: activity bars by tree ----------
 const ACT = {}; for (const [id, v] of Object.entries(A.sessions)) if (idx.has(id)) ACT[idx.get(id)] = { s: v.seg.map(([a, b, c]) => [a, b, { write: 'w', run: 'r', read: 'e', browse: 'b', delegate: 'd', think: 't' }[c] || 'o']), l: v.last };
 const F = HEAD('Mockup F: time each agent spent, and on what') + shell(`<div class="lx" style="position: relative; flex: 1 1 auto; min-height: 0; overflow-y: auto; overflow-x: hidden">
<div style="{{listSt}}">
${ROW}
${POP}
</div>
</div>`, BAR(keyRow)) + tail('const ACT = ' + JSON.stringify(ACT) + ';', String.raw`
const AC = { w: ['writing files', '#60a5fa'], r: ['running code and commands', '#f59e0b'], e: ['reading and searching', '#34d399'], b: ['browser and board', '#a78bfa'], d: ['delegating to agents', '#f87171'], t: ['thinking and replying', '#8a8a92'], o: ['other tools', '#525258'] };
const ORDER = ['w', 'r', 'e', 'b', 'd', 't', 'o'];
const fmt = (m) => m >= 60 ? Math.floor(m / 60) + ' h ' + String(Math.round(m % 60)).padStart(2, '0') + ' min' : Math.round(m) + ' min';
function split(i, t) { const o = {}; for (const [a, b, c] of ((ACT[i] || {}).s || [])) { if (a >= t) break; o[c] = (o[c] || 0) + Math.min(b, t) - a; } return o; }
function lastAt(i, t) { let x = ''; for (const [m, v] of ((ACT[i] || {}).l || [])) { if (m > t) break; x = v; } return x; }
class F extends Mock {
 renderVals() {
  const s = this.state, t = s.t, x0 = t - s.win, c = this.common(), LX = 380, LW = 640;
  // the tree: executive, each orchestrator with its seniors (juniors after their senior), then the executive's own agents
  const lowest = (j) => { let k = j, n = 0; while (SS[k].p >= 0 && !isOrch(SS[SS[k].p]) && n++ < 9) k = SS[k].p; return SS[k].p; };
  const ag = this.inWindow(t, x0), orchs = s.orch ? this.visibleOrchs(t) : [];
  const seqOf = (list) => { const sen = list.filter((j) => SS[j].role !== 'junior').sort((a, b) => SS[a].s - SS[b].s); const q = []; for (const j of sen) { q.push(j); for (const k of list) if (SS[k].role === 'junior' && SS[k].p === j) q.push(k); } for (const k of list) if (!q.includes(k)) q.push(k); return q; };
  const groups = new Map(); for (const j of ag) { const o = lowest(j); const g = o >= 0 && isOrch(SS[o]) ? o : EXEC; if (!groups.has(g)) groups.set(g, []); groups.get(g).push(j); }
  const seq = [];
  if (s.orch) { seq.push([EXEC, 0]); for (const o of orchs) if (o !== EXEC) { seq.push([o, 1]); for (const j of seqOf(groups.get(o) || [])) seq.push([j, 2]); } for (const j of seqOf(groups.get(EXEC) || [])) seq.push([j, 1]); }
  else { for (const j of seqOf(ag)) seq.push([j, 0]); }
  const tots = seq.map(([i]) => { const o = split(i, t); return Object.values(o).reduce((a, b) => a + b, 0); });
  const maxT = Math.max(30, ...tots);
  const rows = []; let y = 10; const RH = 58;
  seq.forEach(([i, lvl], k) => {
   const r = this.agentRow(i, y, { LX, LW, iconX: 16 + lvl * 20, nameX: 44 + lvl * 20, stripeX: 4, h: RH, noGiven: true, stripe: !isOrch(SS[i]) });
   const o = split(i, t); let x = LX; const bars = [];
   for (const cc of ORDER) { const v = o[cc] || 0; if (v <= 0) continue; const w = v / maxT * LW; bars.push({ st: 'position: absolute; top: 10px; height: 20px; left: ' + x.toFixed(1) + 'px; width: ' + Math.max(1, w).toFixed(1) + 'px; background: ' + AC[cc][1] + ';' }); x += w; }
   r.bars = bars;
   r.marks = [{ txt: fmt(tots[k]), st: 'position: absolute; top: 10px; left: ' + (x + 8).toFixed(1) + 'px; font-size: 14px; line-height: 20px; color: #f2f2f2; white-space: nowrap; ' + MONO }];
   const L = lastAt(i, t); r.sub = L ? 'last: ' + L : ''; r.subSt = L ? 'position: absolute; left: ' + LX + 'px; top: 34px; max-width: ' + (LW + 150) + 'px; font-size: 13px; line-height: 17px; color: #b5b5ba; white-space: nowrap; overflow: hidden; text-overflow: ellipsis;' : 'display: none;';
   rows.push(r); y += RH;
  });
  return Object.assign(c, this.controls(), { rows, pop: this.popFor(rows, y + 16, 40, 520), listSt: 'position: relative; min-height: 100%; height: ' + (y + 20) + 'px;',
   keys: ORDER.slice(0, 6).map((k) => ({ name: AC[k][0], sw: 'display: inline-block; width: 12px; height: 12px; border-radius: 2px; background: ' + AC[k][1] + ';' })) });
 }
}`, 'F', 1500);

 // ---------- G: goal view ----------
 const OUT = {}; for (const [id, v] of Object.entries(A.sessions)) if (idx.has(id) && (v.link || v.path)) OUT[idx.get(id)] = v.link || v.path;
 const AIM = 'find something worthy of mathematicians’ attention to post on LinkedIn, something Levent Alpöge would conceivably do, not Riemann level but close to newsworthy';
 const G_ = HEAD('Mockup G: goals, not agents') + shell(`<div class="lx" style="position: relative; flex: 1 1 auto; min-height: 0; overflow-y: auto; overflow-x: hidden">
<div style="{{listSt}}">
${TICKS}
<div style="{{nowSt}}"></div>
<div style="{{aimSt}}"><div style="font-size: 13px; font-weight: 600; letter-spacing: 0.05em; color: #b5b5ba">YOUR AIM · SINCE 16:32</div><div style="font-size: 17px; line-height: 24px; font-weight: 600">{{aim}}</div><div style="{{aimFootSt}}">{{aimFoot}}</div></div>
<sc-for list="{{heads}}" as="h"><div style="{{h.st}}"><span style="{{h.sw}}"></span><span style="font-weight: 600; color: #f2f2f2">{{h.name}}</span><span style="color: #b5b5ba">{{h.count}}</span></div></sc-for>
${ROW}
<sc-for list="{{dels}}" as="d"><a href="{{d.href}}" target="_blank" rel="noopener" style="{{d.st}}">{{d.txt}}</a></sc-for>
${POP}
</div>
</div>`, BAR(keyRow, { noOrch: true })) + tail('const FGD = ' + JSON.stringify(FIND.map((f) => [f.m, f.a, f.S, f.I, f.nw])) + ';\nconst OUTP = ' + JSON.stringify(OUT) + ';\nconst AIM = ' + JSON.stringify(AIM) + ';', String.raw`
const SHADE = ['#3a3a40', '#6b6b74', '#b5b5ba', '#f2f2f2'];
class Gv extends Mock {
 renderVals() {
  const s = this.state, t = s.t, x0 = t - s.win, c = this.common(), LX = 420, LW = 560, X = (m) => LX + (m - x0) / s.win * LW;
  const rows = [], heads = [], dels = []; let y = 150;
  const fsAll = FGD.filter((f) => f[0] <= t);
  const nNew = fsAll.filter((f) => f[4]).length;
  for (const k of TOPICS) {
   const rs = RQ.filter((r) => r.cat === k && r.m <= t && (r.m >= x0 || r.agents.some((j) => SS[j].s <= t && (stAt(SS[j], t) !== 'i' || SS[j].e >= x0)))).sort((a, b) => a.m - b.m);
   const done = rs.filter((r) => r.agents.length && r.agents.every((j) => SS[j].s <= t && stAt(SS[j], t) === 'i')).length;
   heads.push({ st: 'position: absolute; left: 0; right: 0; top: ' + y + 'px; height: 34px; display: flex; align-items: center; gap: 10px; padding-left: 20px; font-size: 16px; background: #131315; border-top: 1px solid #26262a; border-bottom: 1px solid #26262a;', sw: 'display: inline-block; width: 14px; height: 14px; border-radius: 3px; background: ' + TOPIC[k][1] + ';', name: TOPIC[k][0], count: rs.length + ' goals · ' + done + ' done' });
   y += 36;
   for (const r of rs) {
    const ag = r.agents.filter((j) => SS[j].s <= t);
    const row = this.reqRow(r, y, { LX, LW, iconX: 18, nameX: 46, stripeX: 4, h: 58, noSub: true });
    // asked → done: waiting until the first agent starts, then the agents' working time
    const first = ag.length ? Math.min(...ag.map((j) => SS[j].s)) : null;
    const open = ag.some((j) => stAt(SS[j], t) !== 'i'), end = ag.length ? (open ? t : Math.min(t, Math.max(...ag.map((j) => { let e = SS[j].s; for (const h of SS[j].h) if (h[0] <= t) e = h[0]; return e; })))) : null;
    const fs = fsAll.filter((f) => ag.includes(f[1])), topS = fs.reduce((a, f) => Math.max(a, f[2]), -1), w = fs.reduce((a, f) => Math.max(a, f[2] + f[3]), -1);
    const bars = [];
    if (first != null) {
     const a0 = Math.max(r.m, x0), a1 = Math.min(first, t); if (a1 > a0) bars.push({ st: 'position: absolute; top: 12px; height: 16px; left: ' + X(a0).toFixed(1) + 'px; width: ' + (X(a1) - X(a0)).toFixed(1) + 'px; background: repeating-linear-gradient(90deg, #8a8a92 0 2px, transparent 2px 5px);' });
     const b0 = Math.max(first, x0); if (end > b0) bars.push({ st: 'position: absolute; top: 8px; height: 24px; border-radius: 3px; left: ' + X(b0).toFixed(1) + 'px; width: ' + Math.max(2, X(end) - X(b0)).toFixed(1) + 'px; background: ' + (topS >= 0 ? SHADE[Math.min(3, topS + 1)] : '#26262a') + '; border: 1px solid #3a3a40; box-sizing: border-box;' });
     for (const j of ag) for (const [p, e] of runs(SS[j], Math.max(x0, first), t)) bars.push({ st: 'position: absolute; top: 30px; height: 4px; left: ' + X(p).toFixed(1) + 'px; width: ' + Math.max(1, X(e) - X(p)).toFixed(1) + 'px; background: ' + WORK + ';' });
    }
    row.bars = row.bars.concat(bars);
    const sq = w >= 0 ? 8 + 6 * w : 0;
    if (sq) row.marks.push({ txt: '', st: 'position: absolute; top: ' + (20 - sq / 2) + 'px; left: ' + (LX + LW + 22 - sq / 2) + 'px; width: ' + sq + 'px; height: ' + sq + 'px; background: ' + SHADE[Math.min(3, topS + 1)] + '; border: 1px solid #f2f2f2; box-sizing: border-box;' });
    const outc = !ag.length ? (r.agents.length ? 'waiting for an agent' : 'no agent of its own') : open ? 'open · ' + Math.round(t - r.m) + ' min so far' : 'done in ' + Math.round(end - r.m) + ' min';
    const deliv = ag.map((j) => OUTP[j]).find(Boolean) || '';
    row.sub = r.hm + ' · ' + outc + (fs.length ? ' · ' + fs.length + (fs.length > 1 ? ' findings' : ' finding') + (fs.some((f) => f[4]) ? ', new discovery' : '') : '') + (ag.length ? ' · ' + ag.map((j) => SS[j].n.split(' - ').slice(1).join(' - ') || SS[j].n).join(', ') : '');
    row.subSt = 'position: absolute; left: 46px; top: 26px; max-width: ' + (LX - 60) + 'px; font-size: 13px; line-height: 16px; color: ' + (open ? '#93c5fd' : '#b5b5ba') + '; white-space: normal; overflow: hidden; height: 32px;';
    if (deliv) dels.push({ href: deliv.startsWith('http') ? deliv : 'file:///C:/Users/fresh%20prince/Desktop/coding/godel-monodromy/' + deliv, txt: deliv.startsWith('http') ? 'artifact page' : deliv.split('/').slice(-1)[0], st: 'position: absolute; left: ' + (LX + LW + 44) + 'px; top: ' + (y + 6) + 'px; width: 150px; font-size: 13px; line-height: 16px; color: #60a5fa; word-break: break-all; text-underline-offset: 3px;' });
    rows.push(row); y += 58;
   }
  }
  return Object.assign(c, this.controls(), { rows, heads, dels, aim: AIM, aimFoot: fsAll.length + ' findings so far · ' + nNew + ' new discoveries of ours · none checked by a human yet', aimFootSt: 'font-size: 14px; color: #93c5fd;',
   aimSt: 'position: absolute; left: 20px; right: 20px; top: 34px; height: 100px; box-sizing: border-box; padding: 12px 16px; border-radius: 12px; border: 1px solid #3a3a40; background: #131315; display: flex; flex-direction: column; gap: 4px;',
   ticks: this.ticks(LX, LW, 24, 0), nowSt: this.nowLine(LX, LW), listSt: 'position: relative; min-height: 100%; height: ' + (y + 16) + 'px;', pop: this.popFor(rows, y + 16, 40, 520),
   keys: [{ name: 'waiting for an agent', sw: 'display: inline-block; width: 18px; height: 8px; background: repeating-linear-gradient(90deg, #8a8a92 0 2px, transparent 2px 5px);' }, { name: 'asked → done, shade = top surprise', sw: 'display: inline-block; width: 18px; height: 10px; background: #6b6b74; border: 1px solid #3a3a40;' }, { name: 'agents working', sw: 'display: inline-block; width: 18px; height: 4px; background: #3b82f6;' }, { name: 'square = best weight S+I', sw: 'display: inline-block; width: 12px; height: 12px; border: 1px solid #f2f2f2; background: #6b6b74;' }] });
 }
}`, 'Gv', 1500);
 return { E, F, G: G_ };
};
