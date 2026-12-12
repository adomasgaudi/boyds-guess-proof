// Sums token usage from Claude Code session logs for this project.
// Usage: node cost/count-tokens.js <projects-dir> <YYYY-MM-DD>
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
const KEYS = ["input_tokens", "output_tokens", "cache_creation_input_tokens", "cache_read_input_tokens"];
const perModel = {}, perSession = [];
for (const f of files) {
  const seen = new Map(); let title = "", related = false;
  for (const raw of fs.readFileSync(f, "utf8").split("\n")) {
    if (!raw) continue;
    if (!related && /godel-monodromy|Godel|G\u00f6del|Gödel/.test(raw)) related = true;
    let e; try { e = JSON.parse(raw); } catch { continue; }
    if (e.type === "custom-title" && e.customTitle) title = e.customTitle;
    const m = e.message;
    if (e.type === "assistant" && m && m.usage && (e.timestamp || "").slice(0, 10) >= day)
      seen.set(m.id || e.uuid, { model: m.model || "unknown", u: m.usage }); // last line per message id wins
  }
  if (!related || seen.size === 0) continue;
  const tot = { file: path.relative(root, f), title, models: {} };
  for (const { model, u } of seen.values()) {
    for (const bucket of [perModel, tot.models]) {
      bucket[model] ??= Object.fromEntries(KEYS.map((k) => [k, 0]));
      for (const k of KEYS) bucket[model][k] += u[k] || 0;
    }
  }
  perSession.push(tot);
}
const out = { generated: new Date().toISOString(), since: day, sessions: perSession.length, perModel, perSession };
fs.writeFileSync(path.join(__dirname, "tokens.json"), JSON.stringify(out, null, 2));
console.log("session logs counted:", perSession.length);
console.table(perModel);
