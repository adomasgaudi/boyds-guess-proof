// Plays AgentTimelineV2.dc.html from start to end in Node (its own Component code, steps of 0.3 min as 1× Play does)
// and checks: rows never jump (a row's place changes only by the number of rows that newly appeared above it),
// every agent row names the request it was born from, given-time marks appear, request rows without an agent appear.
// Usage: node check2.js out/AgentTimelineV2.dc.html
const fs = require("fs");
const html = fs.readFileSync(process.argv[2], "utf8");
const code = html.match(/<script type="text\/x-dc" data-dc-script[^>]*>([\s\S]*?)<\/script>/)[1];
global.DCLogic = class { constructor(p) { this.props = p; this.state = {}; } setState(s) { Object.assign(this.state, s); } };
const Comp = new Function(code + "\n;return {Component, G};")();
const c = new Comp.Component({}); const G = Comp.G;
const id = (o) => (o.pin ? "pin:" + o.pin.n : "row:" + G.rows.indexOf(o));
let prev = null, jumps = [], noParent = new Set(), marksSeen = new Set(), reqOnlyMax = 0, reqOnlyEnd = 0, steps = 0, maxRows = 0;
const fails = [];
const TS = []; for (let t = 0; t < G.TN; t = +(t + 0.3).toFixed(2)) TS.push(t); TS.push(G.TN);
for (const t of TS) {
  c.state.t = Math.min(t, G.TN); steps++;
  const ord = c.order(c.state.t), v = c.renderVals();
  maxRows = Math.max(maxRows, ord.length);
  const pos = new Map(ord.map((o, i) => [id(o), i]));
  if (prev) {
    for (const [k, i0] of prev) {
      const i1 = pos.get(k);
      if (i1 === undefined) { jumps.push(t + " " + k + " vanished"); continue; }
      const newAbove = ord.slice(0, i1).filter((o) => !prev.has(id(o))).length;
      if (i1 - i0 !== newAbove) jumps.push(t + " " + k + " moved " + i0 + "→" + i1 + " with " + newAbove + " new above");
    }
  }
  prev = pos;
  // parent labels and marks
  ord.forEach((o, i) => {
    const r = v.rows[i];
    const a = o.pin || (o.a >= 0 && G.agents[o.a].s <= c.state.t ? G.agents[o.a] : null);
    if (a && a.pin !== 0 && !/^↳ \S+ - /.test(r.from)) noParent.add(a.n);
    if (!a && !/^given \d\d:\d\d$/.test(r.from)) fails.push(t + " request row without given time: " + r.name);
    if (r.marks.length) marksSeen.add(id(o));
    if (!r.name) fails.push(t + " empty name at row " + i);
  });
  const reqOnly = ord.filter((o) => !o.pin && !(o.a >= 0 && G.agents[o.a].s <= c.state.t)).length;
  reqOnlyMax = Math.max(reqOnlyMax, reqOnly); if (c.state.t === G.TN) reqOnlyEnd = reqOnly;
  // order rule: pins first, then non-increasing appearance time
  const ks = ord.filter((o) => !o.pin).map((o) => o.k);
  for (let i = 1; i < ks.length; i++) if (ks[i] > ks[i - 1]) fails.push(t + " order broken at " + i);
}
// each given request: was its mark ever shown on some row?
const givenReqs = G.reqs.map((q, i) => [q, i]).filter(([q]) => q.given && q.m != null);
const reqMarked = givenReqs.filter(([q, qi]) => G.rows.some((r) => r.q === qi && marksSeen.has("row:" + G.rows.indexOf(r))) || G.agents.some((a) => a.p === qi && a.pin > 0));
const out = { steps, maxRows, jumps: jumps.length, jumpSamples: jumps.slice(0, 5), agentsWithoutParent: [...noParent], givenRequests: givenReqs.length, requestsWithMarkShown: reqMarked.length, requestOnlyRowsMax: reqOnlyMax, requestOnlyRowsAtEnd: reqOnlyEnd, otherFails: fails.slice(0, 5), otherFailCount: fails.length };
console.log(JSON.stringify(out, null, 1));
process.exit(jumps.length || noParent.size || fails.length || reqMarked.length < givenReqs.length ? 1 : 0);
