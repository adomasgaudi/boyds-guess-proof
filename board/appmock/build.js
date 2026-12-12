// Builds the Live Agent Status copy frame and three improvement mockups from data.json (prep.js).
// Usage: node build.js <outdir>
const fs = require('fs'), path = require('path');
const OUT = process.argv[2] || 'out';
fs.mkdirSync(OUT, { recursive: true });
const D = JSON.parse(fs.readFileSync(path.join(__dirname, 'data.json'), 'utf8'));
const hmOf = (m) => String(Math.floor(m / 60) % 24).padStart(2, '0') + ':' + String(Math.floor(m % 60)).padStart(2, '0');
const DATA_AT = hmOf(D.now);

// ---------- shared engine (runs inside every frame) ----------
const ENGINE = String.raw`
const hm = (m) => String(Math.floor(m / 60) % 24).padStart(2, '0') + ':' + String(Math.floor(m % 60)).padStart(2, '0');
const hms = (m) => hm(m) + ':' + String(Math.floor((m * 60) % 60)).padStart(2, '0');
const T0 = 932, TN = G.now; try { window.__G = G; } catch (e) {}
const SS = G.ss, RQ = G.reqs;
const TOPIC = { godel: ['Gödel mathematics', '#d4d4d8'], hunt: ['Hunt for a result', '#f0e442'], board: ['Progress board', '#34c38f'], show: ['Decks, post, paper', '#e48fc3'], team: ['Running the team', '#a78bfa'] };
const TOPICS = ['godel', 'hunt', 'board', 'show', 'team'];
const ICON = {
 exec: 'M10 2.5l2.2 4.6 5 .7-3.6 3.5.9 5-4.5-2.4-4.5 2.4.9-5L2.8 7.8l5-.7z',
 orch: 'M10 3v4M10 7L4.5 12M10 7l5.5 5M10 7v5M3 12.5h3v3H3zM8.5 12.5h3v3h-3zM14 12.5h3v3h-3zM8.5 1.5h3v3h-3z',
 board: 'M3 3h6v6H3zM11 3h6v4h-6zM11 9h6v8h-6zM3 11h6v6H3z',
 show: 'M2.5 4h15v10h-15zM8.5 6.8v4.4l3.8-2.2zM7 17h6',
 lean: 'M10 2.5l6 2.5v4.5c0 4-2.7 6.6-6 8-3.3-1.4-6-4-6-8V5zM7 10l2.2 2.2L13.5 8',
 math: 'M15 4H6l5 6-5 6h9',
 look: 'M8.5 3.5a5 5 0 1 1 0 10a5 5 0 0 1 0-10zM12.2 12.2L17 17'
};
const KINDNAME = { exec: 'executive orchestrator (your chat)', orch: 'orchestrator', board: 'board / app', show: 'deck, post, video', lean: 'Lean proof', math: 'mathematics', look: 'research, review' };
const WORK = '#3b82f6', ASK = '#ef4444', LINE = '#26262a', LINE2 = '#3a3a40', FG = '#f2f2f2', FG2 = '#b5b5ba', FG3 = '#8a8a92', BG = '#0f0f10', RAIL = '#131315', HOV = '#1c1c1f';
const HATCH = 'background: repeating-linear-gradient(135deg, #3b82f6 0 3px, rgba(59,130,246,0.25) 3px 7px);';
// state of a session at minute t: null (not started), 'w', 'a', 'q' (working, log quiet), 'i'
function stAt(s, t) {
 if (t < s.s) return null; let v = 'i';
 for (const h of s.h) { if (h[0] <= t) v = h[1]; else break; }
 if (v === 'w') for (const g of s.g) if (t >= g[0] && t < g[1]) return 'q';
 return v;
}
// [from, to, state] runs clipped to [a, b], idle runs left out
function runs(s, a, b) {
 const out = []; const h = s.h;
 for (let k = 0; k < h.length; k++) {
  const p = Math.max(h[k][0], a), e = Math.min(k + 1 < h.length ? h[k + 1][0] : b, b);
  if (e <= p || h[k][1] === 'i') continue;
  if (h[k][1] === 'w' && s.g.length) { let c = p; for (const g of s.g) { if (g[1] <= c || g[0] >= e) continue; if (g[0] > c) out.push([c, g[0], 'w']); out.push([Math.max(g[0], c), Math.min(g[1], e), 'q']); c = Math.min(g[1], e); } if (c < e) out.push([c, e, 'w']); }
  else out.push([p, e, h[k][1]]);
 }
 return out;
}
function idleSince(s, t) { let since = s.s; for (const h of s.h) { if (h[0] > t) break; if (h[1] === 'i') since = h[0]; else since = null; } return since; }
const kids = SS.map(() => []); SS.forEach((s, i) => { if (s.p >= 0) kids[s.p].push(i); });
function desc(i) { const out = []; const st = [...kids[i]]; while (st.length) { const j = st.pop(); out.push(j); st.push(...kids[j]); } return out; }
const DESC = SS.map((s, i) => s.role === 'exec' ? [] : desc(i));
const groupOf = (i) => { let j = i, n = 0; while (SS[j].p >= 0 && SS[SS[j].p].role !== 'exec' && SS[SS[j].p].kind !== 'orch' && n++ < 9) j = SS[j].p; const p = SS[j].p; return p >= 0 ? p : -1; };
const isOrch = (s) => s.kind === 'orch';
const EXEC = SS.findIndex((s) => s.role === 'exec');
// an orchestrator stays listed while it works, while any agent under it works, and for 'drop' minutes after both stop
function orchShown(i, t, drop) {
 const s = SS[i]; if (t < s.s) return false; if (s.role === 'exec') return true;
 const st = stAt(s, t); if (st && st !== 'i') return true;
 for (const j of DESC[i]) { const v = stAt(SS[j], t); if (v && v !== 'i') return true; }
 let last = idleSince(s, t) ?? t; for (const j of DESC[i]) { if (SS[j].s <= t) { const q = idleSince(SS[j], t); if (q != null && q > last) last = q; } }
 return t - last < drop;
}
const href = (s) => s.loc ? 'claude://code/needs-input?session=local_' + s.loc : '';
const short = (n) => n.length > 34 ? n.slice(0, 33) + '…' : n;
const FONT = "font-family: Geist, 'Helvetica Neue', system-ui, sans-serif;", MONO = "font-family: 'Geist Mono', ui-monospace, monospace;";
const SEG = 'display: inline-flex; gap: 2px; padding: 3px; background: ' + RAIL + '; border: 1px solid ' + LINE + '; border-radius: 10px;';
const segBtn = (on) => 'height: 34px; padding: 0 10px; white-space: nowrap; border: 0; border-radius: 7px; font-size: 15px; ' + (on ? 'background: ' + BG + '; color: ' + FG + '; font-weight: 600; box-shadow: inset 0 0 0 1px ' + LINE2 + ';' : 'background: transparent; color: ' + FG2 + ';');
class Engine extends DCLogic {
 tick() { const s = this.state; const t = Math.min(TN, s.t + s.speed / 600); this.setState({ t, playing: t < TN }); if (t >= TN) this.stop(); }
 play() { this.stop(); let t = this.state.t; if (t >= TN - 0.01) t = Math.max(T0, TN - this.state.win); this.setState({ t, playing: true }); this.timer = setInterval(() => this.tick(), 100); }
 stop() { if (this.timer) clearInterval(this.timer); this.timer = null; }
 hover(k) { if (this.state.hov !== k) this.setState({ hov: k }); }
 common() {
  const s = this.state, t = s.t, W = s.win, x0 = t - W;
  return {
   clock: hm(t), clockS: hms(t), tInt: Math.round(t), tMin: T0, tMax: Math.ceil(TN),
   playText: s.playing ? 'Pause' : (t >= TN - 0.01 ? 'Replay' : 'Play'),
   toggle: () => { if (s.playing) { this.stop(); this.setState({ playing: false }); } else this.play(); },
   live: () => { this.stop(); this.setState({ t: TN, playing: false }); },
   scrub: (e) => { this.stop(); this.setState({ t: +e.target.value, playing: false }); }, x0, W
  };
 }
 pop(hov, t) {
  // the prompt behind a hovered row
  if (!hov) return { st: 'display: none;' };
  const [k, i] = hov.split(':'); let r = null, head = '', foot = '';
  if (k === 'r') { r = RQ[+i]; head = 'You → Orchestrator - Godel · ' + r.hm; const n = r.agents.filter((j) => SS[j].s <= t).length; foot = n ? n + (n > 1 ? ' agents' : ' agent') + ' from this request' : 'no agent from this request'; }
  else { const a = SS[+i]; if (a.root == null) { head = a.n; foot = KINDNAME[a.role === 'exec' ? 'exec' : a.kind]; r = null; } else { r = RQ[a.root]; head = 'You → Orchestrator - Godel · ' + r.hm + (a.approx ? ' (≈)' : ''); foot = short(a.n) + ' started ' + hm(a.s) + (a.s - r.m >= 1 ? ', ' + Math.round(a.s - r.m) + ' min after you gave it' : ''); } }
  return { head, text: r ? r.text : 'Your own chat with the executive orchestrator; every request below starts here.', label: r ? r.label : '', foot, labSt: r ? 'font-size: 13px; font-weight: 600; color: ' + TOPIC[r.cat][1] + ';' : 'display: none;' };
 }
}
`;

// ---------- shared markup pieces ----------
const HEAD = (title) => `<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<title>${title}</title>
<script src="./support.js"></script>
</head>
<body>
<x-dc>
<helmet>
<link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Geist:wght@400;500;600;700&amp;family=Geist+Mono:wght@400;500;600&amp;display=swap">
<style>
body{margin:0;background:#0f0f10}
button{font:inherit;cursor:pointer}
a{color:inherit}
button:focus-visible,input:focus-visible,a:focus-visible{outline:2px solid #60a5fa;outline-offset:2px}
input[type=range]{accent-color:#f2f2f2}
.lx, .lx *{scrollbar-color:#3a3a40 #0f0f10}
.rw{transition: top 1s cubic-bezier(.2,.7,.2,1), opacity 1s}
.rw:hover{background:#1c1c1f}
.nm:hover{text-decoration:underline}
@media (prefers-reduced-motion: reduce){.rw{transition:none}}
</style>
</helmet>
`;
const TAIL = (cls, init, h) => `</x-dc>
<script type="text/x-dc" data-dc-script data-props='{"$preview":{"width":1200,"height":${h}}}'>
const G = ${JSON.stringify(D)};
${ENGINE}
${cls}
class Component extends ${init} {}
</script>
</body>
</html>
`;
// row: stripe, icon, link or plain name, sub line, bars, marks, tag
const ROW = `<sc-for list="{{rows}}" as="r"><div class="rw" style="{{r.st}}" onMouseEnter="{{r.enter}}" onMouseLeave="{{r.leave}}">
<div style="{{r.stripeSt}}"></div>
<svg viewBox="0 0 20 20" aria-hidden="true" style="{{r.iconSt}}"><path style="d: path('{{r.icon}}')" fill="{{r.iconFill}}" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round"></path></svg>
<a class="nm" href="{{r.href}}" target="_blank" rel="noopener" style="{{r.linkSt}}">{{r.name}}</a><span style="{{r.plainSt}}">{{r.name}}</span>
<div style="{{r.subSt}}">{{r.sub}}</div>
<sc-for list="{{r.bars}}" as="b"><div style="{{b.st}}"></div></sc-for>
<sc-for list="{{r.marks}}" as="k"><div style="{{k.st}}">{{k.txt}}</div></sc-for>
<div style="{{r.tagSt}}">{{r.tag}}</div>
</div></sc-for>`;
const POP = `<div style="{{pop.st}}"><div style="font-size: 13px; line-height: 18px; color: #b5b5ba; font-family: 'Geist Mono', ui-monospace, monospace">{{pop.head}}</div><div style="{{pop.labSt}}">{{pop.label}}</div><div style="font-size: 15px; line-height: 22px; color: #f2f2f2">{{pop.text}}</div><div style="font-size: 13px; line-height: 18px; color: #b5b5ba">{{pop.foot}}</div></div>`;
const TICKS = `<sc-for list="{{ticks}}" as="x"><div style="{{x.line}}"></div><div style="{{x.lab}}">{{x.text}}</div></sc-for>`;
// bottom control bar shared by the three mockups
const BAR = (extra, opt = {}) => `<div style="flex: none; border-top: 1px solid #26262a; background: #131315; padding: 12px 20px 14px; display: flex; flex-direction: column; gap: 10px">
<div style="display: flex; align-items: center; gap: 14px">
<button type="button" onClick="{{toggle}}" style="min-width: 96px; height: 40px; border: 0; border-radius: 8px; background: #f2f2f2; color: #0b0b0c; font-size: 16px; font-weight: 600">{{playText}}</button>
<button type="button" onClick="{{live}}" style="height: 40px; padding: 0 14px; border: 1px solid #3a3a40; border-radius: 8px; background: #0f0f10; color: #f2f2f2; font-size: 15px">Live</button>
<span style="font-family: 'Geist Mono', ui-monospace, monospace; font-size: 30px; line-height: 34px; font-weight: 600; color: #f2f2f2; min-width: 96px">{{clock}}</span>
<label for="scrub" style="position: absolute; left: -9999px">Time</label>
<input id="scrub" type="range" min="{{tMin}}" max="{{tMax}}" step="1" value="{{tInt}}" onChange="{{scrub}}" onInput="{{scrub}}" style="flex: 1 1 auto; min-width: 200px; height: 28px">
<div style="${'display: inline-flex; gap: 2px; padding: 3px; background: #0f0f10; border: 1px solid #26262a; border-radius: 10px;'}"><sc-for list="{{speeds}}" as="b"><button type="button" onClick="{{b.pick}}" style="{{b.st}}">{{b.label}}</button></sc-for></div>
</div>
<div style="display: flex; align-items: center; gap: 10px 18px; flex-wrap: wrap; font-size: 14px; color: #b5b5ba">
<div style="display: inline-flex; gap: 2px; padding: 3px; background: #0f0f10; border: 1px solid #26262a; border-radius: 10px;"><sc-for list="{{wins}}" as="b"><button type="button" onClick="{{b.pick}}" style="{{b.st}}">{{b.label}}</button></sc-for></div>
${opt.noOrch ? '' : `<button type="button" role="switch" aria-checked="{{orchOn}}" onClick="{{flipOrch}}" style="{{orchSt}}"><span style="{{orchKnob}}"></span>Orchestrators</button>
<span>drop idle after</span>
<div style="display: inline-flex; gap: 2px; padding: 3px; background: #0f0f10; border: 1px solid #26262a; border-radius: 10px;"><sc-for list="{{drops}}" as="b"><button type="button" onClick="{{b.pick}}" style="{{b.st}}">{{b.label}}</button></sc-for></div>`}
${extra}
<span style="margin-left: auto; font-size: 13px; color: #8a8a92">session logs · ${DATA_AT} Vilnius, 8 Dec</span>
</div>
</div>`;

// controls shared by the mockups (values for BAR)
const MOCK_BASE = String.raw`
class Mock extends Engine {
 constructor(p) {
  super(p); this.state = { t: TN, playing: false, speed: 60, win: 180, orch: true, drop: 15, hov: null, topic: null };
  // a fork of the executive's chat starts when you forked it, not with the copied history
  if (!Mock.forked) { Mock.forked = true; for (const s of SS) if (s.fk != null) { let v = 'i'; for (const h of s.h) if (h[0] <= s.fk) v = h[1]; s.h = [[s.fk, v]].concat(s.h.filter((h) => h[0] > s.fk)); s.g = s.g.filter((g) => g[1] > s.fk); s.s = s.fk; } }
 }
 controls() {
  const s = this.state, b = (on) => 'height: 32px; padding: 0 11px; white-space: nowrap; border: 0; border-radius: 7px; font-size: 14px; ' + (on ? 'background: #26262a; color: #f2f2f2; font-weight: 600;' : 'background: transparent; color: #b5b5ba;');
  return {
   speeds: [[60, '60×'], [300, '300×'], [1200, '1200×']].map(([v, l]) => ({ label: l, st: b(s.speed === v), pick: () => this.setState({ speed: v }) })),
   wins: [[60, '1 h'], [180, '3 h'], [480, '8 h']].map(([v, l]) => ({ label: l, st: b(s.win === v), pick: () => this.setState({ win: v }) })),
   drops: [[15, '15 min'], [30, '30 min'], [60, '1 h']].map(([v, l]) => ({ label: l, st: b(s.drop === v), pick: () => this.setState({ drop: v }) })),
   orchOn: s.orch ? 'true' : 'false', flipOrch: () => this.setState({ orch: !s.orch }),
   orchSt: 'display: inline-flex; align-items: center; gap: 8px; height: 34px; padding: 0 12px 0 6px; border-radius: 17px; font-size: 14px; border: 1px solid ' + (s.orch ? '#3a3a40' : '#26262a') + '; background: ' + (s.orch ? '#1c1c1f' : 'transparent') + '; color: ' + (s.orch ? '#f2f2f2' : '#8a8a92') + ';',
   orchKnob: 'display: inline-block; width: 30px; height: 18px; border-radius: 9px; box-sizing: border-box; border: 2px solid ' + (s.orch ? '#f2f2f2' : '#3a3a40') + '; background: ' + (s.orch ? 'radial-gradient(circle at 21px 7px, #0f0f10 0 5px, #f2f2f2 5.5px)' : 'radial-gradient(circle at 7px 7px, #3a3a40 0 5px, transparent 5.5px)') + ';'
  };
 }
 // one agent / orchestrator row, drawn on a time axis from LX to LX+LW
 agentRow(i, y, opt) {
  const s = this.state, t = s.t, a = SS[i], W = s.win, x0 = t - W, LX = opt.LX, LW = opt.LW, X = (m) => LX + (m - x0) / W * LW, h = opt.h || 44;
  const st0 = stAt(a, t), working = st0 && st0 !== 'i', ind = opt.indent || 0;
  const bars = [];
  const by = opt.barY != null ? opt.barY : 12, bh = opt.barH || 18;
  // idle line from start (or window start) to now
  const ls = Math.max(a.s, x0); if (ls < t) bars.push({ st: 'position: absolute; top: ' + (by + bh / 2) + 'px; height: 1px; background: #3a3a40; left: ' + X(ls).toFixed(1) + 'px; width: ' + ((t - ls) / W * LW).toFixed(1) + 'px;' });
  for (const [p, e, v] of runs(a, x0, t)) bars.push({ st: 'position: absolute; top: ' + by + 'px; height: ' + bh + 'px; border-radius: 3px; left: ' + X(p).toFixed(1) + 'px; width: ' + Math.max(2, (e - p) / W * LW).toFixed(1) + 'px; ' + (v === 'a' ? 'background: ' + ASK + ';' : v === 'q' ? HATCH : 'background: ' + WORK + ';') });
  const marks = [];
  const root = a.root != null ? RQ[a.root] : null;
  if (root && !opt.noGiven && root.m >= x0 - 0.01 && root.m <= t) {
   const gx = X(root.m), sx = X(Math.min(a.s, t));
   if (sx - gx > 3) bars.unshift({ st: 'position: absolute; top: ' + (by + bh / 2) + 'px; height: 0; border-top: 2px dotted ' + FG2 + '; left: ' + gx.toFixed(1) + 'px; width: ' + (sx - gx).toFixed(1) + 'px;' });
   marks.push({ txt: '▼', st: 'position: absolute; top: ' + (by - 13) + 'px; left: ' + (gx - 7).toFixed(1) + 'px; width: 14px; text-align: center; font-size: 13px; line-height: 13px; color: ' + FG + ';' });
  }
  const role = a.role, icon = role === 'exec' ? ICON.exec : ICON[a.kind];
  const col = isOrch(a) ? FG : root ? TOPIC[root.cat][1] : FG2;
  const link = href(a);
  const nameBase = 'position: absolute; left: ' + (opt.nameX + ind) + 'px; top: ' + (opt.nameY != null ? opt.nameY : 5) + 'px; max-width: ' + (LX - opt.nameX - ind - 14) + 'px; font-size: ' + (opt.fs || 15) + 'px; line-height: 20px; font-weight: ' + (working ? 600 : 500) + '; color: ' + (working ? FG : FG2) + '; white-space: nowrap; overflow: hidden; text-overflow: ellipsis; text-decoration-color: #3a3a40; text-underline-offset: 3px;';
  return {
   st: 'position: absolute; left: 0; right: 0; top: ' + y + 'px; height: ' + h + 'px; border-bottom: 1px solid ' + LINE + ';' + (opt.dim ? ' opacity: 0.55;' : ''),
   enter: () => this.hover('a:' + i), leave: () => this.hover(null),
   stripeSt: opt.stripe === false ? 'display: none;' : 'position: absolute; left: ' + (opt.stripeX || 0) + 'px; top: 6px; bottom: 6px; width: 4px; border-radius: 2px; background: ' + (root ? TOPIC[root.cat][1] : 'transparent') + ';',
   icon, iconFill: role === 'exec' || working ? 'rgba(242,242,242,0.18)' : 'none',
   iconSt: 'position: absolute; left: ' + (opt.iconX + ind) + 'px; top: ' + (opt.nameY != null ? opt.nameY : 5) + 'px; width: 20px; height: 20px; color: ' + (working ? (isOrch(a) ? FG : col) : FG3) + ';',
   name: (a.role === 'junior' ? '↳ ' : '') + a.n, href: link || 'about:blank',
   linkSt: link ? nameBase + ' text-decoration-line: underline;' : 'display: none;', plainSt: link ? 'display: none;' : nameBase,
   sub: opt.sub != null ? opt.sub : '', subSt: opt.sub ? 'position: absolute; left: ' + (opt.nameX + ind) + 'px; top: 25px; max-width: ' + (LX - opt.nameX - ind - 14) + 'px; font-size: 13px; line-height: 17px; color: ' + FG3 + '; white-space: nowrap; overflow: hidden; text-overflow: ellipsis;' : 'display: none;',
   bars, marks, tag: '', tagSt: 'display: none;'
  };
 }
 // a request row: its label, the ▼ when you gave it, a dashed stub when no agent came of it
 reqRow(r, y, opt) {
  const s = this.state, t = s.t, W = s.win, x0 = t - W, LX = opt.LX, LW = opt.LW, X = (m) => LX + (m - x0) / W * LW, h = opt.h || 40;
  const n = r.agents.filter((j) => SS[j].s <= t).length, none = n === 0;
  const bars = [], marks = [];
  if (r.m >= x0 - 0.01) {
   marks.push({ txt: '▼', st: 'position: absolute; top: ' + (opt.markY || 6) + 'px; left: ' + (X(r.m) - 8).toFixed(1) + 'px; width: 16px; text-align: center; font-size: 16px; line-height: 16px; color: ' + TOPIC[r.cat][1] + ';' });
   if (none) bars.push({ st: 'position: absolute; top: ' + ((opt.markY || 6) + 8) + 'px; height: 0; border-top: 2px dashed ' + ASK + '; left: ' + (X(r.m) + 8).toFixed(1) + 'px; width: ' + Math.max(0, Math.min(X(t), X(r.m) + 60) - X(r.m) - 8).toFixed(1) + 'px; opacity: 0.8;' });
  }
  const base = 'position: absolute; left: ' + opt.nameX + 'px; top: ' + (opt.nameY != null ? opt.nameY : 4) + 'px; max-width: ' + (LX - opt.nameX - 14) + 'px; font-size: ' + (opt.fs || 15) + 'px; line-height: 20px; white-space: nowrap; overflow: hidden; text-overflow: ellipsis; color: ' + (none ? FG2 : FG) + ';' + (none ? ' font-style: italic;' : ' font-weight: 600;');
  return {
   st: 'position: absolute; left: 0; right: 0; top: ' + y + 'px; height: ' + h + 'px;' + (opt.bg ? ' background: ' + opt.bg + ';' : '') + (opt.line === false ? '' : ' border-bottom: 1px solid ' + LINE + ';'),
   enter: () => this.hover('r:' + r.i), leave: () => this.hover(null),
   stripeSt: 'position: absolute; left: ' + (opt.stripeX || 0) + 'px; top: 6px; bottom: 6px; width: 4px; border-radius: 2px; background: ' + TOPIC[r.cat][1] + ';' + (none ? ' opacity: 0.45;' : ''),
   icon: 'M4 4h12v9H8l-4 3z', iconFill: 'none', iconSt: 'position: absolute; left: ' + opt.iconX + 'px; top: ' + (opt.nameY != null ? opt.nameY : 4) + 'px; width: 20px; height: 20px; color: ' + TOPIC[r.cat][1] + ';',
   name: r.label, href: 'about:blank', linkSt: 'display: none;', plainSt: base,
   sub: r.hm + ' · ' + (none ? 'no agent' : n + (n > 1 ? ' agents' : ' agent')), subSt: opt.noSub ? 'display: none;' : 'position: absolute; left: ' + opt.nameX + 'px; top: 24px; font-size: 13px; line-height: 16px; color: ' + (none ? '#f87171' : FG3) + ';',
   bars, marks, tag: '', tagSt: 'display: none;'
  };
 }
 ticks(LX, LW, top, bottom) {
  const s = this.state, t = s.t, W = s.win, x0 = t - W, X = (m) => LX + (m - x0) / W * LW, step = W <= 60 ? 10 : W <= 180 ? 30 : 60, out = [];
  for (let m = Math.ceil(x0 / step) * step; m <= t; m += step) { const x = X(m); if (x < LX + 2) continue; out.push({ text: hm(m), line: 'position: absolute; top: ' + top + 'px; bottom: ' + bottom + 'px; width: 1px; background: ' + LINE + '; left: ' + x.toFixed(1) + 'px;', lab: 'position: absolute; top: ' + (top - 22) + 'px; width: 60px; margin-left: -30px; text-align: center; font-size: 13px; color: ' + FG3 + '; ' + MONO + ' left: ' + x.toFixed(1) + 'px;' }); }
  return out;
 }
 nowLine(LX, LW) { return 'position: absolute; top: 0; bottom: 0; width: 2px; background: ' + FG + '; left: ' + (LX + LW - 1) + 'px; z-index: 3;'; }
 popAt(y, listH, left, width) {
  const p = this.pop(this.state.hov, this.state.t); if (!p.head) return p;
  const below = y + 300 < listH;
  p.st = 'position: absolute; z-index: 30; left: ' + left + 'px; width: ' + width + 'px; ' + (below ? 'top: ' + y + 'px;' : 'bottom: ' + Math.max(4, listH - y + 4) + 'px;') + ' box-sizing: border-box; padding: 12px 14px; display: flex; flex-direction: column; gap: 6px; background: #1c1c1f; border: 1px solid #3a3a40; border-radius: 12px; box-shadow: 0 10px 30px rgba(0,0,0,0.5); pointer-events: none;';
  return p;
 }
 visibleOrchs(t) { const s = this.state; return SS.map((a, i) => i).filter((i) => isOrch(SS[i]) && orchShown(i, t, s.drop)).sort((a, b) => (SS[a].role === 'exec' ? -1 : 0) - (SS[b].role === 'exec' ? -1 : 0) || SS[a].s - SS[b].s); }
 // agents with anything inside the window
 inWindow(t, x0) { return SS.map((a, i) => i).filter((i) => !isOrch(SS[i]) && SS[i].s <= t && (stAt(SS[i], t) !== 'i' || SS[i].e >= x0 || SS[i].s >= x0)); }
}
`;

// ---------- frame 0: copy of the app as it is ----------
function frameCopy() {
 const H = 1500;
 const markup = `<div class="lx" style="width: 100%; height: ${H}px; box-sizing: border-box; background: #0f0f10; color: #f2f2f2; font-family: Geist, 'Helvetica Neue', system-ui, sans-serif; display: flex; flex-direction: column; overflow: hidden">
<div style="flex: none; padding: 26px 40px 18px; border-bottom: 1px solid #26262a">
<div style="display: flex; align-items: center; gap: 12px"><span style="font-size: 24px; line-height: 30px; font-weight: 600">Who is working now</span><span style="font-size: 13px; line-height: 18px; padding: 2px 10px; border: 1px solid #3a3a40; border-radius: 12px; color: #b5b5ba">desktop app: reading the logs directly</span></div>
<div style="margin-top: 10px; font-family: 'Geist Mono', ui-monospace, monospace; font-size: 30px; line-height: 38px; font-weight: 600">loaded {{stamp}}, waiting for the next change</div>
<div style="margin-top: 6px; font-size: 15px; color: #b5b5ba">snapshot taken on the PC {{stamp2}}</div>
</div>
<div style="flex: none; display: flex; align-items: center; gap: 12px; padding: 14px 40px; border-bottom: 1px solid #26262a; background: #0f0f10">
<div style="display: inline-flex; gap: 2px; padding: 3px; background: #131315; border: 1px solid #26262a; border-radius: 10px;"><sc-for list="{{views}}" as="b"><button type="button" style="{{b.st}}">{{b.label}}</button></sc-for></div>
<span style="font-family: 'Geist Mono', ui-monospace, monospace; font-size: 34px; line-height: 40px; font-weight: 600; margin-left: 6px">{{clockS}}</span><span style="font-family: 'Geist Mono', ui-monospace, monospace; font-size: 14px; color: #b5b5ba; align-self: flex-end; margin-bottom: 6px">{{liveTxt}}</span>
<button type="button" onClick="{{toggle}}" style="height: 44px; min-width: 84px; border: 0; border-radius: 8px; background: #f2f2f2; color: #0b0b0c; font-size: 16px; font-weight: 600">{{playText}}</button>
<button type="button" onClick="{{live}}" style="height: 44px; padding: 0 14px; border: 0; border-radius: 8px; background: #131315; color: #f2f2f2; font-size: 16px; font-weight: 600">Live</button>
<label for="scrub0" style="position: absolute; left: -9999px">Time</label>
<input id="scrub0" type="range" min="{{tMin}}" max="{{tMax}}" step="1" value="{{tInt}}" onChange="{{scrub}}" onInput="{{scrub}}" style="flex: 1 1 auto; min-width: 120px; height: 28px">
<div style="display: inline-flex; gap: 2px; padding: 3px; background: #131315; border: 1px solid #26262a; border-radius: 10px;"><sc-for list="{{speeds}}" as="b"><button type="button" onClick="{{b.pick}}" style="{{b.st}}">{{b.label}}</button></sc-for></div>
<div style="display: inline-flex; gap: 2px; padding: 3px; background: #131315; border: 1px solid #26262a; border-radius: 10px;"><sc-for list="{{wins}}" as="b"><button type="button" onClick="{{b.pick}}" style="{{b.st}}">{{b.label}}</button></sc-for></div>
</div>
<div style="position: relative; flex: none; height: 30px">${TICKS.replace('{{ticks}}', '{{ticksTop}}')}</div>
<div class="lx" style="position: relative; flex: 1 1 auto; min-height: 0; overflow-y: auto; overflow-x: hidden">
<div style="{{listSt}}">
${TICKS}
<div style="{{nowSt}}"></div>
${ROW}
<div style="{{agHeadSt}}">Agents · the 10 newest</div>
<button type="button" onClick="{{more}}" style="{{moreSt}}">{{moreTxt}}</button>
</div>
</div>
</div>
`;
 const cls = String.raw`
class Copy extends Engine {
 constructor(p) { super(p); this.state = { t: TN, playing: false, speed: 60, win: 180, more: false, hov: null }; }
 renderVals() {
  const s = this.state, t = s.t, W = s.win, x0 = t - W, LX = 360, LW = 760, X = (m) => LX + (m - x0) / W * LW, RH = 62;
  const c = this.common();
  const b = (on) => segBtn(on).replace('height: 34px', 'height: 38px');
  const rows = []; let y = 0;
  const sq = (on) => 'M3 3h14v14H3z';
  const mkRow = (i, sub, extra) => {
   const a = SS[i], st = stAt(a, t), on = st && st !== 'i';
   const bars = [], marks = [];
   const ls = Math.max(a.s, x0); if (ls < t) bars.push({ st: 'position: absolute; top: 30px; height: 1px; background: #3a3a40; left: ' + X(ls).toFixed(1) + 'px; width: ' + ((t - ls) / W * LW).toFixed(1) + 'px;' });
   for (const [p, e, v] of runs(a, x0, t)) bars.push({ st: 'position: absolute; top: 18px; height: 24px; left: ' + X(p).toFixed(1) + 'px; width: ' + Math.max(2, (e - p) / W * LW).toFixed(1) + 'px; ' + (v === 'a' ? 'background: #b91c1c;' : v === 'q' ? 'background: repeating-linear-gradient(135deg, #7aa7f7 0 3px, rgba(122,167,247,0.3) 3px 7px);' : 'background: #7aa7f7;') });
   if (extra) extra(bars, marks);
   return { st: 'position: absolute; left: 0; right: 0; top: ' + y + 'px; height: ' + RH + 'px; border-bottom: 1px solid #26262a;', enter: () => {}, leave: () => {},
    stripeSt: 'display: none;', icon: 'M4 4h12v12H4z', iconFill: on ? '#7aa7f7' : 'none', iconSt: 'position: absolute; left: 40px; top: 15px; width: 16px; height: 16px; color: ' + (on ? '#7aa7f7' : '#f2f2f2') + ';',
    name: a.n, href: 'about:blank', linkSt: 'display: none;', plainSt: 'position: absolute; left: 60px; top: 10px; max-width: 296px; font-size: ' + (a.n.length > 30 ? 15 : 17) + 'px; line-height: 24px; font-weight: 600; white-space: nowrap; overflow: hidden; text-overflow: ellipsis;',
    sub, subSt: sub ? 'position: absolute; left: 40px; top: 34px; max-width: 320px; font-size: 14px; line-height: 20px; color: #b5b5ba; white-space: nowrap; overflow: hidden; text-overflow: ellipsis;' : 'display: none;', bars, marks, tag: '', tagSt: 'display: none;' };
  };
  // orchestrators, oldest first (forks of the executive first, as the app lists them)
  const orchs = SS.map((a, i) => i).filter((i) => isOrch(SS[i]) && SS[i].s <= t).sort((a, b) => (SS[a].role === 'fork' ? 0 : 1) - (SS[b].role === 'fork' ? 0 : 1) || SS[a].s - SS[b].s || SS[a].n.localeCompare(SS[b].n));
  for (const i of orchs) {
   const a = SS[i]; let sub = '';
   const reqs = a.role === 'exec' || a.role === 'fork' ? RQ.filter((r) => r.m <= t && r.m >= a.s) : [];
   if (reqs.length) { const L = reqs[reqs.length - 1]; sub = 'latest request: ' + (a.role === 'exec' && L.m < 1306 ? L.label : 'not labelled yet') + ' · ' + L.hm; }
   rows.push(mkRow(i, sub, (bars, marks) => { for (const r of reqs) if (r.m >= x0) marks.push({ txt: '', st: 'position: absolute; top: 14px; height: 32px; width: 2px; background: #f2f2f2; left: ' + X(r.m).toFixed(1) + 'px;' }); }));
   y += RH;
   if (a.role === 'exec') {
    // "No agent yet": a request in the executive's current open turn that has started nothing yet
    const since = idleSince(a, t); const open = since == null;
    if (open) { let turn = a.s; for (const h of a.h) { if (h[0] > t) break; if (h[1] !== 'i') { if (turn == null) turn = h[0]; } else turn = null; } }
    const st0 = stAt(a, t);
    if (st0 && st0 !== 'i') { let ts = a.s; for (let k = 0; k < a.h.length && a.h[k][0] <= t; k++) if (a.h[k][1] !== 'i' && (k === 0 || a.h[k - 1][1] === 'i')) ts = a.h[k][0];
     for (const r of RQ) if (r.m >= ts - 0.5 && r.m <= t && !r.agents.some((j) => SS[j].s <= t)) {
      rows.push({ st: 'position: absolute; left: 0; right: 0; top: ' + y + 'px; height: ' + RH + 'px; border-bottom: 1px solid #26262a; background: #131315;', enter: () => {}, leave: () => {}, stripeSt: 'display: none;', icon: 'M4 4h12v12H4z', iconFill: 'none', iconSt: 'position: absolute; left: 40px; top: 15px; width: 16px; height: 16px; color: #3a3a40;', name: 'No agent yet', href: 'about:blank', linkSt: 'display: none;', plainSt: 'position: absolute; left: 60px; top: 10px; font-size: 17px; line-height: 24px; font-weight: 600; color: #b5b5ba;', sub: 'request, ' + (r.m < 1306 ? r.label : 'not labelled yet') + ' · given ' + r.hm, subSt: 'position: absolute; left: 40px; top: 34px; font-size: 14px; line-height: 20px; color: #b5b5ba;',
       bars: [{ st: 'position: absolute; top: 30px; height: 0; border-top: 2px dashed #ef4444; left: ' + X(Math.max(r.m, x0)).toFixed(1) + 'px; width: ' + ((t - Math.max(r.m, x0)) / W * LW).toFixed(1) + 'px;' }], marks: r.m >= x0 ? [{ txt: '▼', st: 'position: absolute; top: 6px; left: ' + (X(r.m) - 7).toFixed(1) + 'px; font-size: 14px; color: #f2f2f2;' }] : [], tag: '', tagSt: 'display: none;' });
      y += RH; }
    }
   }
  }
  const agY = y; y += 50;
  // agents: the 10 newest by start, then the long tail
  const ag = SS.map((a, i) => i).filter((i) => !isOrch(SS[i]) && SS[i].s <= t).sort((a, b) => SS[b].s - SS[a].s);
  const shown = s.more ? ag : ag.slice(0, 10);
  for (const i of shown) {
   const a = SS[i], g = groupOf(i), gname = g >= 0 ? SS[g].n.replace('Orchestrator - ', '') : '';
   rows.push(mkRow(i, gname + ' · ' + (a.dl ? a.dl : 'request not labelled yet'), (bars, marks) => {
    if (a.handed != null && a.handed >= x0 - 0.01) { const gx = X(a.handed), sx = X(a.s); marks.push({ txt: '▼', st: 'position: absolute; top: 2px; left: ' + (gx - 7).toFixed(1) + 'px; font-size: 14px; color: #f2f2f2;' }); if (sx - gx > 3) bars.unshift({ st: 'position: absolute; top: 30px; height: 0; border-top: 2px dotted #f2f2f2; left: ' + gx.toFixed(1) + 'px; width: ' + (sx - gx).toFixed(1) + 'px;' }); }
   }));
   y += RH;
  }
  const ticks = [], ticksTop = [], step = W <= 60 ? 10 : W <= 180 ? 30 : 60;
  for (let m = Math.ceil(x0 / step) * step; m <= t; m += step) { const x = X(m); ticks.push({ text: '', line: 'position: absolute; top: 0; bottom: 0; width: 1px; background: #26262a; left: ' + x.toFixed(1) + 'px;', lab: 'display: none;' }); ticksTop.push({ text: hm(m), line: 'display: none;', lab: 'position: absolute; top: 6px; width: 60px; margin-left: -30px; text-align: center; font-size: 13px; color: #b5b5ba; ' + MONO + ' left: ' + x.toFixed(1) + 'px;' }); }
  return Object.assign(c, {
   stamp: hms(TN) + '.377', stamp2: hms(TN) + '.341', liveTxt: t >= TN - 0.01 ? 'live' : 'replay',
   views: ['Timeline', 'Lists', 'Tutorial'].map((l, k) => ({ label: l, st: b(k === 0) })),
   speeds: [[1, '1×'], [10, '10×'], [60, '60×']].map(([v, l]) => ({ label: l, st: b(s.speed === v), pick: () => this.setState({ speed: v }) })),
   wins: [[15, '15 min'], [30, '30 min'], [60, '1 h'], [180, '3 h'], [1440, 'Day']].map(([v, l]) => ({ label: l, st: b(s.win === v), pick: () => this.setState({ win: v }) })),
   rows, ticks, ticksTop,
   listSt: 'position: relative; height: ' + (y + 70) + 'px;',
   nowSt: 'position: absolute; top: 0; bottom: 0; width: 2px; background: #b5b5ba; left: ' + (LX + LW - 1) + 'px;',
   agHeadSt: 'position: absolute; left: 40px; top: ' + (agY + 16) + 'px; font-size: 17px; font-weight: 600;',
   more: () => this.setState({ more: !s.more }), moreTxt: s.more ? 'hide older agents' : (ag.length - shown.length) + ' older agents: show',
   moreSt: ag.length > 10 ? 'position: absolute; left: 40px; top: ' + (y + 14) + 'px; height: 38px; padding: 0 14px; border: 1px solid #3a3a40; border-radius: 8px; background: #131315; color: #f2f2f2; font-size: 15px;' : 'display: none;'
  });
 }
}`;
 return HEAD('Live Agent Status, as it is') + markup + TAIL(MOCK_BASE.replace('class Mock extends Engine', 'class MockUnused extends Engine') + cls, 'Copy', H);
}

// ---------- mockup A: topic lanes ----------
function frameA() {
 const H = 1500;
 const markup = `<div class="lx" style="width: 100%; height: ${H}px; box-sizing: border-box; background: #0f0f10; color: #f2f2f2; font-family: Geist, 'Helvetica Neue', system-ui, sans-serif; display: flex; flex-direction: column; overflow: hidden">
<div class="lx" style="position: relative; flex: 1 1 auto; min-height: 0; overflow-y: auto; overflow-x: hidden">
<div style="{{listSt}}">
${TICKS}
<div style="{{nowSt}}"></div>
<sc-for list="{{heads}}" as="h"><div style="{{h.st}}"><span style="{{h.sw}}"></span><span style="font-weight: 600; color: #f2f2f2">{{h.name}}</span><span style="color: #b5b5ba">{{h.count}}</span></div></sc-for>
${ROW}
${POP}
</div>
</div>
${BAR('')}
</div>
`;
 const cls = String.raw`
class A extends Mock {
 renderVals() {
  const s = this.state, t = s.t, x0 = t - s.win, LX = 380, LW = 780, c = this.common();
  const rows = [], heads = []; let y = 34;
  if (s.orch) {
   const os = this.visibleOrchs(t);
   heads.push({ st: 'position: absolute; left: 20px; top: ' + y + 'px; height: 30px; display: flex; align-items: center; gap: 10px; font-size: 15px;', sw: 'display: inline-block; width: 12px; height: 12px; border: 2px solid #f2f2f2; border-radius: 2px;', name: 'Orchestrators', count: os.length + ' active' }); y += 32;
   for (const i of os) { rows.push(this.agentRow(i, y, { LX, LW, iconX: 24, nameX: 52, stripe: false, h: 40, barY: 11, sub: '' })); y += 40; }
   y += 10;
  }
  const ag = this.inWindow(t, x0);
  for (const k of TOPICS) {
   const rs = RQ.filter((r) => r.cat === k && r.m <= t && (r.m >= x0 || r.agents.some((j) => ag.includes(j)))).sort((a, b) => b.m - a.m);
   if (s.topic && s.topic !== k) continue;
   const nAg = rs.reduce((n, r) => n + r.agents.filter((j) => SS[j].s <= t).length, 0), nW = rs.reduce((n, r) => n + r.agents.filter((j) => { const v = stAt(SS[j], t); return v && v !== 'i'; }).length, 0);
   heads.push({ st: 'position: absolute; left: 0; right: 0; top: ' + y + 'px; height: 34px; display: flex; align-items: center; gap: 10px; padding-left: 20px; font-size: 16px; background: #131315; border-top: 1px solid #26262a; border-bottom: 1px solid #26262a;', sw: 'display: inline-block; width: 14px; height: 14px; border-radius: 3px; background: ' + TOPIC[k][1] + ';', name: TOPIC[k][0], count: rs.length + ' requests · ' + nAg + ' agents · ' + nW + ' working' }); y += 36;
   for (const r of rs) {
    const kids = r.agents.filter((j) => SS[j].s <= t && ag.includes(j));
    rows.push(this.reqRow(r, y, { LX, LW, iconX: 18, nameX: 46, stripeX: 4, h: 44 })); y += 44;
    for (const j of kids) { rows.push(this.agentRow(j, y, { LX, LW, iconX: 46, nameX: 74, stripe: false, h: 36, barY: 9, barH: 18, indent: SS[j].role === 'junior' ? 22 : 0, noGiven: false, fs: 15, nameY: 8 })); y += 36; }
   }
  }
  return Object.assign(c, this.controls(), { rows, heads, ticks: this.ticks(LX, LW, 24, 0), nowSt: this.nowLine(LX, LW), listSt: 'position: relative; min-height: 100%; height: ' + (y + 16) + 'px;', pop: this.popFor(rows, y + 16, LX - 360, 520) });
 }
}`;
 return HEAD('Mockup A: topic lanes') + markup + TAIL(MOCK_BASE + POPFOR + cls, 'A', H);
}
// find the hovered row's y and put the popover there
const POPFOR = String.raw`
Mock.prototype.popFor = function (rows, listH, left, width) {
 const hk = this.state.hov; if (!hk) return { st: 'display: none;' };
 let y = null; for (const r of rows) if (r.key === hk) { y = r.y + r.h; break; }
 if (y == null) return { st: 'display: none;' };
 return this.popAt(y, listH, Math.max(8, left), width);
};
const _ar = Mock.prototype.agentRow, _rr = Mock.prototype.reqRow;
Mock.prototype.agentRow = function (i, y, o) { const r = _ar.call(this, i, y, o); r.key = 'a:' + i; r.y = y; r.h = o.h || 44; if (this.state.hov === r.key) r.st += ' background: #1c1c1f;'; return r; };
Mock.prototype.reqRow = function (q, y, o) { const r = _rr.call(this, q, y, o); r.key = 'r:' + q.i; r.y = y; r.h = o.h || 40; if (this.state.hov === r.key) r.st += ' background: #1c1c1f;'; return r; };
`;

// ---------- mockup B: one track per request ----------
function frameB() {
 const H = 1500;
 const markup = `<div class="lx" style="width: 100%; height: ${H}px; box-sizing: border-box; background: #0f0f10; color: #f2f2f2; font-family: Geist, 'Helvetica Neue', system-ui, sans-serif; display: flex; flex-direction: column; overflow: hidden">
<div style="flex: none; display: flex; height: 44px; margin: 14px 20px 6px; border-radius: 10px; overflow: hidden; border: 1px solid #26262a"><sc-for list="{{segs}}" as="g"><button type="button" onClick="{{g.pick}}" style="{{g.st}}"><span style="{{g.nameSt}}">{{g.name}}</span><span style="font-family: 'Geist Mono', ui-monospace, monospace; font-size: 15px">{{g.n}}</span></button></sc-for></div>
<div class="lx" style="position: relative; flex: 1 1 auto; min-height: 0; overflow-y: auto; overflow-x: hidden">
<div style="{{listSt}}">
${TICKS}
<div style="{{nowSt}}"></div>
<sc-for list="{{tracks}}" as="k"><div style="{{k.st}}"></div></sc-for>
${ROW}
${POP}
</div>
</div>
${BAR('')}
</div>
`;
 const cls = String.raw`
class B extends Mock {
 renderVals() {
  const s = this.state, t = s.t, x0 = t - s.win, LX = 380, LW = 780, X = (m) => LX + (m - x0) / s.win * LW, c = this.common();
  const rows = [], tracks = []; let y = 30;
  if (s.orch) {
   const os = this.visibleOrchs(t);
   const top = y;
   for (const i of os) { rows.push(this.agentRow(i, y, { LX, LW, iconX: 22, nameX: 50, stripe: false, h: 34, barY: 8, barH: 16, nameY: 6, fs: 14 })); y += 34; }
   tracks.push({ st: 'position: absolute; left: 12px; right: 12px; top: ' + (top - 2) + 'px; height: ' + (y - top + 4) + 'px; border: 1px solid #3a3a40; border-radius: 10px; pointer-events: none;' });
   y += 14;
  }
  const ag = this.inWindow(t, x0);
  const rs = RQ.filter((r) => r.m <= t && (!s.topic || r.cat === s.topic) && (r.m >= x0 || r.agents.some((j) => ag.includes(j)))).sort((a, b) => b.m - a.m);
  for (const r of rs) {
   const kids = r.agents.filter((j) => SS[j].s <= t && ag.includes(j)), none = !r.agents.some((j) => SS[j].s <= t);
   const top = y;
   rows.push(this.reqRow(r, y, { LX, LW, iconX: 22, nameX: 50, stripeX: 12, h: none ? 46 : 46, line: false })); y += 46;
   for (const j of kids) { const row = this.agentRow(j, y, { LX, LW, iconX: 50, nameX: 76, stripe: false, h: 30, barY: 7, barH: 16, nameY: 5, fs: 14, noGiven: true, indent: SS[j].role === 'junior' ? 20 : 0 }); row.st = row.st.replace('border-bottom: 1px solid #26262a;', ''); rows.push(row); y += 30; }
   // the track: a band from when you gave it to now, in the topic colour
   const gx = Math.max(LX, X(r.m));
   tracks.push({ st: 'position: absolute; left: ' + gx.toFixed(1) + 'px; width: ' + Math.max(0, X(t) - gx).toFixed(1) + 'px; top: ' + (top + 4) + 'px; height: ' + (y - top - 8) + 'px; border-radius: 6px; background: ' + TOPIC[r.cat][1] + '; opacity: ' + (none ? 0.05 : 0.09) + '; pointer-events: none;' });
   tracks.push({ st: 'position: absolute; left: 12px; right: 12px; top: ' + (y + 3) + 'px; height: 1px; background: #26262a;' });
   y += 8;
  }
  const counts = TOPICS.map((k) => RQ.filter((r) => r.cat === k && r.m <= t && r.m >= x0).length), tot = counts.reduce((a, b) => a + b, 0) || 1;
  const segs = TOPICS.map((k, n) => ({ name: TOPIC[k][0], n: counts[n], pick: () => this.setState({ topic: s.topic === k ? null : k }),
   st: 'flex: ' + Math.max(counts[n], tot * 0.17) + ' 1 0; min-width: 0; display: flex; align-items: center; justify-content: space-between; gap: 8px; padding: 0 12px; border: 0; border-right: 1px solid #0f0f10; font-size: 14px; color: #0b0b0c; background: ' + TOPIC[k][1] + '; opacity: ' + (!s.topic || s.topic === k ? 1 : 0.3) + ';' + (s.topic === k ? ' box-shadow: inset 0 0 0 3px #f2f2f2;' : ''),
   nameSt: 'font-size: 13px; line-height: 15px; text-align: left; font-weight: 600;' }));
  return Object.assign(c, this.controls(), { rows, tracks, segs, ticks: this.ticks(LX, LW, 22, 0), nowSt: this.nowLine(LX, LW), listSt: 'position: relative; min-height: 100%; height: ' + (y + 16) + 'px;', pop: this.popFor(rows, y + 16, 40, 560) });
 }
}`;
 return HEAD('Mockup B: one track per request') + markup + TAIL(MOCK_BASE + POPFOR + cls, 'B', H);
}

// ---------- mockup C: topic map + now list ----------
function frameC() {
 const H = 1500;
 const markup = `<div class="lx" style="width: 100%; height: ${H}px; box-sizing: border-box; background: #0f0f10; color: #f2f2f2; font-family: Geist, 'Helvetica Neue', system-ui, sans-serif; display: flex; flex-direction: column; overflow: hidden">
<div style="flex: 1 1 auto; min-height: 0; display: flex">
<div style="flex: none; width: 430px; border-right: 1px solid #26262a; display: flex; flex-direction: column; padding: 16px 16px 12px 20px; gap: 10px; box-sizing: border-box">
<div style="position: relative; width: 394px; height: 394px; border: 1px solid #26262a; border-radius: 12px; background: #131315; overflow: hidden">
<div style="position: absolute; left: 197px; top: 0; bottom: 0; width: 1px; background: #26262a"></div><div style="position: absolute; top: 197px; left: 0; right: 0; height: 1px; background: #26262a"></div>
<sc-for list="{{blobs}}" as="g"><div style="{{g.st}}"></div><div style="{{g.labSt}}">{{g.name}}</div></sc-for>
<sc-for list="{{dots}}" as="d"><div style="{{d.st}}" onMouseEnter="{{d.enter}}" onMouseLeave="{{d.leave}}"></div></sc-for>
<div style="position: absolute; left: 8px; bottom: 6px; font-size: 13px; color: #8a8a92; font-family: 'Geist Mono', ui-monospace, monospace">{{axX}}</div>
<div style="position: absolute; right: 8px; top: 6px; font-size: 13px; color: #8a8a92; font-family: 'Geist Mono', ui-monospace, monospace; text-align: right">{{axY}}</div>
</div>
<sc-for list="{{legend}}" as="g"><button type="button" onClick="{{g.pick}}" style="{{g.st}}"><span style="{{g.sw}}"></span><span style="flex: 1 1 auto; text-align: left">{{g.name}}</span><span style="font-family: 'Geist Mono', ui-monospace, monospace; color: #b5b5ba">{{g.n}}</span></button></sc-for>
<div style="{{qSt}}"><div style="font-size: 13px; color: #b5b5ba">{{qHead}}</div><sc-for list="{{waiting}}" as="w"><div style="{{w.st}}" onMouseEnter="{{w.enter}}" onMouseLeave="{{w.leave}}"><span style="{{w.sw}}"></span><span style="flex: 1 1 auto; white-space: nowrap; overflow: hidden; text-overflow: ellipsis">{{w.label}}</span><span style="font-family: 'Geist Mono', ui-monospace, monospace; color: #f87171">{{w.age}}</span></div></sc-for></div>
</div>
<div class="lx" style="position: relative; flex: 1 1 auto; min-width: 0; overflow-y: auto; overflow-x: hidden">
<div style="{{listSt}}">
${TICKS}
<div style="{{nowSt}}"></div>
${ROW}
${POP}
</div>
</div>
</div>
${BAR('')}
</div>
`;
 const cls = String.raw`
class C extends Mock {
 renderVals() {
  const s = this.state, t = s.t, x0 = t - s.win, LX = 400, LW = 350, c = this.common();
  const rows = []; let y = 30;
  if (s.orch) { for (const i of this.visibleOrchs(t)) { rows.push(this.agentRow(i, y, { LX, LW, iconX: 16, nameX: 44, stripe: false, h: 40, barY: 11, sub: '' })); y += 40; } y += 10; }
  // agents, newest request first; each row says how long after you gave it the agent started
  const ag = this.inWindow(t, x0).filter((j) => !s.topic || (SS[j].root != null && RQ[SS[j].root].cat === s.topic)).sort((a, b) => ((SS[b].root != null ? RQ[SS[b].root].m : 0) - (SS[a].root != null ? RQ[SS[a].root].m : 0)) || SS[b].s - SS[a].s);
  let lastRoot = null;
  for (const j of ag) {
   const a = SS[j], r = a.root != null ? RQ[a.root] : null;
   if (r && r.i !== lastRoot) { y += 4; }
   const sub = r ? 'given ' + r.hm + (a.s - r.m >= 1 ? ' · +' + Math.round(a.s - r.m) + ' min' : '') + ' · ' + r.label : '';
   rows.push(this.agentRow(j, y, { LX, LW, iconX: 16, nameX: 44, stripeX: 4, h: 50, barY: 14, barH: 20, sub, indent: a.role === 'junior' ? 18 : 0 })); y += 50; lastRoot = r ? r.i : null;
  }
  // the topic map: every request so far as a dot on the first two principal components
  const SDX = Math.sqrt(RQ.reduce((a, r) => a + r.x * r.x, 0) / RQ.length) * 2.5, SDY = Math.sqrt(RQ.reduce((a, r) => a + r.y * r.y, 0) / RQ.length) * 2.5, cl = (v) => Math.max(-1, Math.min(1, v)), P = (v) => 197 + cl(v / SDX) * 178, Pm = (v) => 197 - cl(v / SDY) * 178, cnt = {};
  const vis = RQ.filter((r) => r.m <= t);
  const dots = vis.map((r) => { const n = r.agents.filter((j) => SS[j].s <= t).length, recent = r.m >= x0, d = n ? 8 + Math.min(4, n) * 3 : 10, on = !s.topic || s.topic === r.cat, hov = s.hov === 'r:' + r.i;
   cnt[r.cat] = (cnt[r.cat] || 0) + 1;
   return { enter: () => this.hover('r:' + r.i), leave: () => this.hover(null), st: 'position: absolute; box-sizing: border-box; border-radius: 50%; left: ' + (P(r.x) - d / 2).toFixed(1) + 'px; top: ' + (Pm(r.y) - d / 2).toFixed(1) + 'px; width: ' + d + 'px; height: ' + d + 'px; ' + (n ? 'background: ' + TOPIC[r.cat][1] + ';' : 'border: 2px solid ' + TOPIC[r.cat][1] + ';') + ' opacity: ' + (on ? (recent ? 1 : 0.4) : 0.08) + ';' + (hov ? ' box-shadow: 0 0 0 3px #f2f2f2; z-index: 5;' : recent ? ' box-shadow: 0 0 0 2px #0f0f10;' : '') };
  });
  const blobs = TOPICS.map((k) => { const q = vis.filter((r) => r.cat === k); if (!q.length) return null; const mx = q.reduce((a, r) => a + r.x, 0) / q.length, my = q.reduce((a, r) => a + r.y, 0) / q.length;
   const sd = Math.sqrt(q.reduce((a, r) => a + ((r.x - mx) / SDX) ** 2 + ((r.y - my) / SDY) ** 2, 0) / q.length) * 178;
   const rad = Math.max(30, Math.min(150, sd)); const on = !s.topic || s.topic === k;
   return { name: TOPIC[k][0], st: 'position: absolute; border-radius: 50%; left: ' + (P(mx) - rad).toFixed(1) + 'px; top: ' + (Pm(my) - rad).toFixed(1) + 'px; width: ' + (2 * rad).toFixed(1) + 'px; height: ' + (2 * rad).toFixed(1) + 'px; background: ' + TOPIC[k][1] + '; opacity: ' + (s.topic === k ? 0.14 : 0) + '; pointer-events: none;', labSt: 'position: absolute; left: ' + (P(mx) - 80).toFixed(1) + 'px; top: ' + (Pm(my) - 9).toFixed(1) + 'px; width: 160px; text-align: center; font-size: 13px; font-weight: 600; color: ' + TOPIC[k][1] + '; opacity: ' + (s.topic === k ? 0.95 : 0) + '; pointer-events: none; text-shadow: 0 1px 2px #0f0f10;' }; }).filter(Boolean);
  const legend = TOPICS.map((k) => ({ name: TOPIC[k][0], n: (cnt[k] || 0) + ' requests', pick: () => this.setState({ topic: s.topic === k ? null : k }), sw: 'display: inline-block; width: 14px; height: 14px; border-radius: 50%; background: ' + TOPIC[k][1] + ';', st: 'display: flex; align-items: center; gap: 10px; height: 34px; padding: 0 12px; border: 1px solid ' + (s.topic === k ? '#f2f2f2' : '#26262a') + '; border-radius: 8px; background: ' + (s.topic === k ? '#1c1c1f' : 'transparent') + '; color: #f2f2f2; font-size: 15px; opacity: ' + (!s.topic || s.topic === k ? 1 : 0.45) + ';' }));
  // requests with no agent, newest first
  const waiting = vis.filter((r) => r.m >= x0 && !r.agents.some((j) => SS[j].s <= t) && (!s.topic || r.cat === s.topic)).sort((a, b) => b.m - a.m).slice(0, 9).map((r) => ({ label: r.label, age: r.hm, enter: () => this.hover('r:' + r.i), leave: () => this.hover(null), sw: 'display: inline-block; flex: none; width: 10px; height: 10px; border-radius: 50%; border: 2px solid ' + TOPIC[r.cat][1] + ';', st: 'display: flex; align-items: center; gap: 8px; height: 28px; font-size: 14px; font-style: italic; color: #f2f2f2; padding: 0 6px; border-radius: 6px;' + (s.hov === 'r:' + r.i ? ' background: #1c1c1f;' : '') }));
  // popover: beside the hovered map dot, under a hovered list row
  let pop = this.popFor(rows, y + 16, 30, 470);
  if (s.hov && s.hov[0] === 'r') { pop = this.popAt(40, 1200, 20, 470); }
  return Object.assign(c, this.controls(), { rows, dots, blobs, legend, waiting, qHead: 'No agent · ' + waiting.length + (waiting.length === 9 ? '+' : ''), qSt: 'display: flex; flex-direction: column; gap: 2px; margin-top: 4px;',
   axX: '← ' + G.pca.x[0].slice(0, 2).join(', ') + ' · ' + G.pca.x[1].slice(0, 2).join(', ') + ' →', axY: '↑ ' + G.pca.y[1].slice(0, 2).join(', '),
   ticks: this.ticks(LX, LW, 22, 0), nowSt: this.nowLine(LX, LW), listSt: 'position: relative; min-height: 100%; height: ' + (y + 16) + 'px;', pop });
 }
}`;
 return HEAD('Mockup C: topic map and now list') + markup + TAIL(MOCK_BASE + POPFOR + cls, 'C', H);
}

const frameD = require('./frameD.js')({ HEAD, TAIL, MOCK_BASE, POPFOR, POP, BAR });
const EFG = require('./frameEFG.js')({ HEAD, MOCK_BASE, POPFOR, POP, BAR, ROW, TICKS, D, ENGINE });
const files = { 'AppMockE.dc.html': EFG.E, 'AppMockF.dc.html': EFG.F, 'AppMockG.dc.html': EFG.G, 'AppCopy.dc.html': frameCopy(), 'AppMockA.dc.html': frameA(), 'AppMockB.dc.html': frameB(), 'AppMockC.dc.html': frameC(), 'AppMockD.dc.html': frameD };
for (const [f, html] of Object.entries(files)) fs.writeFileSync(path.join(OUT, f), html);
fs.copyFileSync(path.join(__dirname, '..', 'timeline', 'v2', 'out', 'support.js'), path.join(OUT, 'support.js'));
console.log(Object.keys(files).map((f) => f + ' ' + files[f].length).join('\n'));
