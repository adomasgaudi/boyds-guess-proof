// ---------- mockup D: every agent at its desk, laid out as the tree ----------
module.exports = (ctx) => {
 const { HEAD, TAIL, MOCK_BASE, POPFOR, POP, BAR } = ctx;
 const H = 1500;
 const markup = `<div class="lx" style="width: 100%; height: ${H}px; box-sizing: border-box; background: #0f0f10; color: #f2f2f2; font-family: Geist, 'Helvetica Neue', system-ui, sans-serif; display: flex; flex-direction: column; overflow: hidden">
<div class="lx" style="position: relative; flex: 1 1 auto; min-height: 0; overflow-y: auto; overflow-x: hidden">
<div style="{{listSt}}">
<sc-for list="{{wires}}" as="w"><div style="{{w.st}}"></div></sc-for>
<sc-for list="{{lanes}}" as="l"><div style="{{l.st}}" onMouseEnter="{{l.enter}}" onMouseLeave="{{l.leave}}"><svg viewBox="0 0 20 20" aria-hidden="true" style="{{l.iconSt}}"><path style="d: path('{{l.icon}}')" fill="{{l.iconFill}}" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round"></path></svg><a class="nm" href="{{l.href}}" target="_blank" rel="noopener" style="{{l.linkSt}}">{{l.name}}</a><span style="{{l.plainSt}}">{{l.name}}</span><span style="{{l.stateSt}}">{{l.state}}</span><span style="{{l.countSt}}">{{l.count}}</span></div></sc-for>
<sc-for list="{{cards}}" as="c"><div class="rw" style="{{c.st}}" onMouseEnter="{{c.enter}}" onMouseLeave="{{c.leave}}">
<div style="{{c.band}}"><span>{{c.state}}</span><span style="font-family: 'Geist Mono', ui-monospace, monospace">{{c.since}}</span></div>
<div style="display: flex; align-items: flex-start; gap: 8px; padding: 8px 12px 0">
<svg viewBox="0 0 20 20" aria-hidden="true" style="{{c.iconSt}}"><path style="d: path('{{c.icon}}')" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round"></path></svg>
<a class="nm" href="{{c.href}}" target="_blank" rel="noopener" style="{{c.linkSt}}">{{c.name}}</a><span style="{{c.plainSt}}">{{c.name}}</span>
</div>
<div style="{{c.reqSt}}">{{c.req}}</div>
<div style="{{c.subSt}}">{{c.sub}}</div>
<div style="{{c.barBox}}"><sc-for list="{{c.bar}}" as="b"><span style="{{b.st}}"></span></sc-for></div>
<div style="{{c.numSt}}">{{c.nums}}</div>
</div></sc-for>
${POP}
</div>
</div>
${BAR('')}
</div>
`;
 const cls = String.raw`
const SNAME = { w: 'working', a: 'asking you', q: 'quiet 10+ min', i: 'idle' };
const BAND = { w: 'background: #2563eb; color: #ffffff;', a: 'background: #b91c1c; color: #ffffff;', q: 'background: repeating-linear-gradient(135deg, #2563eb 0 4px, #1e3a8a 4px 9px); color: #ffffff;', i: 'background: #26262a; color: #b5b5ba;', e: 'background: transparent; color: #f87171; border-bottom: 1px dashed #3a3a40;' };
function workedBy(s, t) { let w = 0; for (const [p, e, v] of runs(s, s.s, t)) w += e - p; return w; }
function lastChange(s, t) { let m = s.s; for (const h of s.h) { if (h[0] > t) break; m = h[0]; } return m; }
class D extends Mock {
 renderVals() {
  const s = this.state, t = s.t, x0 = t - s.win, c = this.common();
  const CW = 272, CH = 168, GX = 14, GY = 14, L0 = 24, PER = 4;
  const cards = [], lanes = [], wires = []; let y = 16;
  const ag = this.inWindow(t, x0);
  const card = (i, x, yy, junior) => {
   const a = SS[i], st = stAt(a, t) || 'i', r = a.root != null ? RQ[a.root] : null, link = href(a);
   const w = workedBy(a, t), wait = r ? Math.max(0, a.s - r.m) : 0, tot = Math.max(1, w + wait);
   const nameSt = 'flex: 1 1 auto; min-width: 0; height: 40px; display: -webkit-box; -webkit-box-orient: vertical; -webkit-line-clamp: 2; font-size: 16px; line-height: 20px; font-weight: 600; overflow: hidden; color: #f2f2f2; text-underline-offset: 3px; text-decoration-color: #3a3a40;';
   const key = 'a:' + i, hov = s.hov === key;
   return { key, y: yy, h: CH, x, enter: () => this.hover(key), leave: () => this.hover(null),
    st: 'position: absolute; left: ' + x + 'px; top: ' + yy + 'px; width: ' + (CW - (junior ? 16 : 0)) + 'px; height: ' + CH + 'px; box-sizing: border-box; border-radius: 10px; overflow: hidden; background: ' + (hov ? '#1c1c1f' : '#131315') + '; border: 1px solid ' + (st === 'i' ? '#26262a' : '#3a3a40') + ';' + (junior ? ' margin-left: 16px;' : '') + (st === 'i' ? ' opacity: 0.72;' : ''),
    band: 'display: flex; justify-content: space-between; align-items: center; height: 24px; padding: 0 12px; font-size: 13px; font-weight: 600; text-transform: uppercase; letter-spacing: 0.04em; ' + BAND[st],
    state: (junior ? '↳ junior · ' : '') + SNAME[st], since: 'since ' + hm(lastChange(a, t)),
    icon: ICON[a.kind], iconSt: 'flex: none; width: 20px; height: 20px; color: ' + (r ? TOPIC[r.cat][1] : '#b5b5ba') + ';',
    name: a.n, href: link || 'about:blank', linkSt: link ? nameSt + ' text-decoration-line: underline;' : 'display: none;', plainSt: link ? 'display: none;' : nameSt,
    req: r ? r.label : '', reqSt: 'margin: 4px 12px 0; padding-left: 8px; border-left: 3px solid ' + (r ? TOPIC[r.cat][1] : 'transparent') + '; font-size: 14px; line-height: 18px; color: #b5b5ba; white-space: nowrap; overflow: hidden; text-overflow: ellipsis;',
    sub: r ? 'given ' + r.hm + ' · started ' + hm(a.s) : 'started ' + hm(a.s), subSt: 'margin: 2px 12px 0; font-size: 13px; line-height: 17px; color: #8a8a92; ' + MONO,
    barBox: 'display: flex; margin: 8px 12px 0; height: 10px; border-radius: 3px; overflow: hidden; background: #26262a;',
    bar: [{ st: 'display: block; height: 10px; width: ' + (100 * w / tot).toFixed(1) + '%; background: ' + WORK + ';' }, { st: 'display: block; height: 10px; width: ' + (100 * wait / tot).toFixed(1) + '%; background: #8a8a92;' }],
    nums: Math.round(w) + ' min worked · ' + Math.round(wait) + ' min waited', numSt: 'margin: 4px 12px 0; font-size: 13px; line-height: 17px; color: #b5b5ba; ' + MONO };
  };
  const emptyDesk = (r, x, yy) => {
   const key = 'r:' + r.i, hov = s.hov === key, later = r.agents.some((j) => SS[j].s > t);
   return { key, y: yy, h: CH, x, enter: () => this.hover(key), leave: () => this.hover(null),
    st: 'position: absolute; left: ' + x + 'px; top: ' + yy + 'px; width: ' + CW + 'px; height: ' + CH + 'px; box-sizing: border-box; border-radius: 10px; overflow: hidden; border: 2px dashed ' + TOPIC[r.cat][1] + '; background: ' + (hov ? '#1c1c1f' : 'transparent') + ';',
    band: 'display: flex; justify-content: space-between; align-items: center; height: 24px; padding: 0 12px; font-size: 13px; font-weight: 600; text-transform: uppercase; letter-spacing: 0.04em; ' + BAND.e,
    state: later ? 'waiting for an agent' : 'no agent', since: 'given ' + r.hm,
    icon: 'M4 4h12v9H8l-4 3z', iconSt: 'flex: none; width: 20px; height: 20px; color: ' + TOPIC[r.cat][1] + ';',
    name: r.label, href: 'about:blank', linkSt: 'display: none;', plainSt: 'flex: 1 1 auto; min-width: 0; height: 40px; display: -webkit-box; -webkit-box-orient: vertical; -webkit-line-clamp: 2; font-size: 16px; line-height: 20px; font-weight: 600; font-style: italic; color: #f2f2f2; overflow: hidden;',
    req: TOPIC[r.cat][0], reqSt: 'margin: 4px 12px 0; padding-left: 8px; border-left: 3px solid ' + TOPIC[r.cat][1] + '; font-size: 14px; line-height: 18px; color: #b5b5ba;',
    sub: Math.round(t - r.m) + ' min since you gave it', subSt: 'margin: 2px 12px 0; font-size: 13px; line-height: 17px; color: #f87171; ' + MONO,
    barBox: 'display: none;', bar: [], nums: '', numSt: 'display: none;' };
  };
  const laneHead = (i, yy, x, wdt, n, label) => {
   const a = SS[i], st = stAt(a, t) || 'i', link = href(a), key = 'a:' + i;
   const nameSt = 'font-size: 17px; line-height: 22px; font-weight: 600; color: #f2f2f2; white-space: nowrap; text-underline-offset: 3px; text-decoration-color: #3a3a40;';
   return { key, y: yy, h: 40, enter: () => this.hover(key), leave: () => this.hover(null),
    st: 'position: absolute; left: ' + x + 'px; top: ' + yy + 'px; width: ' + wdt + 'px; height: 40px; box-sizing: border-box; display: flex; align-items: center; gap: 10px; padding: 0 14px; border-radius: 10px; background: ' + (s.hov === key ? '#1c1c1f' : '#131315') + '; border: 1px solid #3a3a40;',
    icon: a.role === 'exec' ? ICON.exec : ICON.orch, iconFill: st !== 'i' ? 'rgba(242,242,242,0.25)' : 'none', iconSt: 'flex: none; width: 22px; height: 22px; color: #f2f2f2;',
    name: label || a.n, href: link || 'about:blank', linkSt: link ? nameSt + ' text-decoration-line: underline;' : 'display: none;', plainSt: link ? 'display: none;' : nameSt,
    state: SNAME[st], stateSt: 'font-size: 13px; font-weight: 600; padding: 2px 8px; border-radius: 10px; ' + BAND[st],
    count: n, countSt: 'margin-left: auto; font-size: 14px; color: #b5b5ba;' };
  };
  // lanes: the executive's own agents, then each visible sub-orchestrator; seniors in a grid, juniors right after their senior
  const lowest = (j) => { let k = j, n = 0; while (SS[k].p >= 0 && !isOrch(SS[SS[k].p]) && n++ < 9) k = SS[k].p; return SS[k].p; };
  const orchs = s.orch ? this.visibleOrchs(t) : [];
  const groups = new Map(); for (const j of ag) { const o = lowest(j); const g = s.orch ? (o >= 0 && isOrch(SS[o]) ? o : EXEC) : -1; if (!groups.has(g)) groups.set(g, []); groups.get(g).push(j); }
  const order = s.orch ? [EXEC].concat(orchs.filter((i) => i !== EXEC)).concat([...groups.keys()].filter((g) => g !== EXEC && !orchs.includes(g))) : [-1];
  // waiting requests: given in the window, no agent started yet
  const waiting = RQ.filter((r) => r.m <= t && r.m >= x0 && !r.agents.some((j) => SS[j].s <= t)).sort((a, b) => b.m - a.m).slice(0, 8);
  const execY = y;
  const place = (items, left) => { const cw = (1176 - left) / 4; items.forEach((it, k) => { const x = left + (k % 4) * cw, yy = y + Math.floor(k / 4) * (CH + GY); cards.push(it.r ? emptyDesk(it.r, x, yy) : card(it.j, x, yy, it.jr)); }); y += Math.ceil(items.length / 4) * (CH + GY) + (items.length ? 10 : 0); };
  const seqOf = (list) => { const sen = list.filter((j) => SS[j].role !== 'junior').sort((a, b) => SS[b].s - SS[a].s); const seq = []; for (const j of sen) { seq.push({ j, jr: false }); for (const k of list) if (SS[k].role === 'junior' && SS[k].p === j) seq.push({ j: k, jr: true }); } for (const k of list) if (SS[k].role === 'junior' && !seq.some((q) => q.j === k)) seq.push({ j: k, jr: true }); return seq; };
  const wire = (yy) => wires.push({ st: 'position: absolute; left: ' + (L0 + 10) + 'px; top: ' + (execY + 40) + 'px; height: ' + (yy + 20 - execY - 40) + 'px; width: 14px; border-left: 2px solid #3a3a40; border-bottom: 2px solid #3a3a40; border-bottom-left-radius: 8px;' });
  if (s.orch) {
   lanes.push(laneHead(EXEC, y, L0, 1152, waiting.length ? waiting.length + ' waiting for an agent' : 'nothing waiting')); y += 52;
   place(waiting.map((r) => ({ r })), L0 + 24);
   for (const g of order.filter((g) => g !== EXEC)) { const seq = seqOf(groups.get(g) || []); wire(y); lanes.push(laneHead(g, y, L0 + 24, 1128, seq.length ? seq.length + (seq.length > 1 ? ' desks' : ' desk') : 'no agents in the window')); y += 52; place(seq, L0 + 48); }
   const own = seqOf(groups.get(EXEC) || []);
   if (own.length) { wire(y); lanes.push(laneHead(EXEC, y, L0 + 24, 1128, own.length + ' desks', 'Started by the executive itself')); y += 52; place(own, L0 + 48); }
  } else {
   place(waiting.map((r) => ({ r })).concat(seqOf(groups.get(-1) || [])), L0);
  }
  const all = cards.concat(lanes);
  let pop = { st: 'display: none;' };
  if (s.hov) { const h = all.find((q) => q.key === s.hov); if (h) pop = this.popAt(h.y + h.h + 4, y + 16, Math.min(h.x != null ? h.x : 40, 1200 - 520 - 20), 500); }
  return Object.assign(c, this.controls(), { cards, lanes, wires, pop, listSt: 'position: relative; min-height: 100%; height: ' + (y + 30) + 'px;' });
 }
}`;
 return HEAD('Mockup D: desks as a tree') + markup + TAIL(MOCK_BASE + POPFOR + cls, 'D', H);
};
