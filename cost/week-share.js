// Share of the current weekly window that this project used.
// Usage: node cost/week-share.js <projects-dir> <week-start ISO> <project-day YYYY-MM-DD>
const fs = require("fs"), path = require("path");
const [root, weekStart, day] = process.argv.slice(2);
const W = { "claude-opus-5-5": [4, 20, 0.2], "claude-fable-5-2": [8, 40, 0.2], "claude-sonnet-5-5": [2, 10, 0.1], "claude-haiku-5-5": [0.1, 0.5, 0.01] };
let all = { out: 0, w: 0 }, proj = { out: 0, w: 0, tok: 0 }, allTok = 0;
(function walk(d) {
  for (const e of fs.readdirSync(d, { withFileTypes: true })) {
    const p = path.join(d, e.name);
    if (e.isDirectory()) { walk(p); continue; }
    if (!e.name.endsWith(".jsonl") || fs.statSync(p).mtime.toISOString() < weekStart) continue;
    const seen = new Map(); let related = false;
    for (const raw of fs.readFileSync(p, "utf8").split("\n")) {
      if (!raw) continue;
      if (!related && /godel-monodromy|Godel|Gödel/.test(raw)) related = true;
      let j; try { j = JSON.parse(raw); } catch { continue; }
      const m = j.message;
      if (j.type === "assistant" && m && m.usage && (j.timestamp || "") >= weekStart) seen.set(m.id || j.uuid, { model: m.model, u: m.usage, ts: j.timestamp });
    }
    for (const { model, u, ts } of seen.values()) {
      const p3 = W[model] || [4, 20, 0.2];
      const tok = (u.input_tokens || 0) + (u.output_tokens || 0) + (u.cache_creation_input_tokens || 0) + (u.cache_read_input_tokens || 0);
      const w = ((u.input_tokens || 0) * p3[0] + (u.output_tokens || 0) * p3[1] + (u.cache_creation_input_tokens || 0) * p3[0] * 1.25 + (u.cache_read_input_tokens || 0) * p3[2]) / 1e6;
      all.out += u.output_tokens || 0; all.w += w; allTok += tok;
      if (related && ts.slice(0, 10) >= day) { proj.out += u.output_tokens || 0; proj.w += w; proj.tok += tok; }
    }
  }
})(root);
console.log(JSON.stringify({ weekStart, allOutput: all.out, projectOutput: proj.out, allTokens: allTok, projectTokens: proj.tok,
  shareByOutput: +(proj.out / all.out).toFixed(3), shareByWeighted: +(proj.w / all.w).toFixed(3) }, null, 1));
