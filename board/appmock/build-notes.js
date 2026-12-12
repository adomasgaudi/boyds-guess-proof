// Dark notes frame for the Live Agent Status copy and mockups. Usage: node build-notes.js <outdir> "<HH:MM built>"
const fs = require('fs'), path = require('path');
const OUT = process.argv[2] || 'out', BUILT = process.argv[3] || '';
const D = JSON.parse(fs.readFileSync(path.join(__dirname, 'data.json'), 'utf8'));
const hm = (m) => String(Math.floor(m / 60)).padStart(2, '0') + ':' + String(Math.floor(m % 60)).padStart(2, '0');
const nAg = D.ss.filter((s) => s.kind !== 'orch').length, nApprox = D.ss.filter((s) => s.approx).length, nNo = D.reqs.filter((r) => !r.agents.length).length;
const cnt = {}; D.reqs.forEach((r) => cnt[r.cat] = (cnt[r.cat] || 0) + 1);
const H = (t) => `<div role="heading" aria-level="2" style="margin: 12px 0 0; font-size: 18px; line-height: 24px; font-weight: 600">${t}</div>`;
const P = (t) => `<p style="margin: 0">${t}</p>`;
const UL = (items) => `<ul style="margin: 0; padding-left: 20px; display: flex; flex-direction: column; gap: 4px">${items.map((i) => `<li>${i}</li>`).join('')}</ul>`;
const ICONS = [['exec', 'M10 2.5l2.2 4.6 5 .7-3.6 3.5.9 5-4.5-2.4-4.5 2.4.9-5L2.8 7.8l5-.7z', 'the executive orchestrator (your chat)'], ['orch', 'M10 3v4M10 7L4.5 12M10 7l5.5 5M10 7v5M3 12.5h3v3H3zM8.5 12.5h3v3h-3zM14 12.5h3v3h-3zM8.5 1.5h3v3h-3z', 'sub-orchestrator, or a fork of your chat'], ['board', 'M3 3h6v6H3zM11 3h6v4h-6zM11 9h6v8h-6zM3 11h6v6H3z', 'board or app work'], ['show', 'M2.5 4h15v10h-15zM8.5 6.8v4.4l3.8-2.2zM7 17h6', 'deck, post, video, paper'], ['lean', 'M10 2.5l6 2.5v4.5c0 4-2.7 6.6-6 8-3.3-1.4-6-4-6-8V5zM7 10l2.2 2.2L13.5 8', 'Lean proof'], ['math', 'M15 4H6l5 6-5 6h9', 'mathematics, proofs, referees'], ['look', 'M8.5 3.5a5 5 0 1 1 0 10a5 5 0 0 1 0-10zM12.2 12.2L17 17', 'research, prior art, reviews, scouts'], ['req', 'M4 4h12v9H8l-4 3z', 'a request of yours (colour = topic)']];
const icon = (d) => `<svg viewBox="0 0 20 20" aria-hidden="true" style="width: 20px; height: 20px; flex: none; color: #f2f2f2"><path d="${d}" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round"></path></svg>`;
const body = [
 `<h1 style="margin: 0; font-size: 24px; line-height: 30px; font-weight: 600">Notes on the Live Agent Status copy and seven mockups</h1>`,
 P(`Updated ${BUILT} Vilnius time, 8 Dec · data: the Claude Code session logs read by <code>board/live/derive.js --tl</code> at ${hm(D.now)}, and your ${D.reqs.length} messages to the executive orchestrator (15:32–${D.reqs[D.reqs.length - 1].hm}) · ${nAg} agent sessions · built by <code>board/appmock/</code> (extract.js, fixtl.js, roots.js, prep.js, pca.js, build.js) · checks: <code>board/APP-MOCKUPS-CHECK.md</code>`),
 P(`Your words, verbatim: "create a copy of the design of this app in the board with a few mockups how to improve it - on hover prompt that created it - prompt tasks that have no agents PCA segmented topics, agent icons, no header, controls at bottom, links to agent sessions, show time of task give to orchestrator not task given to senior/junior, abiltiy to hide orchestrators, rm idle orchestrators by relevant time"`),
 H('The eight frames'),
 UL([
  `<b>Copy, as it is.</b> The app's timeline view rebuilt from the same logs: header and stamp, controls on top, every orchestrator row (forks of your chat included, with their copied history), the "No agent yet" row, "Agents · the 10 newest" and the long-tail button, labels from the app's own label files. Press Replay to watch it. Its ▼ sits where the app puts it: when the sub-orchestrator got the work, e.g. Board - Update All at 23:15 although you asked at 22:43.`,
  `<b>Mockup A, topic lanes.</b> Five lanes, one per topic. Inside a lane, each request of yours is a row (newest on top) and its agents sit under it. The orchestrators get one strip on top.`,
  `<b>Mockup B, one track per request.</b> Each request is a track that starts at its ▼ and runs to now, tinted in its topic colour; its agents' bars stack inside the track. The bar on top splits the window's requests into the five topics: press a part to show only that topic.`,
  `<b>Mockup C, topic map and now list.</b> Left: every request so far as a dot on the first two principal components (filled = it got agents, ring = none, faded = older than the window), the five topics as filter buttons, and the requests with no agent. Right: the agents, newest request first, each with "given HH:MM · +N min" (how long after you asked it started).`,
  `<b>Mockup D, desks as a tree.</b> Your later words: "also create a mockup of the agent planning tool like this one but with hierarchy or orchestrators and seniors ect." Every agent is a desk card (state band and since when, icon, name, your request, given and started, worked versus waited bar) placed in the tree of the orchestration rules: the executive on top with the requests still waiting for an agent as empty dashed desks, then each orchestrator with its seniors, juniors right after their senior, then the agents the executive started itself. "Waited" = from when you gave the request to when the agent started.`,
  `<b>Mockup E, line race.</b> Your words: "and another line race attempt by topic and by agent". Findings of FINDINGS.md counted up over the day, one step line per agent (the 11 with most findings, the rest as one grey line) or per topic (the topic of the request each agent came from); switch with By agent / By topic. The vertical scale is a square root, so the 135-row harvest by Godel - Findings Log at 16:34 does not flatten the rest. Blue ringed dots are the 10 rows the ours-audit (FINDINGS-AUDIT.md, gen3/status.json) labels NEW · OUR DISCOVERY; hover one for its text. Your requests are the ▼ under the time axis. Times: race-data.json up to 19:07, later rows from the first log that wrote them (323 of 362 rows dated; the rest have no log trace).`,
  `<b>Mockup F, time and activity.</b> Your words: "also this one had a lot of interesting detail - lest create a mockup for that as well". One bar per session, in the tree (executive, each orchestrator, its seniors, juniors after their senior, then the executive's own agents), split by what the time went on, read from the tool calls in each log: writing files, running code and commands, reading and searching, browser and board, delegating to agents, thinking and replying (time between a tool's result and the next call). Gaps over 10 minutes count as 10. Under each bar the last action, at the right the total. The model (the old Fable outline) is not shown: the data used here does not carry it per session.`,
  `<b>Mockup G, goals not agents.</b> Your words: "as well as a new version of this one for our tool that is more goal oriented than agent oriented". Your aim on top, the five topics under it as the leads, each request of yours a row: hatched = waiting for its first agent, then a bar from start to done (or now) whose shade is the top surprise S of its agents' findings, thin blue = agents working, a square sized by the best S+I, the agents' names, and the deliverable each agent named last (a file or an artifact link; file links point at this PC). Done = every agent idle; open = one still working; "no agent of its own" = a message that started nothing (an answer in the chat, a rule, or work folded into another request). Inferred from the logs, not checked by hand.`
 ]),
 H('Your points, and where each one is'),
 UL([
  `<b>Prompt on hover</b> (A–G; on E the dots show the finding, the ▼ your prompt): hover any request or agent row, or a dot in C; a card shows your words (first 320 characters; "[screenshot]" when you sent an image), when you gave them, and for an agent when it started and how many minutes later.`,
  `<b>Requests with no agent</b>: A and B show them as italic rows with a red "no agent" line and a short red dashed stub after the ▼; C lists them under the topic buttons. ${nNo} of your ${D.reqs.length} messages started no agent: questions answered in the chat, rules, corrections, or replies like "Try again".`,
  `<b>Topic segments</b>: the five categories of the Record by topic frame. Requests: ${['godel', 'hunt', 'board', 'show', 'team'].map((k) => cnt[k] + ' ' + { godel: 'Gödel mathematics', hunt: 'Hunt for a result', board: 'Progress board', show: 'Decks, post, paper', team: 'Running the team' }[k]).join(', ')}.`,
  `<b>Agent icons</b>: one per kind of agent, from the first word of its title (below).`,
  `<b>No header</b> and <b>controls at the bottom</b>: Play/Pause, Live, the clock, the time slider, speed, window (1 h, 3 h, 8 h), the Orchestrators switch and "drop idle after". The data time sits at the right of the bar, as the board's rules ask.`,
  `<b>Links to the sessions</b>: every agent and orchestrator name is a link <code>claude://code/needs-input?session=local_…</code>. The address format comes from the desktop app's own "Sessions waiting for you" menu; I have not clicked one, so it is unverified. The local id of each session came from the start_session results in its parent's log.`,
  `<b>Time you gave the task</b>: the ▼ on every agent row is when you sent the request to the executive orchestrator, not when a sub-orchestrator or senior handed the piece on.`,
  `<b>Hide orchestrators</b>: the Orchestrators switch.`,
  `<b>Idle orchestrators drop out</b>: an orchestrator row stays while it works, while any agent under it works, and for the chosen time (15 min, 30 min or 1 h) after both stopped; then it leaves. Your executive chat always stays. At 22:10 this leaves 2 rows with 15 min against 5 with 1 h; the copy shows 9 at any time. A fork of your chat starts when you forked it (Godel chat 22:48, Godel v2.2 23:19), not with its copied history.`
 ]),
 H('Agent icons'),
 `<div style="display: grid; grid-template-columns: 1fr 1fr; gap: 6px 16px">${ICONS.map(([k, d, t]) => `<div style="display: flex; gap: 8px; align-items: center">${icon(d)}<span>${t}</span></div>`).join('')}</div>`,
 P(`Bars, as in the app: blue = working, red = asking you, hatched blue = working but the log quiet for 10+ minutes, thin line = idle. A coloured stripe or ▼ = the request's topic.`),
 H('How "given" was found'),
 P(`Each agent is matched to the message of yours it came from. Agents started by a sub-orchestrator: the brief they received quotes your words; a run of at least 30 characters of one of your messages in the brief decides it. Agents the executive started itself: the message it was answering. Juniors: their senior's. Two by hand: Lean - Assemble Doubled Constant (20:26, it continues the Lean work started then) and the 23:18 Board - Orchestration Rules (23:18). ${nApprox} agents have no quote and fall back to when their orchestrator got the work; their card shows "(≈)". Requests after 21:47 were labelled by hand in <code>prep.js</code> (the app's files stop there).`),
 H('The PCA, and how much to trust it'),
 P(`Each request's words (its label plus your message; pasted text left out), TF-IDF over words in 3+ messages (${'125'} words), PCA by the same script as Record by topic. PC1 carries ${D.pca.share[0]}% and PC2 ${D.pca.share[1]}%; with the words shuffled across messages they carry ${D.pca.perm[0]}% and ${D.pca.perm[1]}% on average. So on your messages alone the two axes are no better than noise: the messages are short and many are screenshots with a few words. The topic segments therefore come from the hand categories (first word of each label), and C's map shows only how the requests spread, not clusters. PC1 runs from "${D.pca.x[0].join(', ')}" to "${D.pca.x[1].join(', ')}".`),
 H('Found while building'),
 P(`<b>derive.js gives your executive's agents to any fork of your chat.</b> It credits an agent to the latest log holding its start_session call; "Side chat" (forked at about 23:35) copies that history and claimed 85 agents. The live app will show them under "Side chat" from now on. Fixed here only in the mockup data (<code>fixtl.js</code>); the app itself is not changed.`),
 H('Not checked'),
 P(`Only on a local preview (the board's support.js stand-in, built-in browser, 1200 px): not yet on the live canvas, because today's publish limit is used up; the frames go out in the batch after the reset. Whether the canvas passes mouse hover to frames, and whether the claude:// links open a session, are untested.`)
].join('\n');
const html = `<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<title>Notes on the app mockups</title>
<script src="./support.js"></script>
</head>
<body>
<x-dc>
<helmet>
<link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Geist:wght@400;500;600;700&amp;family=Geist+Mono:wght@400;500;600&amp;display=swap">
<style>
body{margin:0}

/* notes style dark-1 */
.nx, .nx *{scrollbar-color:#3a3a40 #0f0f10}
.nx a{color:#60a5fa}
.nx b, .nx strong{color:#f2f2f2}
.nx code, .nx .mono{color:#f2f2f2; font-family: 'Geist Mono', ui-monospace, monospace; font-size: 13px}
</style>
</helmet>
<div data-ds="lima-mc-1" data-notes-style="dark-1" class="nx" style="width: 100%; min-height: 2540px; box-sizing: border-box; padding: 28px 32px; background: #0f0f10; font-family: Geist, 'Helvetica Neue', system-ui, sans-serif; color: #f2f2f2; display: flex; flex-direction: column; gap: 10px; font-size: 15px; line-height: 22px; background-image: repeating-linear-gradient(135deg, #3a3a40 0 2px, transparent 2px 9px); background-size: 100% 16px; background-repeat: no-repeat; padding-top: 40px; box-shadow: inset 0 0 0 1px #26262a">
${body}
</div>
</x-dc>
<script type="text/x-dc" data-dc-script data-props='{"$preview":{"width":960,"height":2540}}'>
class Component extends DCLogic { renderVals() { return {}; } }
</script>
</body>
</html>
`;
fs.writeFileSync(path.join(OUT, 'AppMock-notes.dc.html'), html);
console.log('notes', html.length);
