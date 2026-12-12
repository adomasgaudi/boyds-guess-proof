// Writes board/REQUEST-LABELS.json: every user request to the orchestrator (requests.json, from race/requests.js on the
// orchestrator log) with a label "<Category> - <name of at most 3 words>". Labels were written by hand from each request's
// words, or for a screenshot from the orchestrator's reply and the sessions it started. Usage: node make-labels.js
const R = require("./requests.json").requests;
const L = ["Setup - Plan the investigation", "Research - Gödel proposal", "Plan - Start phase one", "Board - Create progress board",
  "Board - Show agent models", "Board - Apply design rules", "Board - More visual graphs", "Board - No cut-off frames",
  "Models - Sonnet for repetitive", "Board - Mind-map layout", "Board - Playable frames", "Board - Sort key findings",
  "Board - Timeline as spine", "Briefs - Don't over-specify", "Board - Strategy vs timeline", "Agents - Run more parallel",
  "Board - Shorter plan spine", "Lean - Show the code", "Lean - Explain proved rows", "Findings - Log every finding",
  "Board - Clearer tab names", "Board - Fuller findings archive", "Board - Bertin encodings", "Audit - Check my advice",
  "Post - Draft on tab", "Findings - Absolute value scale", "Board - Refresh all frames", "Deck - Explain the plan",
  "Deck - Math results", "Board - Keep my layout", "Board - Keep my grouping", "Deck - Mandelbrot liar",
  "Cost - Subscription not API", "Lean - Setup status", "Board - Vilnius time everywhere", "Agents - Retry after error",
  "Voice - Autoplay narration", "Voice - Use Kokoro", "Board - Big deck links", "Voice - Kokoro not robotic",
  "Board - Merge duplicate frames", "Board - Merge into Record", "Board - Merge agent timeline", "Board - Live status view",
  "Board - Label the archive", "Board - Height rule refined", "Board - Record as race", "Voice - Still robotic",
  "Findings - Ours vs outside", "Board - Explanations aside", "Session - Resumed after summary", "Race - Worked vs waiting",
  "Replies - 50 words max", "Post - Start draft three", "Agents - Decide, delegate all", "Board - Per-agent timeline",
  "Deck - Using Claude Science", "Dimitrov - Is it new?", "Notes - Restyle, no subagents"];
if (L.length !== R.length) throw new Error("labels " + L.length + " vs requests " + R.length);
for (const l of L) { const m = l.match(/^(\S+) - (.+)$/); if (!m || m[2].split(/\s+/).length > 3) throw new Error("bad label " + l); }
const hm = (m) => String(Math.floor(m / 60)).padStart(2, "0") + ":" + String(m % 60).padStart(2, "0");
// the 19:12 request (notes screenshot + "no sub agents") started the notes restyle; requests.js filed that start under 19:10
const RS = "Board - Restyle Notes Frames"; R[57].agents = R[57].agents.filter((a) => a !== RS); if (!R[58].agents.includes(RS)) R[58].agents.push(RS);
const out = R.map((r, i) => { const [category, name] = L[i].split(" - "); return { time: hm(r.ask), askMin: r.ask, label: L[i], category, name, agents: i === 1 && !r.agents.includes("Investigation Plan") ? r.agents.concat("Investigation Plan") : r.agents, raw: r.text }; });
require("fs").writeFileSync(require("path").join(__dirname, "..", "..", "REQUEST-LABELS.json"), JSON.stringify({ generated: new Date().toISOString(), note: "Label = <Category> - <name, at most 3 words>. askMin = minute of day, Vilnius. agents = sessions the orchestrator started or messaged for it. raw = the request text, for reference only: never show it.", requests: out }, null, 1));
console.log(out.length, "labels written");
