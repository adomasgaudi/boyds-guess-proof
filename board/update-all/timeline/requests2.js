// V2 request extraction: every user request to the top orchestrator (same rules as ../req/requests.js: typed messages only,
// a follow-up within 3 min with no dispatch since merges into the previous request), and every dispatch:
// start_session (a new agent) or SendMessage (to an existing one), by the top orchestrator and by the sub-orchestrators.
// Usage: node requests2.js <projects-dir> > req2.json   (times = Vilnius minute of day, fractional)
const fs = require("fs"), path = require("path");
const dir = process.argv[2];
const TOP = "bdff118c-4a51-4ac6-b917-eae72b257af8", SUBS = ["7428c39a-5635-4433-969b-fe76d56c9aa2", "6451b4e6-29de-4f36-99d7-4de3ec5912d5", "c815bea3-c07f-486e-b4ac-d4f88015e955", "c75daffa-c14d-4462-9363-5acbed1df899", "2a3dea52-f13d-4dbd-9310-84151e8337b8", "7689385c-f649-4ac5-a1b8-b96f832d01f9"]; // Math, Presentation (17:59-19:44), One, Two (19:43-21:17), One, Two (21:17-);
const V = (t) => (t / 60e3 + 120) % 1440;
const norm = (t) => String(t || "").replace(/^(Godel|Gödel) - /, "").trim();
const SKIP = /^\s*(<system-reminder>|Stop hook feedback|Another Claude session|A session-scoped|<side-sessions-event>|<task-notification>|<command-|Caveat:|<local-command|\[Request interrupted|The summarized conversation|Base directory for this skill|This session is being continued|<ci-monitor)/;
function read(id) { return fs.readFileSync(path.join(dir, id + ".jsonl"), "utf8").split("\n").map((r) => { try { return JSON.parse(r); } catch { return null; } }).filter(Boolean); }
const idTitle = new Map(); // local_ id -> title (from start_session results)
function dispatches(lines, onUser) {
  const pend = new Map(), out = [];
  for (const e of lines) {
    const m = e.message; if (!m) continue; const t = Date.parse(e.timestamp || "");
    if (e.type === "user") {
      const c = m.content;
      if (Array.isArray(c) && c.some((x) => x.type === "tool_result")) {
        for (const x of c) if (x.type === "tool_result" && pend.has(x.tool_use_id)) {
          const s = JSON.stringify(x.content), mm = s.match(/(local_[0-9a-f-]{36})/);
          const d = pend.get(x.tool_use_id);
          if (mm && !/refus|cap |blocked|not started|Error/i.test(s.slice(0, 300))) { idTitle.set(mm[1], d.title); d.ok = true; d.id = mm[1]; }
        }
        continue;
      }
      if (onUser) onUser(e, t);
    }
    if (e.type === "assistant") for (const x of m.content || []) {
      if (x.type !== "tool_use" || !x.input) continue;
      if (/start_session$/.test(x.name) && x.input.title) { const d = { t, kind: "start", title: norm(x.input.title), ok: false }; pend.set(x.id, d); out.push(d); }
      if (/(SendMessage|send_message)$/.test(x.name) && /^local_/.test(x.input.to || "")) out.push({ t, kind: "msg", to: x.input.to });
    }
  }
  return out;
}
// top orchestrator: requests
const reqs = []; let cur = null;
const topLines = read(TOP);
const topD = dispatches(topLines, (e, t) => {
  const c = e.message.content;
  let text = typeof c === "string" ? c : (c || []).filter((x) => x.type === "text").map((x) => x.text).join(" ");
  text = text.replace(/<system-reminder>[\s\S]*?<\/system-reminder>/g, "").trim();
  const hasImg = Array.isArray(c) && c.some((x) => x.type === "image");
  if (!text && hasImg) text = "[Image: ]";
  if (SKIP.test(text)) return;
  const img = /\[Image: /.test(text);
  text = text.replace(/<artifact-view-context[\s\S]*?<\/artifact-view-context>/g, "").replace(/<pasted_content[\s\S]*?<\/pasted_content>/g, "[pasted proposal]").replace(/\[Image: [^\]]*\]/g, "").replace(/<[^>]+>/g, "").replace(/\s+/g, " ").trim();
  if (!text) text = img ? "[screenshot]" : ""; if (!text) return;
  reqs.push({ t, last: t, text });
});
// recompute merge rule properly: a follow-up merges only if no dispatch happened between
const merged = [];
for (const r of reqs) {
  const P = merged[merged.length - 1];
  if (P && r.t - P.last < 3 * 60e3 && !topD.some((d) => d.t > P.t && d.t < r.t && (d.kind === "msg" || d.ok))) { if (r.text !== "[screenshot]") P.text = (P.text === "[screenshot]" ? "" : P.text + " / ") + r.text; P.last = r.t; continue; }
  merged.push({ ...r });
}
const reqAt = (t) => { let k = -1; for (let i = 0; i < merged.length; i++) if (merged[i].t <= t) k = i; return k; };
// dispatches of the top orchestrator, each tied to the current request
const D = [];
for (const d of topD) D.push({ by: "Orchestrator", t: V(d.t), kind: d.kind, target: d.kind === "start" ? d.title : null, to: d.to, ok: d.ok, req: reqAt(d.t) });
// sub-orchestrators: their starts belong to the latest top-level request that reached that sub-orchestrator (started or messaged it)
for (const sid of SUBS) {
  const lines = read(sid); const title = norm((lines.filter((e) => e.type === "custom-title").pop() || {}).customTitle);
  const lid = [...idTitle].find(([, v]) => v === title); const reach = topD.filter((d) => (d.kind === "start" && d.title === title && d.ok) || (d.kind === "msg" && lid && d.to === lid[0])).map((d) => [d.t, reqAt(d.t)]);
  for (const d of dispatches(lines)) { let q = -1; for (const [rt, ri] of reach) if (rt <= d.t) q = ri; D.push({ by: title, t: V(d.t), kind: d.kind, target: d.kind === "start" ? d.title : null, to: d.to, ok: d.ok, req: q }); }
}
// every other session of today: who started whom (seniors start juniors); prep2 gives such agents their starter's request
const OTHER = [];
for (const f of fs.readdirSync(dir).filter((f) => f.endsWith(".jsonl"))) { const id = f.slice(0, -6); if (id === TOP || SUBS.includes(id)) continue;
  const raw = fs.readFileSync(path.join(dir, f), "utf8"); if (!raw.includes("2026-12-08") || !raw.includes("start_session")) continue;
  const lines = raw.split("\n").map((r) => { try { return JSON.parse(r); } catch { return null; } }).filter(Boolean);
  const title = norm((lines.filter((e) => e.type === "custom-title").pop() || {}).customTitle);
  for (const d of dispatches(lines)) if (d.kind === "start" && d.ok) OTHER.push({ by: title, byId: id.slice(0, 8), t: V(d.t), kind: "start", target: d.title, ok: true, req: -1, via: true }); }
for (const d of OTHER) D.push(d);
for (const d of D) if (d.kind === "msg") d.target = norm(idTitle.get(d.to) || "") || null;
console.log(JSON.stringify({ generated: new Date().toISOString(), requests: merged.map((r, i) => ({ i, ask: +V(r.t).toFixed(2), text: r.text.slice(0, 300) })), dispatches: D.sort((a, b) => a.t - b.t) }, null, 1));
