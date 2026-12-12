// Per-agent state timeline from the Claude Code session logs (real data only).
// Usage: node board/timeline/extract-tl.js <projects-dir> <YYYY-MM-DD> > board/timeline/tl-data.json
// For every session of this project (subagents fold into their parent), each pair of consecutive log events (main file)
// gives one span:  worked  = gap <= 5 min and the next event is not a new incoming message
//                  waiting = the agent had finished its turn and waited for a message: "q" from you (typed), "a" from another agent (orchestrator message, side-session note)
//                  blocked = a tool call was open for more than 5 min (a long command, a permission prompt or a question)
// Times are minutes of the day in Vilnius (UTC+2). The task label of a worked span is what the agent did (tool + file).
const fs = require("fs"), path = require("path");
const [root, day] = process.argv.slice(2);
const files = [];
(function walk(d) { for (const e of fs.readdirSync(d, { withFileTypes: true })) { const p = path.join(d, e.name); if (e.isDirectory()) walk(p); else if (e.name.endsWith(".jsonl") && fs.statSync(p).mtime.toISOString().slice(0, 10) >= day) files.push(p); } })(root);
const S = new Map();
let logEnd = 0;
for (const f of files) {
  const rel = path.relative(root, f); const parent = rel.split(/[\/]/)[0].replace(/\.jsonl$/, "");
  if (rel.includes("subagents")) continue;
  let s = S.get(parent); if (!s) S.set(parent, (s = { title: "", related: false, ev: [], model: {}, brief: "" }));
  for (const raw of fs.readFileSync(f, "utf8").split("\n")) {
    if (!raw) continue;
    if (!s.related && /godel-monodromy|Godel|Gödel/.test(raw)) s.related = true;
    let e; try { e = JSON.parse(raw); } catch { continue; }
    if (e.type === "custom-title" && e.customTitle) s.title = e.customTitle;
    const m = e.message, ts = e.timestamp || ""; if (ts.slice(0, 10) < day) continue;
    if (!(e.type === "assistant" || e.type === "user") || !m) continue;
    const t = Date.parse(ts); logEnd = Math.max(logEnd, t);
    const isRes = e.type === "user" && Array.isArray(m.content) && m.content.some((c) => c.type === "tool_result");
    const tools = e.type === "assistant" && Array.isArray(m.content) ? m.content.filter((c) => c.type === "tool_use") : [];
    if (e.type === "assistant" && m.model && m.usage) s.model[m.model] = (s.model[m.model] || 0) + (m.usage.output_tokens || 0);
    if (e.type === "user" && !isRes && !s.brief) { const c = m.content; s.brief = (typeof c === "string" ? c : (c || []).filter((x) => x.type === "text").map((x) => x.text).join(" ")).replace(/<[^>]+>[\s\S]*?<\/[^>]+>/g, "").replace(/\s+/g, " ").trim().slice(0, 140); }
    s.ev.push({ t, a: e.type === "assistant", human: e.type === "user" && !isRes, fromAgent: e.type === "user" && !isRes && /^s*(Another Claude session|<cross-session|<side-sessions-event>|<task-notification>|<ci-monitor)/.test(typeof m.content === "string" ? m.content : (m.content || []).filter((x) => x.type === "text").map((x) => x.text).join(" ")), tool: tools.length ? tools[0].name : null, d: tools.length ? describe(tools[0]) : null });
  }
}
function describe(c) {
  const i = c.input || {}, n = c.name;
  const short = (p) => String(p || "").split(String.fromCharCode(92)).join("/").split("/").filter(Boolean).slice(-2).join("/").slice(-40);
  if (/^(Write|Edit|MultiEdit|NotebookEdit)$/.test(n)) return "writes " + short(i.file_path);
  if (/^Read$/.test(n)) return "reads " + short(i.file_path);
  if (/^(Grep|Glob)$/.test(n)) return "searches files";
  if (/^(Bash|PowerShell)$/.test(n)) {
    if (i.description) return String(i.description).replace(/\s+/g, " ").slice(0, 54);
    const cmd = String(i.command || "").split("&&").map((x) => x.trim()).filter((x) => !/^cd /.test(x))[0] || "";
    const w = (cmd.match(/^[\w.-]+/) || [""])[0];
    return /^(node|python3?|py)$/.test(w) ? "runs a script" : /^(lake|lean)$/.test(w) ? "builds Lean" : /^(sed|cat|grep|head|tail|wc|ls|awk|find|diff|cp|mv|mkdir|rm|echo|printf|sort)$/.test(w) ? "reads or edits files" : /^(curl|wget)$/.test(w) ? "downloads" : w === "git" ? "uses git" : "runs a command";
  }
  if (/WebSearch|WebFetch|web-fetch/.test(n)) return "searches the web";
  if (/^Agent$/.test(n)) return "helper agent: " + String(i.description || "").slice(0, 36);
  if (/start_session/.test(n)) return "starts agent: " + String(i.title || "").replace(/^(Godel|Gödel) - /, "").slice(0, 36);
  if (/SendMessage|send_message/.test(n)) return "messages another agent";
  if (/AskUserQuestion/.test(n)) return "asks you a question";
  if (/claude-in-chrome|Claude_Browser/.test(n)) return "checks in the browser";
  if (/claude-artifacts/.test(n)) return "publishes to the board";
  return null;
}
const cat = (n) => !n ? 5 : /^(Write|Edit|MultiEdit|NotebookEdit)$/.test(n) ? 0 : /^(Bash|PowerShell)$/.test(n) ? 1 : /^(Read|Grep|Glob)$|Web/.test(n) ? 2 : /claude-in-chrome|Claude_Browser|claude-artifacts/.test(n) ? 3 : /^Agent$|start_session|SendMessage|send_message|Workflow/.test(n) ? 4 : 5;
const GAP = 5 * 60e3, V = (t) => (t / 60e3 + 120) % 1440; // Vilnius minute of day (fractional)
const out = [];
for (const [id, s] of S) {
  if (!s.related || s.ev.length < 2) continue;
  const ev = s.ev.sort((a, b) => a.t - b.t);
  const spans = []; let lastD = null;
  const push = (k, a, b, d, c) => { const L = spans[spans.length - 1]; if (L && L.k === k && L.d === d && Math.abs(L.b - a) < 0.01) L.b = b; else spans.push({ k, a, b, d, c }); };
  for (let i = 0; i < ev.length - 1; i++) {
    const a = ev[i], b = ev[i + 1], dt = b.t - a.t; if (dt <= 0) continue;
    if (a.d) lastD = a.d;
    if (b.human) { push(dt <= GAP && a.a && !a.tool ? "w" : b.fromAgent ? "a" : "q", V(a.t), V(b.t), dt <= GAP && a.a && !a.tool ? lastD || "thinks and writes" : null, 5); continue; }
    if (dt > GAP) { push(a.a && a.tool ? "b" : "q", V(a.t), V(b.t), a.a && a.tool ? a.d || a.tool.replace(/^mcp__.*__/, "") : null); continue; }
    const c = b.a && b.tool ? cat(b.tool) : a.a && a.tool && !b.a ? cat(a.tool) : 5;
    const d = b.a && b.tool ? b.d || lastD : a.a && a.tool && !b.a ? a.d || lastD : lastD;
    push("w", V(a.t), V(b.t), d || "thinks and writes", c);
  }
  // merge tiny spans: worked spans keep their own task labels; round to 0.1 min
  const sp = spans.map((x) => [x.k, +x.a.toFixed(2), +x.b.toFixed(2), x.d || "", x.c ?? 5]);
  if (!sp.length) continue; // a session with a single event today
  const model = Object.entries(s.model).sort((a, b) => b[1] - a[1])[0];
  const worked = spans.filter((x) => x.k === "w").reduce((p, x) => p + x.b - x.a, 0);
  out.push({ id, title: s.title || "(untitled)", model: model ? model[0].replace(/^claude-/, "").replace(/-\d.*$/, "") : "?", brief: s.brief, start: sp[0][1], end: sp[sp.length - 1][2], live: logEnd - ev[ev.length - 1].t < 5 * 60e3, worked: +worked.toFixed(1), spans: sp });
}
out.sort((a, b) => a.start - b.start);
console.log(JSON.stringify({ generated: new Date().toISOString(), logEnd: +V(logEnd).toFixed(2), day, agents: out }));
