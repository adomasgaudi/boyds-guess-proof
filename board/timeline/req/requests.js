// Per user request: from the moment you asked until the work it started was done, split into worked and waiting minutes.
// Usage: node board/race/requests.js <orchestrator.jsonl> > board/race/requests.json   (needs race-data.json from extract.js)
// A request = a message you typed to the orchestrator (system notes, hook feedback and other sessions' messages are skipped).
// Its agents = sessions the orchestrator started (start_session) or messaged (SendMessage) after it and before your next request.
// A session's work belongs to the request of its latest dispatch. Worked = minutes in which the orchestrator (between this
// request and your next one) or one of its agents was working (extract.js working time). Waiting = the rest of the span.
// Done = the last worked minute; "running" if that is within 5 minutes of the log's end.
const fs = require("fs");
const D = require("./race-data.json");
const L = fs.readFileSync(process.argv[2], "utf8").split("\n");
const byTitle = new Map(D.sessions.map((s) => [s.title, s]));
const orch = D.sessions.find((s) => s.title === "Orchestrator - Godel");
const SKIP = /^\s*(<system-reminder>|Stop hook feedback|Another Claude session|A session-scoped|<side-sessions-event>|<task-notification>|<command-|Caveat:|<local-command|\[Request interrupted|The summarized conversation|Base directory for this skill|This session is being continued)/;
const disp = [], reqs = [], idTitle = new Map(), pend = new Map();
let cur = null, lastT = 0;
for (const r of L) {
  if (!r) continue; let e; try { e = JSON.parse(r); } catch { continue; }
  const t = Date.parse(e.timestamp || ""); if (t) lastT = Math.max(lastT, t);
  const m = e.message;
  if (e.type === "user" && m) {
    const c = m.content;
    if (Array.isArray(c) && c.some((x) => x.type === "tool_result")) {
      for (const x of c) if (x.type === "tool_result" && pend.has(x.tool_use_id)) {
        const s = JSON.stringify(x.content); const mm = s.match(/session_id: (local_[0-9a-f-]+)/);
        if (mm) idTitle.set(mm[1], pend.get(x.tool_use_id));
      }
      continue;
    }
    let text = typeof c === "string" ? c : (c || []).filter((x) => x.type === "text").map((x) => x.text).join(" ");
    if (SKIP.test(text)) continue;
    const img = /\[Image: /.test(text);
    text = text.replace(/<artifact-view-context[\s\S]*?<\/artifact-view-context>/g, "").replace(/<pasted_content[\s\S]*?<\/pasted_content>/g, "[pasted proposal]").replace(/\[Image: [^\]]*\]/g, "").replace(/<[^>]+>/g, "").replace(/\s+/g, " ").trim();
    if (!text) text = img ? "[screenshot]" : ""; if (!text) continue;
    // a follow-up within 3 minutes with no agent started or messaged since (often a screenshot) belongs to the same request
    if (cur && t - cur.last < 3 * 60e3 && cur.nd === disp.length) { if (text !== "[screenshot]") cur.text = (cur.text === "[screenshot]" ? "" : cur.text + " / ") + text; cur.last = t; continue; }
    cur = { t, last: t, nd: disp.length, text, agents: new Set() };
    reqs.push(cur);
  }
  if (e.type === "assistant" && m && cur) for (const x of m.content || []) {
    if (x.type !== "tool_use") continue;
    if (/start_session/.test(x.name) && x.input && x.input.title) { pend.set(x.id, x.input.title); cur.agents.add("T:" + x.input.title); disp.push([t, "T:" + x.input.title, cur]); }
    if (/SendMessage|send_message/.test(x.name) && x.input && /^local_/.test(x.input.to || "")) { cur.agents.add("I:" + x.input.to); disp.push([t, "I:" + x.input.to, cur]); }
  }
}
// resolve dispatch targets to sessions (by title)
const sessOf = (k) => byTitle.get(k.startsWith("T:") ? k.slice(2) : idTitle.get(k.slice(2)) || "");
const minsOf = (s) => Object.entries(s.work).filter(([, v]) => v.reduce((a, b) => a + b, 0) > 0.05).map(([k]) => +k);
const UTCmin = (t) => Math.floor(t / 60e3) % 1440;
const endMin = UTCmin(lastT);
const segs = new Map(); // session title -> [{from, req}]
for (const [t, k, req] of disp) { const s = sessOf(k); if (!s) continue; if (!segs.has(s.title)) segs.set(s.title, []); segs.get(s.title).push({ from: UTCmin(t), req }); }
const work = new Map(reqs.map((r) => [r, new Set()]));
for (const [title, list] of segs) {
  const s = byTitle.get(title); list.sort((a, b) => a.from - b.from);
  for (const m of minsOf(s)) { let owner = null; for (const g of list) if (g.from <= m) owner = g.req; if (owner) work.get(owner).add(m); }
}
reqs.forEach((r, i) => { const a = UTCmin(r.t), b = i + 1 < reqs.length ? UTCmin(reqs[i + 1].t) : endMin + 1; for (const m of minsOf(orch)) if (m >= a && m < b) work.get(r).add(m); });
const out = reqs.map((r) => {
  const a = UTCmin(r.t), W = [...work.get(r)].filter((m) => m >= a).sort((x, y) => x - y);
  const done = W.length ? W[W.length - 1] + 1 : a + 1;
  const agents = [...r.agents].map((k) => (sessOf(k) || {}).title).filter(Boolean).map((t) => t.replace(/^Godel - /, ""));
  return { ask: a + 120, done: done + 120, running: endMin - done < 5 && agents.length > 0, worked: W.map((m) => m + 120), text: r.text.length > 110 ? r.text.slice(0, 110) + "…" : r.text, agents: [...new Set(agents)] };
});
console.log(JSON.stringify({ generated: new Date().toISOString(), logEnd: endMin + 120, requests: out }, null, 1));
