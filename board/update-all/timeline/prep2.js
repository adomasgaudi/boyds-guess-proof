// V2 data: per-agent minute grid (as ../prep.js), plus for every agent the user request it was born from, and the
// requests that have no agent (yet). Inputs: tl-data.json (../extract-tl.js), req2.json (requests2.js), labels2.json (labels2.js).
// Usage: node prep2.js > grid2.json
const D = require("./tl-data.json"), RQ = require("./req2.json"), LB = require("./labels2.json");
const T0 = 930, TN = Math.ceil(D.logEnd) - T0;
const SKIPID = ["4c57d249", "891b7686", "5a23a174", "89c5a5de"]; // copies (forks) of the top orchestrator log file // a duplicate copy of the orchestrator's own log file
const labels = [], li = new Map();
const L = (s) => { if (!li.has(s)) { li.set(s, labels.length); labels.push(s); } return li.get(s); };
const norm = (t) => t.replace(/^(Godel|Gödel) - /, "");
const name = (t) => norm(t).replace(/^Orchestrator - Godel$/, "Orchestrator").replace(/^Gödel incompleteness and imaginary number loops$/, "First chat: the idea").replace(/^Gödelian incompleteness and complex-valued semantics$/, "First chat: proposal");
// ---- requests (drop the compaction notice the old table counted as a request)
const reqs = [];
for (const l of LB) { if (/^Session - /.test(l.label) || reqs.some((x) => x.label === l.label)) continue; // same label = one request (the old table merged them)
  reqs.push({ i: l.i, m: +(l.ask - T0).toFixed(2), label: l.label, given: true }); }
reqs.push({ i: "goal", m: 16 * 60 + 38 - T0, label: "Goal - Worthy math find", given: true }); // /goal set 16:38 (refined to 16:41)
reqs.push({ i: "own", m: null, label: "Plan - Orchestrator's own", given: false });
reqs.push({ i: "chat", m: 15 * 60 + 33 - T0, label: "Idea - Your first chat", given: true });
reqs.sort((a, b) => (a.m ?? 1e9) - (b.m ?? 1e9));
const byLabel = (l) => { const r = reqs.find((q) => q.label === l); if (!r) throw new Error("no request " + l); return r; };
// ---- parents by hand where the "request current at dispatch" rule is wrong (several requests queued, or the orchestrator's own follow-up)
const OVR = {
  "Video Insights": "Plan - Orchestrator's own", "Handoff": "Plan - Orchestrator's own",
  "Core Final": "Agents - Run more parallel", "Lawvere Paper": "Agents - Run more parallel", "Review One": "Agents - Run more parallel", "Citation Check": "Agents - Run more parallel", "Rethink One": "Agents - Run more parallel",
  "Cover Geometry": "Plan - Orchestrator's own", "O-4 Attempt": "Agents - Run more parallel", "Write-up Draft": "Plan - Orchestrator's own",
  "Review Fixes": "Plan - Orchestrator's own", "Ledger Update": "Plan - Orchestrator's own", "Idea Explorer": "Stance - Goals keep moving",
  "Prior Art Check": "Stance - Goals keep moving", "Mandelbrot Liar": "Stance - Goals keep moving", "Lehmer Paradox": "Stance - Goals keep moving",
  "Target Scout": "Goal - Worthy math find", "Docs Refresh": "Plan - Orchestrator's own",
  "Decks - Kokoro Voice": "Voice - Use Kokoro", "Dimitrov - Circle Inequality": "Goal - Worthy math find",
  "Board - Lean and Plan Frames": "Board - Update all frames", "Board - Findings Frame": "Board - Update all frames", "Board - Research Page Frames": "Board - Update all frames",
  "Paper - Add Dimitrov Lead": "Goal - Worthy math find", "Dubinin - Find the Sources": "Goal - Worthy math find", "Dimitrov - Any Provable Gain": "Goal - Worthy math find",
  "Board - Layout Keeper@18": "Board - Height rule refined", "Board - Layout Keeper@20": "Plan - Orchestrator's own", "Board - Record Topics PCA": "Board - Record as race",
  "Dimitrov - Referee the Proof": "Goal - Worthy math find", "Dimitrov - Break It Numerically": "Goal - Worthy math find",
  "Docs - Refresh HANDOFF and STRATEGY": "Handoff - New orchestrator", "Rethink 2 - Plan and Workflow": "Plan - Orchestrator's own",
  "Board - Declutter Check Loop": "Board - Explanations aside", "Dimitrov - Citing Papers Search": "Goal - Worthy math find", "Board - Layout Requests": "Plan - Orchestrator's own",
  "Dimitrov - Check the Two Preprints": "Goal - Worthy math find", "Board - Restyle Notes Frames": "Notes - Restyle, no subagents",
  "Strategy - Next Target": "Goal - Worthy math find", "Lean - He Inequality Leg": "Goal - Worthy math find", "Dimitrov - Salem-like Bound Proof": "Goal - Worthy math find",
  "Lean - Freeze Doubled Statements": "Goal - Worthy math find", "Post - Draft 4 Rewrite": "Goal - Worthy math find", "Paper - Preprints Update": "Goal - Worthy math find", "Prior - He Inequality Novelty": "Goal - Worthy math find",
  "First chat: the idea": "Idea - Your first chat",
  // after 20:13 (set by hand from titles and briefs, 23:4x)
  "Scout - Theorem J Uses": "Goal - Worthy math find", "Lean - Theorem J Leg": "Goal - Worthy math find", "Prior - Dubinin Sources": "Goal - Worthy math find",
  "Lean - Assemble Doubled Constant": "Goal - Worthy math find", "Two-length hedgehog inequality": "Findings - Any novelty?",
  "Board - Sticky Play Controls": "Board - Sticky controls, LiMA", "Board - Map Refresh": "Board - Apply design systems", "Board - Goal Refresh": "Board - Apply design systems",
  "Board - Orchestration Rules@23": "Rule - Only delegate", "Board - Update All": "Board - Update all boards", "Board - Research Frames A": "Board - Update all boards",
  "Board - Research Frames B": "Board - Update all boards", "Board - Agent Timeline Refresh": "Board - Update all boards", "First chat: proposal": "Idea - Your first chat",
};
const PIN = ["Orchestrator", "Orchestrator - One", "Orchestrator - Two", "Orchestrator - One (first)", "Orchestrator - Two (first)", "Orchestrator - Math", "Orchestrator - Presentation"];
const FIRST = { c815bea3: "Orchestrator - One (first)", c75daffa: "Orchestrator - Two (first)" }; // 19:43-21:17, replaced at 21:17 by new sessions with the same titles
const starts = RQ.dispatches.filter((d) => d.kind === "start");
const agents = [];
for (const a of D.agents) {
  if (SKIPID.some((s) => a.id.startsWith(s))) continue;
  const m0 = Math.floor(a.start) - T0, m1 = Math.ceil(a.end) - T0, runs = [];
  for (let m = m0; m < m1; m++) {
    const acc = { w: 0, q: 0, a: 0, b: 0 }, lab = new Map();
    for (const [k, x, y, d] of a.spans) { const o = Math.min(y - T0, m + 1) - Math.max(x - T0, m); if (o <= 0) continue; acc[k] += o; if (k === "w") lab.set(d, (lab.get(d) || 0) + o); }
    const tot = acc.w + acc.q + acc.a + acc.b; if (tot < 0.05) { if (runs.length) runs[runs.length - 1][1] = m + 1; continue; }
    const st = Object.entries(acc).sort((p, q) => q[1] - p[1])[0][0];
    const lb = st === "w" ? L([...lab.entries()].sort((p, q) => q[1] - p[1])[0][0] || "thinks and writes") : -1;
    const R = runs[runs.length - 1];
    if (R && R[2] === st && R[3] === lb && R[1] === m) R[1] = m + 1; else runs.push([m, m + 1, st, lb]);
  }
  if (!runs.length) continue;
  if (a.live) runs[runs.length - 1][1] = TN + 1;
  const n = FIRST[a.id.slice(0, 8)] || name(a.title), pin = PIN.indexOf(n);
  // parent: the start_session of this title closest before the agent's first log event
  const ds = starts.filter((d) => d.target === norm(a.title) && d.t <= a.start + 1).sort((p, q) => q.t - p.t)[0];
  const key = OVR[n + "@" + String(Math.floor((a.start) / 60))] ? n + "@" + Math.floor(a.start / 60) : n;
  let lab = OVR[key];
  if (!lab && ds && ds.req >= 0) lab = LB[ds.req].label;
  if (!lab && pin === 0) lab = null;
  if (!lab && pin < 0) { const v = starts.filter((d) => d.via && d.target === norm(a.title) && d.t <= a.start + 1).sort((p, q) => q.t - p.t)[0]; if (v) lab = "@via:" + v.byId; }
  if (!lab && pin < 0) { console.error("no parent for " + n + " " + a.id.slice(0, 8)); lab = "Plan - Orchestrator's own"; }
  agents.push({ n, id: a.id.slice(0, 8), m: a.model === "opus" ? "" : a.model[0].toUpperCase() + a.model.slice(1), s: runs[0][0], e: runs[runs.length - 1][1], live: a.live, pin, r: runs, p: lab, full: a.id });
}
// agents started by a senior (not by an orchestrator): the request of the agent that started them
for (let k = 0; k < 5; k++) for (const a of agents) if (typeof a.p === "string" && a.p.startsWith("@via:")) { const b = agents.find((x) => x.full.startsWith(a.p.slice(5))); a.p = b ? (typeof b.p === "string" && b.p.startsWith("@via:") ? a.p : b.p) : "Plan - Orchestrator's own"; }
for (const a of agents) { if (typeof a.p === "string" && a.p.startsWith("@via:")) a.p = "Plan - Orchestrator's own"; a.p = a.p ? reqs.indexOf(byLabel(a.p)) : -1; delete a.full;
}
// ---- rows: each request with a given time owns one row from that time on; its first-born agent takes that row over.
// Other agents get their own row at their start. Row order key = when the row appeared (newest first); orchestrators pinned.
for (const q of reqs) q.kids = agents.filter((a) => a.p === reqs.indexOf(q) && a.pin < 0).sort((x, y) => x.s - y.s);
const rows = [];
for (const [qi, q] of reqs.entries()) if (q.m != null && q.given) rows.push({ k: q.kids.length ? Math.min(q.m, q.kids[0].s) : q.m, q: qi, a: q.kids.length ? agents.indexOf(q.kids[0]) : -1 });
for (const a of agents) if (a.pin < 0 && !rows.some((r) => r.a === agents.indexOf(a))) rows.push({ k: a.s, q: a.p, a: agents.indexOf(a) });
// messages the top orchestrator (or a sub-orchestrator) sent to existing agents for a request: shown on request rows with no agent
for (const q of reqs) q.sent = [];
for (const d of RQ.dispatches) if (d.kind === "msg" && d.req >= 0 && d.target) { const lab = LB[d.req].label; const qi = reqs.findIndex((x) => x.label === lab); if (qi >= 0 && !reqs[qi].sent.some((s) => s[1] === d.target)) reqs[qi].sent.push([+(d.t - T0).toFixed(2), name(d.target)]); }
rows.sort((x, y) => x.k - y.k);
console.error("agents", agents.length, "rows", rows.length, "request-only rows", rows.filter((r) => r.a < 0).length, "TN", TN);
console.error("rows whose request appears after the agent:", rows.filter((r) => r.a >= 0 && r.k > agents[r.a].s + 0.01).length);
console.log(JSON.stringify({ generated: D.generated, T0, TN, ovr: Object.keys(OVR).length, labels, reqs: reqs.map((q) => ({ m: q.m, label: q.label, given: q.given, sent: q.sent })), agents, rows }));
