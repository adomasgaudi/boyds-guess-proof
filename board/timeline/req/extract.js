// Extracts time series for the race charts from Claude Code session logs (real data only).
// Usage: node board/race/extract.js <projects-dir> <YYYY-MM-DD> > board/race/race-data.json
// 1. Tokens: per session (subagents rolled into their parent), each assistant message's output tokens
//    at its timestamp (last line per message id wins, as in cost/count-tokens.js). Model of the session = model with most output.
// 2. Findings: every Write/Edit of FINDINGS.md whose new text contains rows "| F### |"; first write of a row number
//    dates it. S and I come from the current FINDINGS.md (absolute scales); "–" stays unknown.
const fs = require("fs"), path = require("path");
const [root, day] = process.argv.slice(2);
const files = [];
(function walk(d) {
  for (const e of fs.readdirSync(d, { withFileTypes: true })) {
    const p = path.join(d, e.name);
    if (e.isDirectory()) walk(p);
    else if (e.name.endsWith(".jsonl") && fs.statSync(p).mtime.toISOString().slice(0, 10) >= day) files.push(p);
  }
})(root);
const sessions = new Map(); // parent id -> {title, msgs: Map(id->{t,model,out})}
const rowFirst = new Map(); // F### -> {t, session}
const fileFirst = new Map(); // project-relative path -> first Write/Edit time in the logs
const fileWho = new Map(); // project-relative path -> session (parent id) that first wrote it
for (const f of files) {
  const rel = path.relative(root, f);
  const parent = rel.split(/[\\/]/)[0].replace(/\.jsonl$/, "");
  let s = sessions.get(parent);
  if (!s) sessions.set(parent, (s = { title: "", related: false, msgs: new Map(), first: null, ev: [] }));
  const main = !rel.includes("subagents");
  for (const raw of fs.readFileSync(f, "utf8").split("\n")) {
    if (!raw) continue;
    if (!s.related && /godel-monodromy|Godel|Gödel/.test(raw)) s.related = true;
    let e; try { e = JSON.parse(raw); } catch { continue; }
    if (e.type === "custom-title" && e.customTitle && !rel.includes("subagents")) s.title = e.customTitle;
    const m = e.message, ts = e.timestamp || "";
    if (ts.slice(0, 10) < day) continue;
    // working-time events (main session file only; subagent time is the parent's "delegating" time)
    if (main && ts && (e.type === "assistant" || e.type === "user")) {
      const tools = e.type === "assistant" && m && Array.isArray(m.content) ? m.content.filter((c) => c.type === "tool_use") : [];
      s.ev.push({ t: Date.parse(ts), a: e.type === "assistant", human: e.type === "user" && !(m && Array.isArray(m.content) && m.content.some((c) => c.type === "tool_result")), tools: tools.map((c) => [c.name, describe(c)]) });
    }
    if (e.type === "assistant" && m && m.usage) {
      s.msgs.set(rel + (m.id || e.uuid), { t: ts, model: m.model || "unknown", out: m.usage.output_tokens || 0 });
      if (!s.first || ts < s.first) s.first = ts;
      for (const c of m.content || []) {
        if (c.type !== "tool_use" || !c.input) continue;
        const fp = c.input.file_path || c.input.path || "";
        const pm = fp.replace(/\\/g, "/").match(/godel-monodromy\/(.+)$/);
        if (pm && /^(Write|Edit|MultiEdit)$/.test(c.name) && (!fileFirst.has(pm[1]) || ts < fileFirst.get(pm[1]))) { fileFirst.set(pm[1], ts); fileWho.set(pm[1], parent); }
        if (!/FINDINGS\.md$/.test(fp)) continue;
        const txt = [c.input.content, c.input.new_string, ...(c.input.edits || []).map((x) => x.new_string)].filter(Boolean).join("\n");
        for (const mm of txt.matchAll(/^\| (F\d{3}) \|/gm)) {
          const prev = rowFirst.get(mm[1]);
          if (!prev || ts < prev.t) rowFirst.set(mm[1], { t: ts, session: parent });
        }
      }
    }
  }
}
function describe(c) {
  const i = c.input || {}, n = c.name;
  const short = (p) => String(p || "").replace(/\\/g, "/").replace(/^.*godel-monodromy\//, "").replace(/^.*\/(scratchpad|tool-results)\//, "$1/").slice(-48);
  if (/^(Write|Edit|MultiEdit|NotebookEdit)$/.test(n)) return "writes " + short(i.file_path);
  if (/^(Read)$/.test(n)) return "reads " + short(i.file_path);
  if (/^(Grep|Glob)$/.test(n)) return "searches " + short(i.pattern);
  if (/^(Bash|PowerShell)$/.test(n)) { const cmd = String(i.description || i.command || "").replace(/\s+/g, " ").replace(/^cd "[^"]*" *(&&|;) */, "").replace(/"?\/c\/Users\/fresh prince\/Desktop\/coding\/godel-monodromy\/?/g, ""); return "runs: " + cmd.slice(0, 52); }
  if (/WebSearch|WebFetch|web-fetch/.test(n)) return "web: " + String(i.query || i.url || "").slice(0, 48);
  if (/^Agent$|start_session|SendMessage|send_message/.test(n)) return "delegates: " + String(i.description || i.title || i.to || "").slice(0, 44);
  if (/claude-in-chrome|Claude_Browser/.test(n)) return "browser: " + n.replace(/^.*__/, "").replace(/_/g, " ");
  if (/claude-artifacts/.test(n)) return "board: " + n.replace(/^.*__/, "").replace(/_/g, " ");
  if (/update_plan|wrap_up|ToolSearch|ListAgents|read_me|mark_chapter|TodoWrite|Task(Create|Update|List|Get)/.test(n)) return null; // housekeeping
  return n.replace(/^mcp__.*__/, "").replace(/_/g, " ");
}
function cat(n) {
  if (/^(Write|Edit|MultiEdit|NotebookEdit)$/.test(n)) return 0; // writing files
  if (/^(Bash|PowerShell)$/.test(n)) return 1; // running code and commands
  if (/^(Read|Grep|Glob)$|WebSearch|WebFetch/.test(n)) return 2; // reading and searching
  if (/claude-in-chrome|Claude_Browser|claude-artifacts/.test(n)) return 3; // browser and board
  if (/^Agent$|start_session|SendMessage|send_message|Workflow/.test(n)) return 4; // delegating
  return 5; // other tools count with thinking
}
const GAP = 5 * 60e3; // a gap longer than 5 minutes between log events counts as idle (waiting)
const sess = [];
for (const [id, s] of sessions) {
  if (!s.related || s.msgs.size === 0) continue;
  const byModel = {};
  const pts = [...s.msgs.values()].sort((a, b) => (a.t < b.t ? -1 : 1));
  for (const p of pts) byModel[p.model] = (byModel[p.model] || 0) + p.out;
  const model = Object.entries(byModel).sort((a, b) => b[1] - a[1])[0][0];
  // 1-minute buckets of output tokens (UTC minute of day)
  const buckets = {};
  for (const p of pts) { const d = new Date(p.t); const k = d.getUTCHours() * 60 + d.getUTCMinutes(); buckets[k] = (buckets[k] || 0) + p.out; }
  // working time: each interval between consecutive events (<= GAP) is attributed to what was happening:
  // after an assistant message with a tool call -> that tool's category; otherwise -> 5 (thinking and writing replies)
  const ev = s.ev.sort((a, b) => a.t - b.t);
  const work = {}; // UTC minute -> [6 category fractions]
  const acts = []; // [UTC minute, description]
  let lastAct = -9;
  for (let k = 0; k < ev.length - 1; k++) {
    const a = ev[k], b = ev[k + 1], dt = b.t - a.t;
    if (dt <= 0 || dt > GAP) continue;
    if (b.human) continue; // waiting for a person (or another session) to write: not the agent working
    // a -> b: if b is a tool call, the model was composing it (e.g. the text of a Write); if a is a tool call and b its result, the tool was running
    const c = b.a && b.tools.length ? cat(b.tools[0][0]) : a.a && a.tools.length && !b.a ? cat(a.tools[0][0]) : 5;
    for (let t = a.t; t < b.t; ) { const mm = Math.floor(t / 60e3), end = Math.min(b.t, (mm + 1) * 60e3); const key = mm % 1440; (work[key] ||= [0, 0, 0, 0, 0, 0])[c] += (end - t) / 60e3; t = end; }
    if (a.a && a.tools.length && a.tools[0][1]) { const mm = Math.floor(a.t / 60e3) % 1440; if (mm - lastAct >= 2) { acts.push([mm, a.tools[0][1]]); lastAct = mm; } }
  }
  const workMin = Object.values(work).reduce((x, v) => x + v.reduce((p, q) => p + q, 0), 0);
  sess.push({ id, title: s.title || "(untitled)", model, byModel, first: s.first, total: pts.reduce((a, p) => a + p.out, 0), buckets, work, acts, workMin: Math.round(workMin) });
}
// FINDINGS rows: S, I, source
const F = fs.readFileSync(path.join(__dirname, "..", "..", "..", "FINDINGS.md"), "utf8");
const rows = [];
for (const l of F.split("\n")) {
  const m = l.match(/^\| (F\d{3}) \|/); if (!m) continue;
  const c = l.split(/(?<!\\)\|/).map((x) => x.trim());
  // | F | date | finding | source | kind | S old | I old | S | I |
  const S = c[c.length - 3], I = c[c.length - 2];
  const w = rowFirst.get(m[1]);
  const sf = (c[4].match(/[A-Za-z0-9_.-]+(\/[A-Za-z0-9_.-]+)*\.(md|lean|tex|js|json)/) || [""])[0];
  let born = null, bornHow = null;
  if (sf && fileFirst.has(sf)) { born = fileFirst.get(sf); bornHow = "log"; }
  else if (sf) { try { born = fs.statSync(path.join(__dirname, "..", "..", "..", sf)).birthtime.toISOString(); bornHow = "birthtime"; } catch {} }
  const wid = sf ? fileWho.get(sf) : null; const ws = wid ? sessions.get(wid) : null;
  rows.push({ n: m[1], file: sf, born, bornHow, who: ws ? ws.title || "(untitled)" : null, src: c[4], kind: c[5], S: /^\d$/.test(S) ? +S : null, I: /^\d$/.test(I) ? +I : null, t: w ? w.t : null, session: w ? w.session : null });
}
console.log(JSON.stringify({ generated: new Date().toISOString(), since: day, sessions: sess, findings: rows }, null, 1));
