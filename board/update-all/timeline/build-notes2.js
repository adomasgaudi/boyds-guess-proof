try { require(require('path').join(__dirname, '../../ds/hook.js')); } catch (e) { console.warn('design-system hook not loaded: ' + e.message); } // LiMA + Marks & Channels pass on every .dc.html written (board/DESIGN-SYSTEM-MAP.md)
// Notes frame for AgentTimelineV2 (dark notes style). Usage: node build-notes2.js <outdir> <HH:MM> [height]
const fs = require("fs"), path = require("path");
const [outDir, stamp, hArg] = process.argv.slice(2);
const G = require("./grid2.json");
const hm = (m) => String(Math.floor((m + G.T0) / 60)).padStart(2, "0") + ":" + String(Math.floor(m + G.T0) % 60).padStart(2, "0");
const H = +(hArg || 1500);
const nGiven = G.reqs.filter((q) => q.given).length, nOwn = G.agents.filter((a) => a.p >= 0 && G.reqs[a.p].label === "Plan - Orchestrator's own").length;
const nGoal = G.agents.filter((a) => a.p >= 0 && G.reqs[a.p].label === "Goal - Worthy math find").length;
const p = (t) => `<p style="margin: 0">${t}</p>`;
const h2 = (t) => `<div role="heading" aria-level="2" style="margin: 10px 0 0; font-size: 18px; line-height: 24px; font-weight: 600">${t}</div>`;
const body = [
  `<h1 style="margin: 0; font-size: 24px; line-height: 30px; font-weight: 600">Notes on the agent timeline, version 2</h1>`,
  p(`Updated ${stamp} Vilnius time, 8 Dec · from the Claude Code session logs (${G.agents.length} agent sessions, ${hm(0)}–${hm(G.TN)}) and your ${nGiven} requests to the orchestrator · built by board/update-all/timeline/ (requests2.js, labels2.js, prep2.js, build2.js) · mockup A is kept unchanged`),
  p(`Your words: "the newest agents should appear on top … the older ones go down … it's not jumping around unpredictably", "show the task from which these were born", "I don't see when the task was given", "there should be tasks that have no agents yet".`),
  h2("Row order"),
  p("Orchestrators are pinned on top (the executive Orchestrator; from 23:17 Orchestrator - One and Two; their first versions 21:43–23:17; Math and Presentation from 19:58). Below them every row keeps its place for good: a new row always enters at the top and pushes the others down by one. Rows never leave and never swap, so the newest work is always at the top and older work sinks. Scroll inside the list to see older rows."),
  h2("Given by you"),
  p("The black diamond is the minute you sent the request. On an agent's row, a dashed line runs from the diamond to the moment the agent started. On the main orchestrator's row there is a diamond for every request, since every request goes to it first."),
  h2("Born from"),
  p(`The grey line under an agent's name (↳) is the request it was born from, labelled Category - name, with the time you gave it. Rule: the request the orchestrator was answering when it started the agent. That rule is wrong when several requests queue up, so ${G.ovr} agents were assigned by hand from their briefs. "Goal - Worthy math find" is your /goal at 16:38 (find something worth mathematicians' attention): ${nGoal} agents the orchestrator started on its own toward that goal. "Plan - Orchestrator's own": ${nOwn} housekeeping agents (handoff, docs, ledger, layout) that answer no single request. Agents started by a sub-orchestrator count under the request that reached it; juniors started by a senior count under their senior's request.`),
  h2("Requests with no agent"),
  p(`A request gets its own row (name in italics) from the minute you gave it. When its first agent starts, that agent takes over the same row, so nothing moves. If no new agent was ever started for it, the row stays: "sent to …" names the existing agents the orchestrator messaged about it, "no agent yet" means none. Rows older than 30 minutes fade.`),
  h2("Colours"),
  p("Blue working, vermillion waiting for you, grey waiting for an agent, vermillion stripes blocked (a tool call open over 5 minutes), as in mockup A. Finished agents fade; the text at the clock line is what the agent is doing now."),
  h2("Limits"),
  `<ul style="margin: 0; padding-left: 20px"><li>Minute grid; subagents count inside their parent.</li><li>Request boundaries follow the old rule (a follow-up within 3 minutes with no agent started in between joins the previous request); 15 requests not in board/REQUEST-LABELS.json were labelled by hand.</li><li>"sent to" uses the request current at the time of each message, so it can list an agent messaged about an earlier request.</li><li>Agents still running when the log was read show their state at ${hm(G.TN)}.</li></ul>`,
];
const html = `<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<title>Agent timeline v2 notes</title>
<script src="./support.js"></script>
</head>
<body>
<x-dc>
<helmet>
<link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600&amp;display=swap">
<style>
body{margin:0}
</style>
</helmet>
<div style="width: 100%; min-height: ${H}px; box-sizing: border-box; padding: 28px 32px; background: #fbfaf7; font-family: Inter, 'Helvetica Neue', system-ui, sans-serif; color: #1b1c20; display: flex; flex-direction: column; gap: 10px; font-size: 15px; line-height: 22px">
${body.join("\n")}
</div>
</x-dc>
<script type="text/x-dc" data-dc-script data-props='{"$preview":{"width":640,"height":${H}}}'>
class Component extends DCLogic {
renderVals() { return {}; }
}
</script>
</body>
</html>
`;
fs.writeFileSync(path.join(outDir, "AgentTimelineV2-notes.dc.html"), require("../../declutter/notes-style")(html));
console.error("notes H", H);
