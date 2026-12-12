// Patch (19:05 Vilnius), user via orchestrator:
// (1) "this is something i should see in the race graph the time from when i said to do it till its done with clearly visible
//     how long was worked on (time) vs blocked or waiting" -> new chart 2, one row per request, from requests.json.
// (2) "i should see agents here not topics, but we can keep that as well as toggle" -> line race by agent, toggle to topics.
const fs = require("fs");
const F = __dirname + "/build-race.js";
let s = fs.readFileSync(F, "utf8");
const rep = (a, b) => { if (s.split(a).length !== 2) throw new Error("not unique: " + a.slice(0, 90)); s = s.replace(a, () => b); };

// ---- data: agent lines and requests ----
rep(`const nFind = lines.reduce((a, l) => a + l.ev.length, 0);`, `const nFind = lines.reduce((a, l) => a + l.ev.length, 0);
// the same findings by agent: the session that first wrote the finding's source file
const byAgent = new Map();
for (const f of D.findings) {
  if (!f.born || !f.who) continue;
  const k = nice(f.who), own = !/external/.test(f.kind || "");
  if (!byAgent.has(k)) byAgent.set(k, { ev: [], fable: (D.sessions.find((x) => x.title === f.who) || {}).model === "claude-fable-5-2" });
  byAgent.get(k).ev.push([Math.max(0, vmin(f.born)), own && f.S + f.I >= 2 ? f.S + f.I : 0, f.n]);
}
const ranked = [...byAgent.entries()].sort((a, b) => b[1].ev.length - a[1].ev.length);
const ACOL = ["#1b1c20", "#0072b2", "#009e73", "#cc79a7", "#56b4e9", "#8a5a00", "#6a3d9a", "#3a7d7d"];
const agentLines = []; let ci = 0;
for (const [n, v] of ranked.slice(0, 8)) agentLines.push({ n: n + (v.fable ? " · Fable" : ""), c: v.fable ? "#e69f00" : ACOL[ci++], e: v.ev.sort((x, y) => x[0] - y[0]) });
const rest = ranked.slice(8);
if (rest.length) agentLines.push({ n: "Other " + rest.length + " agents", c: "#a8a59c", e: rest.flatMap(([, v]) => v.ev).sort((x, y) => x[0] - y[0]) });
// requests (requests.js): minutes relative to 15:30; worked minutes as runs [start, length]
const RQ = require("./requests.json");
const reqs = RQ.requests.filter((r) => r.ask - T0 >= 0 && r.ask - T0 <= TN).map((r) => {
  const w = r.worked.map((m) => m - T0).filter((m) => m >= 0 && m <= TN); const runs = [];
  for (const m of w) { const l = runs[runs.length - 1]; if (l && l[0] + l[1] === m) l[1]++; else runs.push([m, 1]); }
  return [r.ask - T0, Math.min(TN, r.done - T0), r.running ? 1 : 0, runs, r.text === "[screenshot]" ? "[a screenshot, no words]" : r.text, r.agents.join(", ")];
});`);

// ---- generic line paths (up to 9), colours from state ----
rep("const paths = lines.map((l, i) => `<path d=\"{{lp.p${i}}}\" fill=\"none\" stroke=\"${l.col}\" stroke-width=\"${i < 2 ? 3 : 2}\" stroke-linejoin=\"round\"></path><path d=\"{{lp.d${i}}}\" fill=\"${l.col}\" stroke=\"#fbfaf7\" stroke-width=\"1\"></path>`).join(\"\");",
 "const paths = Array.from({ length: 9 }, (_, i) => `<path d=\"{{lp.p${i}}}\" fill=\"none\" stroke=\"{{lp.c${i}}}\" stroke-width=\"{{lp.w${i}}}\" stroke-linejoin=\"round\"></path><path d=\"{{lp.d${i}}}\" fill=\"{{lp.c${i}}}\" stroke=\"#fbfaf7\" stroke-width=\"1\"></path>`).join(\"\");");

rep(`const DATA = { TN, T0, cats: CATS, bars, lines: lines.map((l) => ({ n: l.name, c: l.col, e: l.ev })) };`,
 `const DATA = { TN, T0, cats: CATS, bars, lines: lines.map((l) => ({ n: l.name, c: l.col, e: l.ev })), agentLines, reqs, logEnd: RQ.logEnd - T0 };
// requests chart geometry
const QW = 1120, QLAB = 420, QTRK = 540, QROW = 19; const qx = (m) => QLAB + (m / TN) * QTRK;
let qaxis = ""; for (let m = 30; m <= TN; m += 30) qaxis += \`<div style="position: absolute; left: \${qx(m).toFixed(0)}px; top: 0; bottom: 0; width: 1px; background: #ebe9e3"></div><div style="position: absolute; left: \${(qx(m) - 20).toFixed(0)}px; top: 0; width: 40px; text-align: center; font-size: 11px; line-height: 14px; color: #575a63">\${hm(m)}</div>\`;`);

// ---- requests section, inserted before the line race; line race becomes 3 with a toggle ----
rep(`<section style="display: flex; flex-direction: column; gap: 8px; background: #ffffff; border: 1px solid #d8d6cf; padding: 18px 20px">
<div style="display: flex; align-items: baseline; gap: 14px; flex-wrap: wrap"><h2 style="margin: 0; font-size: 20px; line-height: 26px; font-weight: 600">2 · Line race: findings by where they came from</h2><span style="font-size: 14px; color: #3a3c42">{{findText}}</span></div>
<div style="font-size: 12px; line-height: 17px; color: #575a63">Cumulative findings in FINDINGS.md, grouped by the folder of their source file and dated when that file was first written (a finding cannot be older than its file; the log harvested most rows later). Dots: our own findings with weight S + I ≥ 2, bigger = heavier. Dashed lines: your decisions from the Record. \${left.length ? left.length + " row left out (no source file: " + left.join(", ") + ")." : ""}</div>`,
`<section style="display: flex; flex-direction: column; gap: 8px; background: #ffffff; border: 1px solid #d8d6cf; padding: 18px 20px">
<div style="display: flex; align-items: baseline; gap: 14px; flex-wrap: wrap"><h2 style="margin: 0; font-size: 20px; line-height: 26px; font-weight: 600">2 · Your requests: from asking to done</h2><span style="font-size: 14px; color: #3a3c42">{{reqText}}</span></div>
<div style="font-size: 12px; line-height: 17px; color: #575a63">One row per message you typed to the orchestrator (a screenshot or quick follow-up sent within 3 minutes, with no agent started in between, joins the message before it). The row starts when you asked and ends at the last minute anyone worked on it. Its work = the orchestrator until your next message, plus the agents it started or messaged for it, until they were given a later request. Where nobody was working, the time counts as waiting or blocked: an agent waiting on you, on another session, on an install, or simply idle. The log cannot tell those apart.</div>
<div style="display: flex; gap: 6px 18px; flex-wrap: wrap; font-size: 12px; line-height: 18px"><span style="display: inline-flex; align-items: center; gap: 5px"><span style="display: inline-block; width: 18px; height: 10px; background: #0072b2"></span>worked</span><span style="display: inline-flex; align-items: center; gap: 5px"><span style="display: inline-block; width: 18px; height: 0; border-top: 3px dotted #d55e00"></span>waiting or blocked</span><span style="display: inline-flex; align-items: center; gap: 5px"><span style="display: inline-block; width: 2px; height: 12px; background: #1b1c20"></span>done</span><span style="display: inline-flex; align-items: center; gap: 5px"><span style="display: inline-block; width: 10px; height: 10px; box-sizing: border-box; border: 2px solid #0072b2"></span>still running at \${hm(RQ.logEnd - T0)}</span></div>
<div style="position: relative; width: \${QW}px; height: \${reqs.length * QROW + 18}px">
\${qaxis}
<sc-for list="{{reqRows}}" as="q" hint-placeholder-count="20"><div style="{{q.row}}"><span style="{{q.lab}}" title="{{q.tip}}"><span style="font-family: 'IBM Plex Mono', monospace; color: #575a63">{{q.time}}</span> {{q.text}}</span><span style="{{q.wait}}"></span><sc-for list="{{q.segs}}" as="sg" hint-placeholder-count="2"><span style="{{sg}}"></span></sc-for><span style="{{q.end}}"></span><span style="{{q.statStyle}}">{{q.stat}}</span></div></sc-for>
</div>
</section>

<section style="display: flex; flex-direction: column; gap: 8px; background: #ffffff; border: 1px solid #d8d6cf; padding: 18px 20px">
<div style="display: flex; align-items: baseline; gap: 14px; flex-wrap: wrap"><h2 style="margin: 0; font-size: 20px; line-height: 26px; font-weight: 600">3 · Line race: findings by {{modeName}}</h2><span style="font-size: 14px; color: #3a3c42">{{findText}}</span><span style="display: flex; gap: 6px; margin-left: auto"><sc-for list="{{modes}}" as="md" hint-placeholder-count="2"><button type="button" onClick="{{md.pick}}" style="{{md.style}}">{{md.label}}</button></sc-for></span></div>
<div style="font-size: 12px; line-height: 17px; color: #575a63">Cumulative findings in FINDINGS.md. {{lineNote}} Each finding is dated when its source file was first written (a finding cannot be older than its file; most rows were copied into the log later). Dots: our own findings with weight S + I ≥ 2, bigger = heavier. Dashed lines: your decisions from the Record. \${left.length ? left.length + " rows left out (no source file: " + left.join(", ") + ")." : ""}</div>`);

// ---- logic ----
rep(`constructor(p) { super(p); this.state = { t: RD.TN, playing: false, speed: 1 }; }`, `constructor(p) { super(p); this.state = { t: RD.TN, playing: false, speed: 1, mode: 'agents' }; }`);
rep(` const counts = RD.lines.map((l) => l.e.filter((e) => e[0] <= t).length);`, ` const LN = this.state.mode === 'topics' ? RD.lines : RD.agentLines;
 const counts = LN.map((l) => l.e.filter((e) => e[0] <= t).length);`);
rep(` RD.lines.forEach((l, k) => {`, ` for (let k = 0; k < 9; k++) { lp['p' + k] = 'M0 0'; lp['d' + k] = 'M0 0'; lp['c' + k] = 'none'; lp['w' + k] = 0; }
 LN.forEach((l, k) => {
  lp['c' + k] = l.c; lp['w' + k] = k < 2 ? 3 : 2;`);
rep(` const top = RD.lines[counts.indexOf(Math.max.apply(null, counts))];`, ` const top = LN[counts.indexOf(Math.max.apply(null, counts))];
 const modes = [['agents', 'By agent'], ['topics', 'By topic']].map(([k, label]) => ({ label, pick: () => this.setState({ mode: k }), style: btn + (this.state.mode === k ? ' box-shadow: 0 0 0 2px #1b1c20;' : '') }));
 // requests
 const QL = ${"${QLAB}"}, QT = ${"${QTRK}"}, QR = ${"${QROW}"}; const qx = (m) => QL + (m / TN) * QT;
 let nAsked = 0, nDone = 0, wSum = 0, sSum = 0;
 const reqRows = RD.reqs.map((r, i) => {
  const [a, d, run, runs, text, agents] = r; const asked = a <= t; const e = Math.min(t, d);
  let w = 0; const segs = [];
  if (asked) for (const [m, l] of runs) { if (m > t) break; const len = Math.min(l, t - m); if (len <= 0) continue; w += len; segs.push('position: absolute; top: 4px; height: 11px; left: ' + qx(m).toFixed(1) + 'px; width: ' + Math.max(1.5, (len / TN) * QT).toFixed(1) + 'px; background: #0072b2;'); }
  const span = asked ? Math.max(0, e - a) : 0; const done = asked && t >= d && !run;
  if (asked) { nAsked++; wSum += w; sSum += span; if (done) nDone++; }
  return {
   row: 'position: absolute; left: 0; right: 0; top: ' + (18 + i * QR) + 'px; height: ' + QR + 'px;',
   lab: 'position: absolute; left: 0; width: ' + (QL - 10) + 'px; font-size: 12px; line-height: ' + QR + 'px; white-space: nowrap; overflow: hidden; text-overflow: ellipsis;' + (asked ? '' : ' color: #c4c2bb;'),
   time: hm(a), text, tip: agents ? 'Agents: ' + agents : 'Answered by the orchestrator',
   wait: asked ? 'position: absolute; top: 8px; height: 0; border-top: 3px dotted #d55e00; left: ' + qx(a).toFixed(1) + 'px; width: ' + Math.max(0, qx(e) - qx(a)).toFixed(1) + 'px;' : 'display: none;',
   segs,
   end: !asked ? 'display: none;' : done ? 'position: absolute; top: 3px; width: 2px; height: 13px; background: #1b1c20; left: ' + qx(d).toFixed(1) + 'px;' : (run && t >= d ? 'position: absolute; top: 4px; width: 9px; height: 11px; box-sizing: border-box; border: 2px solid #0072b2; left: ' + (qx(d) + 1).toFixed(1) + 'px;' : 'display: none;'),
   stat: asked ? Math.round(span) + ' min · ' + Math.round(w) + ' worked · ' + Math.round(span - w) + ' waited' : '',
   statStyle: 'position: absolute; left: ' + (QL + QT + 14) + 'px; font-family: IBM Plex Mono, monospace; font-size: 11px; line-height: ' + QR + 'px; white-space: nowrap; color: ' + (span - w > w ? '#a1410d' : '#3a3c42') + ';'
  };
 });`);
rep(`  lp, ends: endsOut, yTicks,`, `  lp, ends: endsOut, yTicks, modes, reqRows,
  modeName: this.state.mode === 'topics' ? 'topic (folder of the source file)' : 'agent',
  lineNote: this.state.mode === 'topics' ? 'Grouped by the folder of the source file of each finding.' : 'Credited to the agent session that first wrote the source file of the finding; the top 8 agents, the rest summed.',
  reqText: nAsked + ' requests by ' + hm(t) + ' · ' + nDone + ' done · ' + Math.round(wSum) + ' min worked, ' + Math.round(sSum - wSum) + ' min waiting or blocked',`);
fs.writeFileSync(F, s);
console.log("patched");
