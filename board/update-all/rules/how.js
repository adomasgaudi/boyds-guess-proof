module.exports = {
 "Every new task → a NEW": [
  "ORCH",
  "Start a new session with start_session for every new task. Brief it from AGENT-ONBOARDING.md. Send only corrections to its own unfinished task back to an old session."
 ],
 "Archive every agent": [
  "ORCH",
  "When a session's task is done and its files are checked, archive it the same turn (issue the call twice if the hook rewrites it)."
 ],
 "All work goes to new visible sessions": [
  "ORCH",
  "Never use Agent-tool subagents. The orchestrator does no searching, reading or editing itself (only rules and status files), so it can answer at once."
 ],
 "No reply = not read": [
  "ORCH",
  "Anything not answered directly is unread: repeat it next turn. Important: louder. Reversible: decide yourself and say so in the widget."
 ],
 "One clean widget per reply": [
  "ORCH",
  "Reply = one visual widget (show_widget) + at most one line. One line and one small button per decision, a free-text reply box, no subtitles or counters. Not the question dialog."
 ],
 "Every ask links": [
  "ORCH",
  "Each decision row links to the file or board frame it is about and to the agent session doing it."
 ],
 "Every brief has a check loop": [
  "ORCH",
  "Each brief lists the full set to cover, a pass/fail test, \"re-check the live result and repeat until nothing fails\", and asks for a written check table."
 ],
 "Agents' reports are not proof": [
  "ORCH",
  "Open the file, the live artifact or the numbers before saying a task is done."
 ],
 "Ask before Fable": [
  "ORCH",
  "Fable only after the user says yes to that task. Judgment work on Opus (pin claude-opus-5-5); Sonnet only for mechanical work. Show every agent's model; Fable rows stand out."
 ],
 "Ask each question once": [
  "ALL",
  "One decision per row, plain words, no project codes, say what yes does. Never the same question twice in one turn."
 ],
 "English everywhere": [
  "ALL",
  "Write in English. Take times from the system clock (date) and show them in Vilnius time, labelled; convert UTC logs."
 ],
 "Keep up to 10 agents busy": [
  "ORCH",
  "When agents finish, start the next ready, clearly scoped tasks without being asked. Never start an agent without a clear task."
 ],
 "Never assume an agent knows": [
  "ORCH",
  "Keep AGENT-ONBOARDING.md current; every brief starts by pointing at it."
 ],
 "Replace an agent": [
  "ORCH",
  "Check get_usage on long sessions; before ~250K tokens have it write a handoff and start a fresh one."
 ],
 "Briefs pass my words": [
  "ORCH",
  "Quote the user's words and the goal; mark your own suggestions as optional guesses."
 ],
 "Exploration, not proving": [
  "ALL",
  "Follow what is true and interesting; a negative result is a result; never bend a finding to fit a goal; update the goal line."
 ],
 "Findings list keeps growing": [
  "ALL",
  "Append every finding to FINDINGS.md, dull and negative ones too, rated on its absolute S and I scales."
 ],
 "Regular rethink sessions": [
  "ORCH",
  "Start a fresh rethink session at each phase change or when results change the picture."
 ],
 "Keep the handoff current": [
  "ORCH",
  "Update orchestrator-handoff.md and HANDOFF.md whenever the state changes, so a new orchestrator can start cold."
 ],
 "Show the real Lean code": [
  "ORCH",
  "When a result lands, show its statement, formula or code in the reply, and say what is new in plain words."
 ],
 "Working links right away": [
  "ALL",
  "Post the link or file path in your first minutes; link each result so the user can check it."
 ],
 "Don't be wordy": [
  "ALL",
  "Cut every sentence that does not carry a fact. Applies to frames too."
 ],
 "Ours and not ours": [
  "ALL",
  "Our findings and outside facts in clearly different styles with a plain label, on the board, decks, posts and paper."
 ],
 "Keep my hand layout": [
  "BOARD",
  "Read the live artifact right before each publish; change content in place; only the layout owner edits canvas.json."
 ],
 "Every frame shows when": [
  "BOARD",
  "Stamp line on every frame: time from the clock, sources, and whether work is still in progress."
 ],
 "Live view: every current agent": [
  "BOARD",
  "Keep the Record's live status in step with board/STATUS.md: who works on what, who waits, what nobody works on."
 ],
 "Frames that show the same thing": [
  "BOARD",
  "One frame per subject, chronological, with sort and filter controls instead of a second frame."
 ],
 "Height: a page shows all": [
  "BOARD",
  "Set the height to the measured content. A list of hundreds scrolls in one normal-height interactive frame. Never cut off a small remainder."
 ],
 "Frames like web pages": [
  "BOARD",
  "Page-like width (about 1200), readable text, content flowing down; never horizontal scroll."
 ],
 "Real visuals with Bertin": [
  "BOARD",
  "Encode real quantities (time taken, difficulty, value) with size, position, value; legend; no rows of identical boxes; no invented data."
 ],
 "Mind-map layout": [
  "BOARD",
  "Core frames in the centre, related ones clustered, fringe ones further out; no overlaps."
 ],
 "Sources as clickable links": [
  "BOARD",
  "Links, not file names, wherever a host exists; a big link strip to the decks and paper beside every group."
 ],
 "Plain tab names": [
  "BOARD",
  "Page names say what is on them; the archive holds condensed findings, not agent lists."
 ],
 "Findings sorted and filtered": [
  "BOARD",
  "Findings frame: S × I matrix that filters the list on click."
 ],
 "Show what agents spent time on": [
  "BOARD",
  "Per agent, playable: press play and see which tasks ran at each moment, request → done, worked vs waiting, big enough to read, with motion. Topics as a toggle."
 ],
 "Gödel board stays its own artifact": [
  "BOARD",
  "Gödel frames go on this board; other new boards go in the Workspace artifact."
 ],
 "All my rules and advice on the board": [
  "ALL",
  "When the user gives a rule, add it here and to memory the same turn."
 ],
 "Every deck has voiceover": [
  "DECK",
  "Each slide gets a recorded clip that starts by itself in Present mode (deck/voiceover/)."
 ],
 "Decks clear and simple": [
  "DECK",
  "One idea per slide, a real visual, every term explained for a third-year maths undergraduate."
 ],
 "Keep my PC silent": [
  "ALL",
  "Never play audio out loud while building or testing; mute."
 ],
 "LinkedIn post: draft only": [
  "DECK",
  "Never post. Drafts say \"conjecture\" where it is one, carry the honest caveat, a visual result and the origin story."
 ],
 "A real, publishable research paper": [
  "DECK",
  "Keep paper/ as a working draft in journal form; state unverified claims as claims; never submit."
 ],
 "Cost as tokens": [
  "ALL",
  "Quote cost in tokens and as a share of one weekly window of the €200 plan (cost/), never API prices."
 ],
 "New projects go in Desktop": [
  "ALL",
  "Create every new project folder under Desktop\\coding."
 ],
 "Name sessions": [
  "ORCH",
  "Title sessions \"<Project> - <task>\". The DONE / ARCHIVE / BLOCKED renaming was never applied: ask the user whether to keep it."
 ],
 "Replies under 30 words": [
  "ALL",
  "Lead with the one change or decision, under 30 words. No recaps, no agent lists. Detail goes in a file with a link."
 ],
 "Use the latest tech": [
  "ALL",
  "Use the tools top AI mathematicians use (research/TOOLS.md) and the science plugins to their fullest; install what is needed (see the installs rule)."
 ],
 "Tool and explanation separate": [
  "BOARD",
  "A frame keeps title, stamp, marks, labels, legend and controls; other text goes to its notes frame, or in interactive views behind a \"tutorial\" button that opens popups."
 ],
 "Outdated but kept": [
  "BOARD",
  "Put ARCHIVE in the title, give it a red outline and move it to the archive column, out of the main view."
 ],
 "LiMA marketing look": [
  "BOARD",
  "Require board/ds/hook.js in every frame generator: LiMA look for style, Marks & Channels (Bertin) for encoding logic. Light text."
 ],
 "Natural voice that also reads maths": [
  "DECK",
  "Record narration in a natural voice that pronounces maths correctly (better than Kokoro where possible), never the Windows voices. Listen-check with the PC muted (files, not speakers)."
 ],
 "Three layers: executive → 2 su": [
  "ORCH",
  "Executive only passes messages; sub-orchestrators only delegate (5 seniors each, extra tasks in board/QUEUE.md); a senior splits work over ~5 min into ≤3 juniors of ~5 min; juniors start nobody. Archive each after its file handoff. Ask the user for exceptions per task."
 ],
 "Label every task, request and ": [
  "ALL",
  "Title sessions and label every request row \"Category - Name\"; reuse board/REQUEST-LABELS.json. Never show raw prompt text."
 ],
 "No hooks (the goal was the onl": [
  "ALL",
  "Add no hooks to any settings file. Keep the current goal visible on the board (Goal frame)."
 ],
 "All play controls sticky: visi": [
  "BOARD",
  "Play, scrub, sort and filter controls use position: sticky in the scrolling box (frames and decks); test by scrolling in Play."
 ],
 "Nothing jumps: newest on top, ": [
  "BOARD",
  "In live and timeline views: orchestrators pinned on top, newest items above older ones, order never reshuffles, moves animate over 1 s, finished items stay visible (10 most recent + collapsed long tail)."
 ],
 "Notes frames styled clearly di": [
  "BOARD",
  "Give every notes frame a distinct look (background, border, label \"NOTES\") so it can never be mistaken for a main frame."
 ],
 "LinkedIn post as a video: voic": [
  "DECK",
  "Never post. Make a short video with natural voiceover, a few lines of text and one \"more resources\" link (may be marked unfinished); say \"conjecture\" where it is one."
 ],
 "Installs allowed: what the tas": [
  "ALL",
  "Install from the official source only; write name, URL, size, why in tooling/INSTALLS.md first. Still ask before accounts, payments, uploads or system settings."
 ],
 "One agent per task": [
  "ORCH",
  "Start exactly one agent for each task that is given and ready. Never start agents just to fill the five slots. Orchestrators read only what they need to brief, then delegate."
 ],
 "Explain at 12th-grade level": [
  "DECK",
  "Explain directly, technically, at 12th-grade level: who found it, when, and where the word comes from. No metaphors, no analogies, not childish."
 ],
 "Narration easy on the ear": [
  "DECK",
  "Spoken text: short sentences, even pace, no numbers or formulas (they go on the slide or screen)."
 ],
 "Videos state only the mathematics": [
  "DECK",
  "In videos, captions and voiced posts: only the mathematics. Nothing about the user, Claude, AI agents, how the work was done, tokens or cost."
 ]
};
