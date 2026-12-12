const fs = require("fs");
const [src, out] = process.argv.slice(2);
const strip = (t) => t
  .replace(/<system-reminder>[\s\S]*?<\/system-reminder>/g, "")
  .replace(/<artifact-view-context[\s\S]*?<\/artifact-view-context>/g, "")
  .replace(/<side-sessions-event>[\s\S]*?<\/side-sessions-event>/g, "")
  .replace(/<task-notification>[\s\S]*?<\/task-notification>/g, "")
  .trim();
let n = 0; const lines = [];
for (const raw of fs.readFileSync(src, "utf8").split("\n")) {
  let e; try { e = JSON.parse(raw); } catch { continue; }
  if (e.type !== "user" && e.type !== "assistant") continue;
  const msg = e.message || {}; const c = msg.content; const parts = [];
  if (typeof c === "string") parts.push(c);
  else if (Array.isArray(c)) for (const p of c) {
    if (p.type === "text") parts.push(p.text || "");
    else if (p.type === "image") parts.push("[image]");
  }
  const text = strip(parts.filter((p) => p.trim()).join("\n"));
  if (!text || text.startsWith("[SYSTEM NOTIFICATION")) continue;
  const who = msg.role === "user" ? "User" : "Orchestrator";
  const ts = (e.timestamp || "").slice(0, 19).replace("T", " ");
  n++; lines.push(`### ${n}. ${who} · ${ts}\n\n${text}\n`);
}
fs.writeFileSync(out, "# Orchestrator - Godel: conversation transcript\n\nExported 2026-12-08. User and orchestrator messages only; tool calls and system notes are left out. The raw export is in `transcript-raw/`.\n\n" + lines.join("\n"));
console.log(n, "messages");
