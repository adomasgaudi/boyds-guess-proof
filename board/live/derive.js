// Derives "who is working on what" from the Claude Code session logs, with no hand-typed input.
// Usage:
//   node board/live/derive.js            -> prints status JSON once
//   node board/live/derive.js --watch    -> stays running; prints one line per state change
//                                           ("CHANGE {...json...}") with detection timing in ms.
// Reads only appended bytes after the first pass, so a change is seen within one fs event (~ms).
// State per session (main log file only; subagent files are ignored):
//   working  - the last log event is a human/session message, a tool call or a tool result (a turn is open)
//   asking   - the open turn's last tool call is AskUserQuestion or a permission-style wait
//   idle     - the last assistant message ended its turn (stop_reason end_turn) and nothing came after
//   silent   - "working" but no log line for > 10 min (stuck, waiting on a prompt, or a long command)
const fs = require("fs"), path = require("path");
// every project folder: sessions started with another cwd (Desktop/coding, godel-monodromy, ...) live in their own folder
const ROOT = process.env.LOGS || path.join(process.env.USERPROFILE || "C:/Users/fresh prince", ".claude/projects");
const WATCH = process.argv.includes("--watch");
const SINCE = Date.now() - 12 * 3600e3; // sessions touched in the last 12 hours
const QUIET = 10 * 60e3;
const S = new Map(); // id -> session state
function short(p) { return String(p || "").replace(/\\/g, "/").replace(/^.*godel-monodromy\//, "").replace(/^.*\/(scratchpad|tool-results)\//, "$1/").slice(-46); }
function describe(c) {
  const i = c.input || {}, n = c.name || "";
  if (/^(Write|Edit|MultiEdit|NotebookEdit)$/.test(n)) return "writes " + short(i.file_path);
  if (n === "Read") return "reads " + short(i.file_path);
  if (/^(Grep|Glob)$/.test(n)) return "searches";
  if (/^(Bash|PowerShell)$/.test(n)) return "runs: " + String(i.description || i.command || "").replace(/\s+/g, " ").slice(0, 50);
  if (/WebSearch|WebFetch/.test(n)) return "searches the web";
  if (/start_session|SendMessage|send_message/.test(n)) return "messages a session";
  if (/claude-in-chrome|Claude_Browser/.test(n)) return "uses the browser";
  if (/claude-artifacts/.test(n)) return "board/artifact: " + n.replace(/^.*__/, "").replace(/_/g, " ");
  if (n === "AskUserQuestion") return "asks you a question";
  if (/Monitor/.test(n)) return "waits on a monitor";
  if (/update_plan|wrap_up|ToolSearch|mark_chapter/.test(n)) return null;
  return n.replace(/^mcp__.*__/, "").replace(/_/g, " ");
}
function sess(id) {
  let s = S.get(id);
  if (!s) S.set(id, (s = { id, title: "", name: "", from: "", via: "", own: false, related: true, state: "unknown", since: null, last: null, doing: "", turnStart: null, off: 0, buf: "", plan: "", first: null, hist: [], gaps: [], reqs: [], disp: [], titles: new Set() }));
  return s;
}
function feed(s, line) {
  // cheap skips before parsing (logs are hundreds of MB): request shapes, attachments, and a fork's copied parent lines
  if (line.startsWith('{"type":"api-request-shape"')) return;
  const at = line.indexOf('"attachment":'); if (at > 0 && at < 300) return;
  if (line.includes('"sessionId":"') && !line.includes(s.id)) { const m = !s.own && !s.from && line.match(/"sessionId":"([0-9a-f-]{36})"/); if (m) s.fork = m[1]; return; }
  let e; try { e = JSON.parse(line); } catch { return; }
  // a fork's log first repeats its parent's lines (they keep the parent's sessionId): skip them, remember the last one as the parent
  if (e.sessionId && e.sessionId !== s.id) { if (!s.own && !s.from) s.fork = e.sessionId; return; }
  // lineage: a launched or forked session's log has with a "derived-from" line naming the session that started it
  // (its "sessions" list is the whole ancestry, oldest first: the last entry is the direct parent)
  if (e.type === "derived-from" && Array.isArray(e.sessions) && e.sessions.length) { const p = e.sessions[e.sessions.length - 1]; if (p && p.id) { s.from = p.id; s.via = s.fork ? "fork" : (p.via || "launch"); } return; }
  if (e.type === "agent-name" && e.agentName) s.name = e.agentName;
  if (e.type === "custom-title" && e.customTitle) { s.title = e.customTitle; s.titles.add(e.customTitle); }
  const ts = e.timestamp ? Date.parse(e.timestamp) : null;
  const m = e.message;
  if (m && ts && (e.type === "user" || e.type === "assistant")) {
    if (!s.first) { s.first = ts; s.own = true; if (s.fork && !s.from) { s.from = s.fork; s.via = "fork"; } }
    // timeline: a quiet stretch inside an open turn (no log line for over 10 min)
    if ((s.state === "working" || s.state === "asking") && s.last && ts - s.last > QUIET) s.gaps.push([s.last, ts]);
    if (e.type === "user" && !e.isMeta) request(s, m, ts);
    if (e.type === "assistant" && Array.isArray(m.content)) for (const c of m.content) if (c.type === "tool_use" && /start_session/.test(c.name) && c.input && c.input.title) s.disp.push({ t: ts, title: c.input.title, req: s.reqs.length - 1 });
  }
  if (e.type === "user" && m) {
    const isResult = Array.isArray(m.content) && m.content.some((c) => c.type === "tool_result");
    if (!isResult && !e.isMeta) { if (s.state !== "working") { s.since = ts; s.turnStart = ts; } s.state = "working"; s.doing = "reads the new message"; }
    else if (s.state !== "working" && s.state !== "asking") { s.state = "working"; s.since = ts; }
    else if (s.state === "asking") s.state = "working";
    s.last = ts;
  } else if (e.type === "assistant" && m) {
    const tools = Array.isArray(m.content) ? m.content.filter((c) => c.type === "tool_use") : [];
    for (const t of tools) {
      const d = describe(t); if (d) s.doing = d;
      if (/update_plan/.test(t.name) && t.input) plan(s, t.input);
      if (/wrap_up/.test(t.name) && t.input && t.input.recap) s.recap = String(t.input.recap).replace(/&amp;/g, "&").slice(0, 160);
    }
    if (m.stop_reason === "end_turn" && !tools.length) { if (s.state !== "idle") s.since = ts; s.state = "idle"; s.doing = ""; }
    else {
      if (s.state !== "working" && s.state !== "asking") s.since = ts;
      s.state = tools.some((t) => t.name === "AskUserQuestion") ? "asking" : "working";
    }
    s.last = ts;
  }
  if (ts && s.state !== "unknown" && (!s.hist.length || s.hist[s.hist.length - 1][1] !== s.state)) s.hist.push([ts, s.state]);
}
// A request = a message you typed (not a tool result, system note or another session's message); a follow-up within
// 2 minutes of a request's first message, with no session started since, belongs to the same request (board/race/requests.js used 3 min from the last message; 2 min from the first keeps quick separate asks apart).
const SKIP = /^\s*(<system-reminder>|Stop hook feedback|Another Claude session|A session-scoped|<side-sessions-event>|<task-notification>|<command-|Caveat:|<local-command|\[Request interrupted|The summarized conversation|Base directory for this skill|This session is being continued|<cross-session|<ci-monitor)/;
function request(s, m, t) {
  const c = m.content;
  if (Array.isArray(c) && c.some((x) => x.type === "tool_result")) return;
  const text = (typeof c === "string" ? c : (c || []).filter((x) => x.type === "text").map((x) => x.text).join(" "))
    .replace(/<(system-reminder|artifact-view-context)[\s\S]*?<\/(system-reminder|artifact-view-context)>/g, "").replace(/<[a-z-]+\/>/g, "").replace(/^[\s|]+/, "");
  if (!text.trim() || SKIP.test(text)) return;
  const L = s.reqs[s.reqs.length - 1];
  if (L && t - L.t < 2 * 60e3 && L.nd === s.disp.length) { L.last = t; return; }
  s.reqs.push({ t, last: t, nd: s.disp.length });
}
function plan(s, i) {
  if (Array.isArray(i.items)) { s.items = i.items.map((x) => ({ c: x.content, st: x.status })); s.recap = ""; }
  if (!s.items) return;
  const it = s.items;
  if (i.advance) { const k = it.findIndex((x) => x.st === "in_progress"); if (k >= 0) { it[k].st = "completed"; if (it[k + 1]) it[k + 1].st = "in_progress"; } }
  for (const d of i.done || []) if (it[d - 1]) it[d - 1].st = "completed";
  if (i.start && it[i.start - 1]) { for (const x of it) if (x.st === "in_progress") x.st = "pending"; it[i.start - 1].st = "in_progress"; }
  const ip = it.findIndex((x) => x.st === "in_progress");
  s.plan = ip >= 0 ? it[ip].c : "";
  s.step = ip >= 0 ? (ip + 1) + "/" + it.length : "";
}
function readNew(file) {
  const id = path.basename(file, ".jsonl"), s = sess(id);
  let st; try { st = fs.statSync(file); } catch { return false; }
  if (st.size < s.off) { s.off = 0; s.buf = ""; }
  if (st.size === s.off) return false;
  const fd = fs.openSync(file, "r"); const b = Buffer.alloc(st.size - s.off);
  fs.readSync(fd, b, 0, b.length, s.off); fs.closeSync(fd); s.off = st.size;
  const parts = (s.buf + b.toString("utf8")).split("\n"); s.buf = parts.pop();
  for (const l of parts) if (l) feed(s, l);
  s.mtime = st.mtimeMs;
  return true;
}
function view(now = Date.now()) {
  const out = [];
  for (const s of S.values()) {
    if (!s.last || s.last < SINCE) continue;
    if (!s.title) s.title = s.name || "Session " + s.id.slice(0, 8);
    let state = s.state;
    if (state === "working" && now - s.last > 10 * 60e3) state = "silent";
    out.push({ id: s.id, title: s.title, state, since: s.since, last: s.last, doing: state === "idle" ? "" : (s.plan || s.doing), step: state === "idle" ? "" : (s.step || ""), recap: state === "idle" ? (s.recap || "") : "" });
  }
  const order = { working: 0, asking: 1, silent: 2, idle: 3 };
  return out.sort((a, b) => order[a.state] - order[b.state] || b.last - a.last);
}
// ---- Timeline (the page's main view): per session its state changes, quiet stretches, who started it, for which request.
// Request labels ("Category - Name") come from board/REQUEST-LABELS.json (main orchestrator, matched by minute) and
// board/live/request-labels-extra.json ({"<orchestrator title>|HH:MM": label}) for later requests; never the raw text.
const LABELS = path.join(__dirname, "..", "REQUEST-LABELS.json"), EXTRA = path.join(__dirname, "request-labels-extra.json");
let lab = { k: "", main: [], extra: {}, day: "" };
function labels() {
  let k = ""; try { k = fs.statSync(LABELS).mtimeMs + "|" + (fs.existsSync(EXTRA) ? fs.statSync(EXTRA).mtimeMs : 0); } catch {}
  if (k === lab.k) return lab;
  lab = { k, main: [], extra: {}, day: "" };
  try { const j = JSON.parse(fs.readFileSync(LABELS, "utf8")); lab.main = j.requests || []; lab.day = vday(Date.parse(j.generated)); } catch {}
  try { lab.extra = JSON.parse(fs.readFileSync(EXTRA, "utf8")); } catch {}
  return lab;
}
const vil = (t) => new Date(t + 2 * 3600e3); // Vilnius = UTC+2 in winter
const vday = (t) => vil(t).toISOString().slice(0, 10);
const vmin = (t) => { const d = vil(t); return d.getUTCHours() * 60 + d.getUTCMinutes(); };
const vhm = (t) => vil(t).toISOString().slice(11, 16);
function timeline(list) {
  const L = labels(), ids = new Set(list.map((x) => x.id));
  // forks are no longer copies: feed() skips the parent's repeated lines, so each fork starts at its fork point
  const ss = [...S.values()].filter((s) => ids.has(s.id) && s.first), shown = new Set(ss.map((s) => s.id));
  const byTitle = new Map();
  for (const s of ss) for (const t of new Set([...s.titles, s.title])) { if (!byTitle.has(t)) byTitle.set(t, []); byTitle.get(t).push(s); }
  const isOrch = (s) => /^(Orchestrator|Orcestrator|Orc|ORC|Exec)\b/i.test(s.title);
  // who started whom: a start_session call with the child's title, the child's first log line after it.
  // Latest call first, so a refused earlier attempt (another orchestrator's) does not claim the child.
  const parent = new Map();
  for (const d of ss.flatMap((s) => s.disp.map((d) => ({ ...d, from: s }))).sort((a, b) => b.t - a.t)) {
    const c = (byTitle.get(d.title) || []).filter((x) => x !== d.from && !parent.has(x.id) && x.first >= d.t - 60e3 && x.first <= d.t + 10 * 60e3).sort((a, b) => a.first - b.first)[0];
    if (c) parent.set(c.id, d);
  }
  // requests per session; the main orchestrator's requests up to the labels file's end come from that file (same as the board)
  const day0 = L.day ? Date.parse(L.day + "T00:00:00+02:00") : 0;
  const mainEnd = L.main.length ? day0 + (L.main[L.main.length - 1].askMin + 3) * 60e3 : 0;
  // a fork or copy of an orchestrator's log ("Orchestrator - Godel v2") repeats its requests: same labels as the original
  const base = (t) => t.replace(/ v\d+$/, "");
  const isMain = (s) => base(s.title) === "Orchestrator - Godel" && day0 && s.first < mainEnd;
  const reqsOf = new Map();
  for (const s of ss) {
    let rs = s.reqs.map((r, i) => ({ t: r.t, i, label: L.extra[s.title + "|" + vhm(r.t)] || L.extra[base(s.title) + "|" + vhm(r.t)] || "" }));
    if (parent.has(s.id)) rs = rs.filter((r) => r.t > s.first + 5e3); // its first message is the brief from the session that started it
    if (isMain(s)) rs = L.main.map((q) => ({ t: day0 + q.askMin * 60e3, i: -1, label: q.label, agents: q.agents })).concat(rs.filter((r) => r.t >= mainEnd));
    reqsOf.set(s.id, rs);
  }
  const strip = (t) => t.replace(/^(Godel|Gödel) - /, "");
  function born(s, depth = 0) { // the user request this session was born from: {t, label}
    const d = parent.get(s.id); if (!d || depth > 9) return null;
    const P = d.from, rs = reqsOf.get(P.id) || [];
    let r = null;
    if (isMain(P) && d.t < mainEnd) r = [...rs].reverse().find((q) => q.agents && q.t <= d.t + 59e3 && q.agents.includes(strip(s.title))) || [...rs].reverse().find((q) => q.t <= d.t + 59e3);
    else r = [...rs].reverse().find((q) => q.t <= d.t);
    if (!r && parent.has(P.id)) return born(P, depth + 1); // started by a sub-orchestrator from its brief: the request that started that one
    return r ? { t: r.t, label: r.label } : { t: d.t, label: "" };
  }
  return ss.map((s) => {
    const d = parent.get(s.id), b = born(s);
    // the parent may have no own lines in the window (a fork that was never used): climb to the nearest shown ancestor
    let pid = s.from || (d && d.from.id) || "", hop = 0; while (pid && !shown.has(pid) && hop++ < 9) pid = (S.get(pid) || {}).from || "";
    let root = d && d.from, n = 0; while (root && !isOrch(root) && parent.get(root.id) && n++ < 9) root = parent.get(root.id).from;
    const o = { id: s.id, title: s.title, first: s.first, last: s.last, orch: isOrch(s) ? 1 : 0, hist: s.hist.filter((h, i, a) => !a[i + 1] || a[i + 1][0] >= SINCE), gaps: s.gaps.filter((g) => g[1] >= SINCE) };
    if (pid) { o.parent = pid; o.via = s.from ? s.via : "start"; }
    if (d && (!s.from || d.from.id === s.from)) { o.group = root && isOrch(root) ? root.id : ""; o.given = b.t; o.label = b.label; }
    if (o.orch) o.reqs = (reqsOf.get(s.id) || []).filter((q) => q.t >= SINCE).map((q) => ({ t: q.t, label: q.label, started: q.i >= 0 ? s.disp.filter((x) => x.req === q.i).length : (q.agents || []).length }));
    return o;
  });
}
function scanAll() {
  for (const d of fs.readdirSync(ROOT)) {
    let fl; try { fl = fs.readdirSync(path.join(ROOT, d)); } catch { continue; }
    for (const f of fl) if (f.endsWith(".jsonl")) { const p = path.join(ROOT, d, f); try { if (fs.statSync(p).mtimeMs >= SINCE) readNew(p); } catch {} }
  }
}
const sig = (v) => JSON.stringify(v.map((x) => [x.id, x.state, x.title])); // a rename (a new session gets its title a moment later) is a change too
scanAll();
if (!WATCH) { const v = view(); process.stdout.write(JSON.stringify(process.argv.includes("--tl") ? { at: Date.now(), sessions: v, tl: timeline(v) } : { at: Date.now(), sessions: v }, null, 1) + "\n"); process.exit(0); }
let prev = view(), prevSig = sig(prev);
console.log("READY " + JSON.stringify({ at: Date.now(), sessions: prev.length }));
if (process.argv.includes("--status")) console.log("STATUS " + JSON.stringify({ detected: Date.now(), derived: Date.now(), changed: [], sessions: prev, tl: timeline(prev) }));
const pending = new Map();
fs.watch(ROOT, { recursive: true }, (ev, name) => {
  // only <project folder>/<session>.jsonl (not subagent logs deeper down)
  if (!name || !name.endsWith(".jsonl") || name.split(/[\\/]/).length !== 2) return;
  const seen = Date.now();
  if (!pending.has(name)) pending.set(name, seen);
  setImmediate(() => {
    const first = pending.get(name); pending.delete(name);
    if (first === undefined) return;
    readNew(path.join(ROOT, name));
    const v = view(), sg = sig(v);
    if (sg === prevSig) return;
    const was = new Map(prev.map((x) => [x.id, x.state]));
    const changed = v.filter((x) => was.get(x.id) !== x.state).map((x) => ({ title: x.title, from: was.get(x.id) || "new", to: x.state, logTs: x.last }));
    const done = Date.now();
    console.log("CHANGE " + JSON.stringify({ fsEvent: first, derived: done, deriveMs: done - first, changed }));
    if (process.argv.includes("--ev")) { const ops = v.filter((x) => was.get(x.id) !== x.state).map((x, i) => ({ op: "set", path: "ev/" + first + "-" + i, data: { id: x.id, title: x.title, state: x.state, from: was.get(x.id) || "new", since: x.since, last: x.last, doing: (x.doing || "").slice(0, 70), step: x.step || "", recap: (x.recap || "").slice(0, 110), detected: first, via: "PC watcher → Claude session db_write" } })); if (ops.length) console.log("EV " + JSON.stringify(ops)); }
    if (process.argv.includes("--status")) console.log("STATUS " + JSON.stringify({ detected: first, derived: done, changed, sessions: v, tl: timeline(v) }));
    fs.writeFileSync(path.join(__dirname, "status.json"), JSON.stringify({ at: done, sessions: v }, null, 1));
    prev = v; prevSig = sg;
  });
});
setInterval(() => { const v = view(), sg = sig(v); if (sg !== prevSig) { console.log("CHANGE " + JSON.stringify({ timer: Date.now(), changed: v.filter((x) => !prev.find((p) => p.id === x.id && p.state === x.state)).map((x) => ({ title: x.title, to: x.state })) })); if (process.argv.includes("--status")) console.log("STATUS " + JSON.stringify({ detected: Date.now(), derived: Date.now(), changed: [], sessions: v, tl: timeline(v) })); prev = v; prevSig = sg; } }, 30e3);
