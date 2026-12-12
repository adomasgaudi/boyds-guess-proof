// Notes frame for the three timeline mockups. Usage: node build-notes.js <outdir> <HH:MM>
const fs = require("fs"), path = require("path");
const [outDir, stamp] = process.argv.slice(2);
const G = require("./grid.json");
const hm = (m) => String(Math.floor((m + G.T0) / 60)).padStart(2, "0") + ":" + String((m + G.T0) % 60).padStart(2, "0");
const H = 1500;
const p = (t) => `<p style="margin: 0">${t}</p>`;
const h2 = (t) => `<div role="heading" aria-level="2" style="margin: 10px 0 0; font-size: 18px; line-height: 24px; font-weight: 600">${t}</div>`;
const body = [
  `<h1 style="margin: 0; font-size: 24px; line-height: 30px; font-weight: 600">Notes on the three agent timeline mockups</h1>`,
  p(`Updated ${stamp} Vilnius time, 8 Dec · from the Claude Code session logs of this project (${G.agents.length} agent sessions, ${hm(0)}–${hm(G.TN)}) · built by board/timeline/extract-tl.js, prep.js and build-mockups.js · all times Vilnius · mockups, pick one`),
  p(`Your words: "per agent so i can play and see which tasks were being done at that time", "time not tokens", and "clearly visible how long was worked on (time) vs blocked or waiting". Each mockup replays the same day; they differ only in how they show it.`),
  h2("How to play"),
  p("On the canvas each frame shows the end of the log. Select the frame and press Play (or open it full screen), then the blue Play button. Drag the slider to jump to any time. 1×, 2× and 4× set the speed; at 1× the whole day takes about 50 seconds."),
  h2("A · Who is doing what, right now"),
  p("The camera follows the clock: the last 40 minutes are on screen, the clock line stays near the right edge and the history slides left. One row per agent that is running (finished agents fade and leave after 6 minutes). Under each bar, at the clock line, the task it is doing now, or how long it has been waiting. Left: minutes worked and waited so far."),
  h2("B · Every agent at its desk"),
  p("One card per running agent. The coloured band says its state now and for how long; below it the task, then one bar of its whole life split into worked and waited time, with the minutes. An agent keeps its card from start until 8 minutes after it finishes, so cards stay in place. Fable has an orange border."),
  h2("C · The whole day, every agent"),
  p("All agents on one fixed axis, one thin row each, in order of start. Bars are drawn up to the clock; running rows are bold with their task written after the clock line. Best for seeing the whole day's shape at once; the rows are small."),
  h2("Request labels"),
  p("Bold text before a task is the request the agent was working for, labelled Category - name (your rule). It is the latest request whose reply started or messaged that agent; the orchestrator shows your latest request. Labels are in board/REQUEST-LABELS.json, written from each request's words or, for a screenshot, from the orchestrator's reply. The play bar stays at the top when you scroll."),
  h2("What the colours mean"),
  `<ul style="margin: 0; padding-left: 20px"><li><b>Working</b> (blue): consecutive log events less than 5 minutes apart, and the next one is not a new incoming message. The task is the tool call that took most of that minute (file written, command run, browser, board publish, helper agent).</li><li><b>Waiting for you</b> (vermillion): the agent had ended its turn and the next thing in its log is a message you typed.</li><li><b>Waiting for an agent</b> (grey): it had ended its turn and the next message came from another session (the orchestrator's follow-up or a side-session note). For agents started by the orchestrator this is most of their waiting: the orchestrator itself was often waiting for you.</li><li><b>Blocked</b> (vermillion stripes): a tool call stayed open for more than 5 minutes (a long command, an install, a permission prompt). ${(()=>{const D=require("./tl-data.json");const b=D.agents.flatMap(a=>a.spans.filter(x=>x[0]==="b"));return "Only "+b.length+" such spans today, "+b.map(x=>Math.round(x[2]-x[1])+" min").join(" and ")+", all long commands.";})()}</li></ul>`,
  h2("Limits"),
  `<ul style="margin: 0; padding-left: 20px"><li>Minute grid: each minute takes the state that filled most of it.</li><li>Subagents count inside their parent's working time ("helper agent").</li><li>Commands with no description show as "runs a command", "runs a script" or "reads or edits files".</li><li>An agent's last event ends its row; a finished agent that is later sent a new message shows the gap as waiting.</li><li>Agents still running when the log was read show their state at ${hm(G.TN)}.</li></ul>`,
];
const html = `<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<title>Timeline mockups notes</title>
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
fs.writeFileSync(path.join(outDir, "TimelineMock-notes.dc.html"), require("../declutter/notes-style")(html)); // dark notes style for every notes frame, see declutter/notes-style.js
