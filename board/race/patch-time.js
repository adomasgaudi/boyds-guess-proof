// One-off patch (18:55 Vilnius): race 1 changes from output tokens to working time by activity, at the user's request
// ("i don't care about tokens i want to see what agents spent time one - time not tokens").
const fs = require("fs");
const F = __dirname + "/build-race.js";
let s = fs.readFileSync(F, "utf8");
const rep = (a, b) => { const i = s.indexOf(a); if (i < 0 || s.indexOf(a, i + 1) >= 0) throw new Error("not unique: " + a.slice(0, 80)); s = s.slice(0, i) + b + s.slice(i + a.length); };

rep(`// Bar race: cumulative OUTPUT tokens per agent session (subagents rolled in), per minute.`,
`// Bar race: cumulative WORKING minutes per agent session, split by activity (from the gaps between log events; > 5 min = idle).`);

rep(`const bars = D.sessions.map((s) => {
  const inc = new Array(TN + 1).fill(0);
  for (const [k, v] of Object.entries(s.buckets)) { const m = +k + 120 - T0; inc[Math.max(0, Math.min(TN, m))] += v; }
  const cum = []; let a = 0; for (const v of inc) { a += v; cum.push(Math.round(a / 100) / 10); } // thousands, 1 decimal
  return { n: nice(s.title), m: MOD[s.model] || s.model, c: cum };
}).filter((b) => b.c[TN] > 0).sort((a, b) => b.c[TN] - a.c[TN]);
const totalK = bars.reduce((a, b) => a + b.c[TN], 0);`,
`const CATS = [["writing files", "#1b1c20"], ["running code and commands", "#0072b2"], ["reading and searching", "#56b4e9"], ["browser and board", "#009e73"], ["delegating to agents", "#cc79a7"], ["thinking and replying", "#c4c2bb"]];
const r2 = (x) => Math.round(x * 100) / 100;
const bars = D.sessions.map((s) => {
  const w = {}; // Vilnius minute index -> 6 fractions (sparse)
  for (const [k, v] of Object.entries(s.work)) { const m = +k + 120 - T0; if (m < 0 || m > TN) continue; w[m] = v.map(r2); }
  const acts = s.acts.map(([k, t]) => [+k + 120 - T0, t]).filter(([m]) => m >= 0 && m <= TN);
  const tot = Object.values(w).reduce((a, v) => a + v.reduce((p, q) => p + q, 0), 0);
  return { n: nice(s.title), m: MOD[s.model] || s.model, w, a: acts, tot };
}).filter((b) => b.tot >= 0.5).sort((a, b) => b.tot - a.tot);
const totalMin = bars.reduce((a, b) => a + b.tot, 0);
bars.forEach((b) => delete b.tot);`);

rep(`const DATA = { TN, T0, bars, lines: lines.map((l) => ({ n: l.name, c: l.col, e: l.ev })), totalK };`,
`const DATA = { TN, T0, cats: CATS, bars, lines: lines.map((l) => ({ n: l.name, c: l.col, e: l.ev })) };`);

rep(`replayed from 15:30 to \${NOW}: who wrote the most, and where the findings came from.`,
`replayed from 15:30 to \${NOW}: what each agent spent its time on, and where the findings came from.`);

// bar section markup
const a0 = s.indexOf(`<div style="display: flex; align-items: baseline; gap: 14px; flex-wrap: wrap"><h2 style="margin: 0; font-size: 20px; line-height: 26px; font-weight: 600">1 · Bar race`);
const a1 = s.indexOf(`<div style="font-family: 'IBM Plex Mono', monospace; font-size: 13px; color: #575a63">{{leaderText}}</div>`);
if (a0 < 0 || a1 < 0) throw new Error("bar section not found");
s = s.slice(0, a0) + `<div style="display: flex; align-items: baseline; gap: 14px; flex-wrap: wrap"><h2 style="margin: 0; font-size: 20px; line-height: 26px; font-weight: 600">1 · Bar race: time each agent spent working, and on what</h2><span style="font-size: 14px; color: #3a3c42">{{totalText}}</span></div>
<div style="font-size: 12px; line-height: 17px; color: #575a63">Minutes each agent session was actually working, read from its log: the time between consecutive events, where a gap over 5 minutes counts as idle (waiting for you, for another agent or for an install). Composing a tool call counts as that tool's activity (writing a file's text is "writing files"). Subagents are inside their parent's "delegating" time. Top 12 of \${bars.length} sessions; under each bar, what the agent was doing at the clock time. <span style="background: #e69f00; color: #1b1c20; padding: 0 4px; box-shadow: inset 0 0 0 1px #1b1c20">Fable</span> sessions have an orange outline.</div>
<div style="display: flex; gap: 6px 16px; flex-wrap: wrap; font-size: 12px; line-height: 18px"><sc-for list="{{legend}}" as="g" hint-placeholder-count="6"><span style="display: inline-flex; align-items: center; gap: 5px"><span style="{{g.sw}}"></span><span>{{g.label}}</span><span style="font-family: 'IBM Plex Mono', monospace; color: #575a63">{{g.share}}</span></span></sc-for></div>
<div style="position: relative; height: \${TOP + 12 * ROWH + 6}px; overflow: hidden">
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
` + s.slice(a1);

rep(`const RBW = \${BW}, RNAMEW = \${NAMEW}, RROWH = \${ROWH}, RTOP = \${TOP}, RBARMAX = \${BARMAX};`,
`const RBW = \${BW}, RNAMEW = \${NAMEW}, RROWH = \${ROWH}, RTOP = \${TOP}, RBARMAX = \${BARMAX};
// cumulative minutes per category per clock minute, built once
const RCUM = RD.bars.map((b) => { const out = []; const acc = [0, 0, 0, 0, 0, 0]; for (let m = 0; m <= RD.TN; m++) { const v = b.w[m]; if (v) for (let k = 0; k < 6; k++) acc[k] += v[k]; out.push(acc.slice()); } return out; });`);

// renderVals bar part
const b0 = s.indexOf(` const fmt = (k) =>`);
const b1 = s.indexOf(` // lines\n`);
if (b0 < 0 || b1 < 0) throw new Error("renderVals bar part not found");
s = s.slice(0, b0) + ` const fmtMin = (x) => x >= 60 ? Math.floor(x / 60) + ' h ' + String(Math.round(x % 60)).padStart(2, '0') + ' min' : Math.round(x) + ' min';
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
` + s.slice(b1);

rep(`  speeds, bars,
  totalText: fmt(total) + ' output tokens written by ' + hm(t) + ' · ' + running + ' sessions writing',
  leaderText: lead && lead.v > 0 ? 'Leader at ' + hm(t) + ': ' + lead.b.n + ' (' + lead.b.m + '), ' + fmt(lead.v) : 'Nobody has written yet',`,
`  speeds, bars, legend,
  totalText: fmtMin(total) + ' of agent work by ' + hm(t) + ' · ' + running + ' agents working now',
  leaderText: lead && lead.v > 0 ? 'Most time at ' + hm(t) + ': ' + lead.b.n + ' (' + lead.b.m + '), ' + fmtMin(lead.v) : 'Nobody has started yet',`);

// rows need room for the "doing" line
rep(`const BW = 1120, NAMEW = 250, ROWH = 36, TOP = 12, BARMAX = 700;`, `const BW = 1120, NAMEW = 230, ROWH = 42, TOP = 10, BARMAX = 640;`);
// the "what else" list: tokens become the alternative
rep(`<li>Agent minutes: wall-clock time each agent ran (the Record's time bars), as bars that only grow while running.</li>`,
`<li>Tokens: output tokens each agent wrote (the first version of this mockup raced these; the user preferred time).</li>`);
rep(`console.log("wrote", OUT, "bars", bars.length, "findings", nFind, "left out", left, "TN", TN, "totalK", Math.round(totalK));`,
`console.log("wrote", OUT, "bars", bars.length, "findings", nFind, "left out", left, "TN", TN, "agent minutes", Math.round(totalMin));`);
fs.writeFileSync(F, s);
console.log("patched");
