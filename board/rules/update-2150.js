// Applies the 19:07–21:47 Vilnius user messages to rules-data.js and how.js (run once; backups *.v2-1910.js)
const fs = require('fs');
const R = require('./rules-data.v2-1910.js').map(x => ({ ...x }));
const HOW = { ...require('./how.v2-1910.js') };
const f = p => { const x = R.find(x => x.r.startsWith(p)); if (!x) throw new Error('missing ' + p); return x; };
const upd = (p, o) => Object.assign(f(p), o);
const ren = (oldKey, newKey, how) => { const v = HOW[oldKey]; delete HOW[oldKey]; HOW[newKey] = how ? [v[0], how] : v; };

upd('Every new task → a NEW', { q: "every new task to new agent !!! · no sub agents!!! all tasks to new agents always every small task! remember", w: '18:24, 19:57', said: 6,
  why: 'Repeated 19:57 ("all tasks to new agents always every small task") after the orchestrator spent minutes working itself; 19:50 by voice: "Just delegate."', src: 'handoff #1; delegate-to-fresh-agents; log 18:15, 18:24, 19:01, 19:50, 19:57' });
upd('Archive every agent', { q: 'only delegate and archive old agents · archive old sessions so that all sessions are under the sub orchestrators · archive old agents and fix ordering', w: '19:57, 20:04, 20:11, 21:47', said: 7,
  why: 'Asked again at 19:57, 20:04, 20:11 ("or archive") and 21:47.', src: 'handoff #2; three-layer-orchestration; log 19:57, 20:04, 20:11, 21:47' });
upd('All work goes to new visible sessions', { q: 'no sub agents!!! · what are you working on for 3 minutes you should only delegate · No one can create sub-agents', w: '19:12, 19:57, 21:42', said: 6,
  why: 'Said again 19:12 and 19:57 (the orchestrator ran 9-minute wait commands), and in the 21:42 three-layer rule.', src: 'no-subagents-anywhere; ORCHESTRATION-RULES.md; log 19:12, 19:57, 21:42' });
upd('Replies of 30–50 words', { r: 'Replies under 30 words, one change or decision each; detail in files', q: 'replies under 30w remember? · i don\'t read', w: '19:01, 20:28', said: 5,
  why: 'User 20:28: "replies under 30w remember?" and "i don\'t read".', src: 'handoff #3; replies-very-short; log 19:01, 20:28' });
ren('Replies of 30–50 words', 'Replies under 30 words', 'Lead with the one change or decision, under 30 words. No recaps, no agent lists. Detail goes in a file with a link.');
upd('No reply = not read', { said: 4, s: 'PART', w: '19:02, 19:06, 21:17', q: 'if i don’t react be louder if its important or decide yourself · remember if i don\'t respond on somehting mportant be louder',
  why: 'User had to remind at 21:17.', src: 'handoff #4; silence-means-unread; log 19:02, 19:06, 21:17' });
upd('One clean widget per reply', { said: 4, s: 'PART', w: '19:05, 19:09, 19:57', q: 'look at this mess - one clean widget please · this is good widget - clear, simple · keep your responses clear and use widgets like we talked before',
  why: 'Praised at 19:09 ("this is good widget"), reminded at 19:57 to use widgets again.', src: 'silence-means-unread (confirmed format); log 19:05, 19:09, 19:57' });
upd('Every brief has a check loop', { s: 'OK', why: 'AGENT-ONBOARDING.md "Finish properly" (19:05); briefs since then carry a loop and a check file (e.g. this frame\'s brief).' });
upd('Ask before Fable', { said: 4, w: '16:00, 16:06, 21:18, 21:42', q: 'fable is expensive so i\'d like to see which agents are using it · Yes, start Fable on the Dubinin exercise · both fable on medium',
  why: 'Fable yes given per task (21:18 Dubinin exercise); the two sub-orchestrators run Fable at medium by the user\'s 21:42 rule.', src: 'fable-for-hard-creative; three-layer-orchestration; log 21:18, 21:42' });
upd('Keep up to 10 agents busy', { s: 'SUP', why: 'Superseded 21:42 by the three-layer rule: two sub-orchestrators with 5 seniors each, the rest queued (board/QUEUE.md).', src: 'three-layer-orchestration; ORCHESTRATION-RULES.md' });
upd('Use the latest tech', { said: 2, w: '16:52, 20:28', q: 'so that we use all the latest tech · also use the science plugins to their fullest', why: 'Science plugins asked for at 20:28; installs now allowed (separate rule).', src: 'log 16:52, 20:28; research/TOOLS.md' });
ren('Use the latest tech', 'Use the latest tech', 'Use the tools top AI mathematicians use (research/TOOLS.md) and the science plugins to their fullest; install what is needed (see the installs rule).');
upd('Tool and explanation separate', { r: 'Tool and explanation separate: explanations in a side frame or behind a "tutorial" button with popups', said: 3, s: 'PART', w: '18:44, 19:00, 21:15',
  q: 'move out all explanations … so that I have it on the side · move explanations to "tutorial" butn with popups', why: 'Notes frames now sit beside most frames; 21:15 asks for a tutorial button with popups in the live status view.', src: 'board/declutter/RULES.md; log 18:44, 19:00, 21:15' });
ren('Tool and explanation separate', 'Tool and explanation separate', 'A frame keeps title, stamp, marks, labels, legend and controls; other text goes to its notes frame, or in interactive views behind a "tutorial" button that opens popups.');
upd('Ours and not ours', { r: 'Ours and not ours in very different styles, with a plain label; new discoveries clearly marked', said: 3, s: 'PART', w: '18:43, 19:50, 19:52',
  q: 'clearly label with very different style what is our discovery and not ours · The whole point of this is to find something that we\'ve discovered new · update labels so i can clearly see whats new novel discoveries',
  why: 'Broken at 19:49: F227 (a count of others\' work) was labelled ours; corrected by FINDINGS row F304.', src: 'log 18:43, 19:49–19:52; FINDINGS F304' });
upd('Live view: every current agent', { r: 'Live view: every current agent, what it works on, and what nobody works on, updated at once', said: 3, w: '18:23, 19:12', q: 'i want to always see live view of whats being worked on by which agent · live status should be updated with milisecond latency', src: 'log 18:23, 19:12; board/LIVE-STATUS.md' });
upd('Outdated but kept', { r: 'Outdated but kept → ARCHIVE label, red outline, moved out of the main view', said: 2, w: '18:29, 20:09', q: 'label for archive and red outline · moved to the right, or to the left of the bar, so it\'s not in the main view', why: 'board/ARCHIVE-CHECK.md (20:20): archive column at x −15960, 0 FAIL.', src: 'log 18:29, 20:09; board/ARCHIVE-CHECK.md' });
ren('Outdated but kept', 'Outdated but kept', 'Put ARCHIVE in the title, give it a red outline and move it to the archive column, out of the main view.');
upd('Marks & Channels style', { r: 'LiMA marketing look + Marks & Channels (Bertin) logic on every board; light text', said: 3, w: '16:04, 21:15, 21:17', q: 'use the lima marketing design system - the bertin system for style and system logic · adjust all boards byt he design systems',
  why: 'board/ds/hook.js applies the LiMA + Marks & Channels pass to every generated frame (live Rules frame carries it).', src: 'log 16:04, 21:15, 21:17; board/DESIGN-SYSTEM-MAP.md' });
ren('Marks & Channels style', 'LiMA marketing look', 'Require board/ds/hook.js in every frame generator: LiMA look for style, Marks & Channels (Bertin) for encoding logic. Light text.');
upd('Show what agents spent time on', { said: 4, s: 'PART', w: '19:00, 19:07, 20:07', q: 'per agent so i can play and see which tasks were being done at that time · show the task from which these were born … tasks that have no agents yet',
  why: 'Agent timeline V2 (newest on top, given-time marks, requests without agents) placed after 20:07; no reaction from you yet.', src: 'log 19:07, 20:07; board/TIMELINE-V2-CHECK.md' });
upd('All my rules and advice on the board', { s: 'OK', why: 'This frame; rebuilt 21:5x with the messages up to 21:47.' });
upd('Natural voice (Kokoro)', { r: 'Natural voice that also reads maths well: find a better TTS than Kokoro for maths', said: 6, s: 'UNK', w: '18:36, 19:00, 19:57', q: 'still robotic voice · get a better tts than kokoro that can talk in math terms',
  why: 'A maths-TTS session ran after 19:57; its outcome is not checked here.', src: 'log 18:01–19:57; deck/voiceover/' });
ren('Natural voice (Kokoro)', 'Natural voice that also reads maths', 'Record narration in a natural voice that pronounces maths correctly (better than Kokoro where possible), never the Windows voices. Listen-check with the PC muted (files, not speakers).');
upd('LinkedIn post: draft only', { s: 'SUP', why: 'Format superseded at 21:21: video with voiceover, short text, a resources link (rule below).' });
upd('Name sessions', { s: 'SUP', why: 'Superseded by "Category - Name" labels (19:16) and archiving finished sessions instead of renaming them.' });

const ins = (afterPrefix, x, how) => { const i = R.indexOf(f(afterPrefix)); R.splice(i + 1, 0, x); HOW[x.r.slice(0, 30)] = how; };
ins('All work goes to new visible sessions', { t: 'TOP', r: 'Three layers: executive → 2 sub-orchestrators (Fable, medium; 5 seniors each, queue after 10) → seniors (≤3 juniors) → juniors (≤15 min)',
  q: 'lets create three layers … working agents can orchestrate as well but only one level down and create max 3 sub workers … lowest level agents should not work for more than 15mins', w: '19:58, 21:42', said: 2, s: 'NEW',
  why: 'Set 21:42 (19:58: "create two orchestrators below you"). The tree is being built now.', src: 'ORCHESTRATION-RULES.md; three-layer-orchestration; log 19:58, 21:42' },
  ['ORCH', 'Executive only passes messages; sub-orchestrators only delegate (5 seniors each, extra tasks in board/QUEUE.md); a senior splits work over ~5 min into ≤3 juniors of ~5 min; juniors start nobody. Archive each after its file handoff. Ask the user for exceptions per task.']);
ins('Replace an agent', { t: 'AGENTS', r: 'Label every task, request and session "Category - Name" (one word, then ≤3)', q: 'all of my tasks/prompt should have clear <category 1w>-<name <3w>', w: '19:16', said: 1, s: 'PART',
  why: 'Session titles follow it; board/REQUEST-LABELS.json exists, but at 21:15 some live-status rows still read "request not labelled yet".', src: 'task-labels-and-sticky-controls; log 19:16' },
  ['ALL', 'Title sessions and label every request row "Category - Name"; reuse board/REQUEST-LABELS.json. Never show raw prompt text.']);
ins('Exploration, not proving', { t: 'AGENTS', r: 'No hooks (the goal was the only one allowed; then all removed)', q: 'the only allowed hook is the goal and it should be added to the board · and rm all hooks · stop hooks', w: '19:13, 20:00, 20:01', said: 3, s: 'OK',
  why: 'No hooks in ~/.claude/settings.json at 21:50; you cleared the goal at 20:01; a Goal frame is on the board.', src: 'log 19:13, 20:00, 20:01; project/Goal.dc.html' },
  ['ALL', 'Add no hooks to any settings file. Keep the current goal visible on the board (Goal frame).']);
ins('Keep my hand layout', { t: 'BOARD', r: 'All play controls sticky: visible while scrolling', q: 'all play controls should be sticky as i can\'t use them if i scroll · also the controls should be sticky', w: '19:17, 21:15', said: 2, s: 'PART',
  why: 'Asked again at 21:15 for the live status view; the "Board - Sticky Play Controls" session was working on it at 21:45.', src: 'task-labels-and-sticky-controls; log 19:17, 21:15' },
  ['BOARD', 'Play, scrub, sort and filter controls use position: sticky in the scrolling box (frames and decks); test by scrolling in Play.']);
ins('All play controls sticky', { t: 'BOARD', r: 'Nothing jumps: newest on top, stable order, slow 1 s transitions, finished agents stay (top 10 + long tail)',
  q: 'the newest agents should appear on top … not jumping around unpredictably · add smooth slow (1s) transistions … don\'t immediately hide agents that have finished … keep top 10 list plus longtail', w: '20:07, 21:15', said: 2, s: 'NEW',
  why: 'Given 20:07 and 21:15; the live status app change was in progress at 21:45.', src: 'log 20:07, 21:15' },
  ['BOARD', 'In live and timeline views: orchestrators pinned on top, newest items above older ones, order never reshuffles, moves animate over 1 s, finished items stay visible (10 most recent + collapsed long tail).']);
ins('Tool and explanation separate', { t: 'BOARD', r: 'Notes frames styled clearly differently from main frames', q: 'style all notes more differently from main boards', w: '19:12', said: 1, s: 'UNK',
  why: 'Not checked here.', src: 'log 19:12' },
  ['BOARD', 'Give every notes frame a distinct look (background, border, label "NOTES") so it can never be mistaken for a main frame.']);
ins('LinkedIn post: draft only', { t: 'DECKS · POST · PAPER', r: 'LinkedIn post as a video: voiceover, short text, one link to more resources; draft only', q: 'linkedin posts should have video with voiceover not images and shorter text + more resources link for detail (can be marked unfinished)', w: '21:21', said: 1, s: 'NEW',
  why: 'Post draft 5 (video, 1:29) filed for the board at ~21:55; not yet seen by you.', src: 'linkedin-post-format; log 21:21; board/LAYOUT-REQUESTS.md' },
  ['DECK', 'Never post. Make a short video with natural voiceover, a few lines of text and one "more resources" link (may be marked unfinished); say "conjecture" where it is one.']);
ins('New projects go in Desktop', { t: 'HOUSEKEEPING', r: 'Installs allowed: what the task needs, from the official source, logged first', q: 'allow/install everything you need', w: '20:26', said: 1, s: 'OK',
  why: 'tooling/INSTALLS.md has entries from 20:31 on (Lean proof clone, Dubinin PDFs, FFmpeg, puppeteer-core).', src: 'AGENT-ONBOARDING "Installs allowed"; log 20:26; tooling/INSTALLS.md' },
  ['ALL', 'Install from the official source only; write name, URL, size, why in tooling/INSTALLS.md first. Still ask before accounts, payments, uploads or system settings.']);

const ser = o => '{' + Object.entries(o).map(([k, v]) => k + ':' + JSON.stringify(v)).join(', ') + '}';
fs.writeFileSync(__dirname + '/rules-data.js', '// Every rule and piece of advice the user gave, by priority. Times: Vilnius, 8 Dec unless dated.\n// status: IGN, PART, NEW, OK, UNK, SUP (superseded). Rebuilt 21:50 by update-2150.js from rules-data.v2-1910.js.\nmodule.exports = [\n' + R.map(x => ' ' + ser(x)).join(',\n') + '\n];\n');
fs.writeFileSync(__dirname + '/how.js', '// Clarified instruction ("do this") and audience for each rule, keyed by the start of its text.\nmodule.exports = {\n' + Object.entries(HOW).map(([k, v]) => ' ' + JSON.stringify(k) + ': ' + JSON.stringify(v)).join(',\n') + '\n};\n');
console.log(R.length, R.filter(x=>x.s==='SUP').length);
