// Turns tl-data.json (extract-tl.js) into a compact per-minute grid for the mockup frames.
// Each agent minute gets the state that took most of that minute (w worked, q waiting for you, a waiting for another agent, b blocked)
// and, for worked minutes, the task label that took most of it. Runs of equal (state, label) are merged.
// Usage: node prep.js > grid.json
const D = require("./tl-data.json");
const T0 = 930; // 15:30 Vilnius
const TN = Math.ceil(D.logEnd) - T0;
const labels = [], li = new Map();
const L = (s) => { if (!li.has(s)) { li.set(s, labels.length); labels.push(s); } return li.get(s); };
const name = (t) => t.replace(/^(Godel|Gödel) - /, "").replace(/^Orchestrator - Godel$/, "Orchestrator").replace(/^Gödel incompleteness and imaginary number loops$/, "First chat: the idea").replace(/^Gödelian incompleteness and complex-valued semantics$/, "First chat: proposal");
const agents = [];
for (const a of D.agents) {
  const m0 = Math.floor(a.start) - T0, m1 = Math.ceil(a.end) - T0;
  const runs = [];
  for (let m = m0; m < m1; m++) {
    const acc = { w: 0, q: 0, a: 0, b: 0 }, lab = new Map();
    for (const [k, x, y, d] of a.spans) {
      const o = Math.min(y - T0, m + 1) - Math.max(x - T0, m); if (o <= 0) continue;
      acc[k] += o; if (k === "w") lab.set(d, (lab.get(d) || 0) + o);
    }
    const tot = acc.w + acc.q + acc.a + acc.b; if (tot < 0.05) { if (runs.length) runs[runs.length - 1][1] = m + 1; continue; }
    const st = Object.entries(acc).sort((p, q) => q[1] - p[1])[0][0];
    const lb = st === "w" ? L([...lab.entries()].sort((p, q) => q[1] - p[1])[0][0] || "thinks and writes") : -1;
    const R = runs[runs.length - 1];
    if (R && R[2] === st && R[3] === lb && R[1] === m) R[1] = m + 1; else runs.push([m, m + 1, st, lb]);
  }
  if (!runs.length) continue;
  if (a.live) runs[runs.length - 1][1] = TN + 1; // still running when the log was read
  agents.push({ n: name(a.title), m: a.model === "opus" ? "" : a.model[0].toUpperCase() + a.model.slice(1), s: runs[0][0], e: runs[runs.length - 1][1], live: a.live, r: runs });
}
// the user request each agent served: the latest request (board/REQUEST-LABELS.json) that started or messaged it; the orchestrator serves every request
const RQ = require("../REQUEST-LABELS.json").requests;
const reqLabels = RQ.map((q) => q.label);
for (const a of agents) a.q = RQ.map((q, i) => [q.askMin - T0, i, q]).filter(([, , q]) => a.n === "Orchestrator" || q.agents.includes(a.n)).map(([m, i]) => [m, i]);
console.error("agents without a request:", agents.filter((a) => !a.q.length).map((a) => a.n).join(", "));
// peak concurrency
let peak = 0, pk = 0; for (let m = 0; m <= TN; m++) { const c = agents.filter((a) => a.s <= m && m < a.e).length; if (c > peak) { peak = c; pk = m; } }
console.error("agents", agents.length, "TN", TN, "peak", peak, "at", T0 + pk, "labels", labels.length, "runs", agents.reduce((p, a) => p + a.r.length, 0));
console.log(JSON.stringify({ generated: D.generated, T0, TN, labels, reqLabels, agents }));
