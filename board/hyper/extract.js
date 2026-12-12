// Every prompt the user typed to the executive orchestrator, with the sessions it started or messaged before the next prompt.
// Usage: node extract.js <orchestrator.jsonl> > prompts-raw.json
const fs = require("fs");
const L = fs.readFileSync(process.argv[2], "utf8").split("\n");
const SKIP = /^\s*(<system-reminder>|Stop hook feedback|Another Claude session|A session-scoped|<side-sessions-event>|<task-notification>|<ci-monitor-event>|<command-|Caveat:|<local-command|\[Request interrupted|The summarized conversation|Base directory for this skill|This session is being continued|<scheduled-task|<teammate-message)/;
const vil = (t) => { const d = new Date(t + 2 * 3600e3); return d.toISOString().slice(11, 16); };
const P = [], titleOf = new Map(), pend = new Map();
let cur = null;
for (const r of L) {
  if (!r) continue; let e; try { e = JSON.parse(r); } catch { continue; }
  const t = Date.parse(e.timestamp || ""); const m = e.message;
  if (e.type === "user" && m && !e.isMeta && !e.isSidechain) {
    const c = m.content;
    if (Array.isArray(c) && c.some((x) => x.type === "tool_result")) {
      for (const x of c) if (x.type === "tool_result" && pend.has(x.tool_use_id)) { const s = JSON.stringify(x.content); const mm = s.match(/(local_[0-9a-f-]{36})/); if (mm) titleOf.set(mm[1], pend.get(x.tool_use_id)); }
      continue;
    }
    let text = typeof c === "string" ? c : (c || []).filter((x) => x.type === "text").map((x) => x.text).join(" ");
    const hasImg = Array.isArray(c) && c.some((x) => x.type === "image") || /\[Image: /.test(text);
    text = text.replace(/<system-reminder>[\s\S]*?<\/system-reminder>/g, "").trim();
    if (SKIP.test(text)) continue;
    text = text.replace(/<artifact-view-context[\s\S]*?<\/artifact-view-context>/g, "")
      .replace(/<pasted_content[^>]*>([\s\S]*?)<\/pasted_content>/g, (a, b) => "[pasted] " + b.split(/\s+/).slice(0, 150).join(" "))
      .replace(/\[Image: [^\]]*\]/g, "").replace(/<[^>]+>/g, "").replace(/\s+/g, " ").trim();
    if (!text && !hasImg) continue;
    // a screenshot-only message within 3 minutes of a prompt with no dispatch since joins it
    if (!text && cur && t - cur.t < 3 * 60e3) { cur.img = true; continue; }
    cur = { t, time: vil(t), text: text || "", img: hasImg, started: [], messaged: [] };
    P.push(cur);
    continue;
  }
  if (e.type === "assistant" && m && cur) for (const x of m.content || []) {
    if (x.type !== "tool_use" || !x.input) continue;
    if (/start_session/.test(x.name) && x.input.title) { pend.set(x.id, x.input.title); if (!cur.started.includes(x.input.title)) cur.started.push(x.input.title); }
    if (/SendMessage|send_message/.test(x.name) && /^local_/.test(x.input.to || "")) cur.messaged.push(x.input.to);
  }
}
for (const p of P) { p.messaged = [...new Set(p.messaged.map((id) => titleOf.get(id) || id))]; p.iso = new Date(p.t).toISOString(); }
// text-less screenshot prompt followed within 3 minutes by text: merge forward
const out = [];
for (const p of P) { const q = out[out.length - 1]; if (q && !q.text && p.t - q.t < 3 * 60e3) { p.img = true; p.started = q.started.concat(p.started); p.messaged = q.messaged.concat(p.messaged); p.t = q.t; p.time = q.time; p.iso = q.iso; out[out.length - 1] = p; } else out.push(p); }
console.log(JSON.stringify({ generated: new Date().toISOString(), log: process.argv[2].split(/[\/]/).pop(), count: out.length, prompts: out }, null, 1));
