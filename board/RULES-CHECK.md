# Rules and advice frame: coverage check

> **Update 21:52 Vilnius ("Board - Rules Refresh" senior):** 51 → 59 rules (3 superseded). Sections A–D below use the **19:10 numbering**; section E and the frame use the new numbering. New data: `board/rules/update-2150.js` (applies tonight's changes to the 19:10 backups `rules-data.v2-1910.js`, `how.v2-1910.js`); generator `node board/rules/build-rules.js <out> <HH:MM> 5540`.

Built 2026-12-08 19:03, extended 19:10 Vilnius (orchestrator relayed the user, 19:06: "collect all my advice so far next to in a board in the same design board for future agents sorted and clarified"), by the "Board - Rules" session. Frame: `project/Rules.dc.html` (live version 1796749815-74ed, 51 items, each with a "DO · <who>" instruction for agents from `board/rules/how.js`). Data: `board/rules/rules-data.js` (each rule's evidence is in its `why` and `src` fields). Generator: `node board/rules/build-rules.js <out> <HH:MM> 4820`.

Rule numbers below are the numbers shown in the frame. Status marks: IGNORED (you complained and it still happens), PARTLY, NEW (given in the last hour, not yet tested), FOLLOWED, CAN'T TELL.

## Pass/fail tests and results

| Test | Result |
|---|---|
| Every memory file (13, excluding MEMORY.md) maps to at least one rule | PASS (table A) |
| Every user message in `archive/TRANSCRIPT.md` (msgs 1–121) maps to a rule or is marked one-off | PASS (table B) |
| Every user message in the orchestrator log after the transcript (16:38–19:07 Vilnius) maps to a rule or is marked one-off | PASS (table C) |
| The 8 "Top rules" of `orchestrator-handoff.md` lead the frame in their order (handoff 1, 2, 3, 4, 4b, 5, 6, 7, 8 = rules 1, 2, 4, 5, 8, 9, 10, 11, 12), with the 19:03–19:06 additions (3, 6, 7) placed beside the rules they sharpen | PASS |
| Advice audit items #1–41 and table C covered | PASS (table D) |
| Every item has a clarified "DO" line and an audience (orchestrator, every agent, board agents, decks) | PASS: the build throws if any item has no entry in `how.js` |
| Live file equals local build | PASS: v1 read back 19:09 (69,993 bytes); v3 published 19:10 from the same local file |
| Frame placed on the live canvas | PASS in canvas.json (x 3840, y 5471, 1200 × 4820, version 1796749815-74ed). Its title there still says "10 being ignored"; 11 is right, change requested. **Not seen rendered on the canvas** by me |
| Height | Measured 4,792 px with the real Inter font in the built-in browser; frame 4,820, no scrolling, no horizontal overflow |

## A. Memory files → rules

| Memory file | Rules |
|---|---|
| agent-briefs-check-loops | 8 |
| decks-voiceover-autoplay | 43, 44, 46 |
| delegate-to-fresh-agents | 1, 2, 3, 4, 13, 14, 15, 23, 24, 51 (its "fork a session with the right context" line conflicts with rule 1; the user's later words win) |
| design-board-rules | 25–38, 41 (its rule 4 "split long content into stacked parts" is superseded by rule 32) |
| dont-over-specify-briefs | 16 |
| fable-for-hard-creative | 10 |
| godel-project-exploration-stance | 17, 18, 22 |
| no-double-asking | 11 |
| projects-in-desktop-coding | 50 |
| replies-very-short | 4 |
| scheduled-rethinks | 19 |
| silence-means-unread | 5, 6, 7, 3 (updated 19:06: widget not question dialog, minimal widget with a reply box, links with every ask, one clean widget per reply, escalate or decide, orchestrator does no task work) |
| vilnius-local-time | 12 |

Also covered: `CLAUDE.md` (English) → 12; `orchestrator-handoff.md` only (your rules file, no memory file or message) → 9. Dropped on purpose: the old "reply in Japanese" line (you dropped it, msg 40 and 12-08).

## B. Transcript, user messages (times Vilnius = transcript UTC + 2)

| Msg | Time | Your words (short) | Rule |
|---|---|---|---|
| 1 | 15:32 | use the orchestrator design system | 3 |
| 4 | 15:34 | lets create a plan to investigate this | one-off |
| 7 | 15:41 | research proposal (pasted) | one-off (stance → 17) |
| 14 | 15:47 | accept all recommended … don't double ask | 11; decisions one-off |
| 19, 20, 22 | 15:56 | design artifact / design type / a board canvas | one-off (board exists) |
| 25 | 15:56 | 20000-mile-view strategy | one-off |
| 29 | 15:57 | you run this | one-off |
| 35 | 16:00 | fable is expensive … see which agents use it | 10 |
| 40, 41 | 16:04 | use these ideas and design systems for design board | 35, 41 |
| 44 | 16:04 | keep the Gödel board separate | 41 |
| 47 | 16:05 | graphs more visual; what agents work on, few words | 34, 29 |
| 54 | 16:06 | don't cut off … scroll vertically | 32, 33 |
| 58 | 16:06 | only use sonnet for dumb repetitive tasks | 10 |
| 60 | 16:10 | core in centre, fringe away | 36 |
| 64 | 16:10 | make them playable | 32 |
| 67 | 16:11 | handoff, archive old agents, sort insights, archives in tabs | 20, 2, 39, 38 |
| 72 | 16:12 | how they are connected, constituents | 36 |
| 75 | 16:12 | don't over specify if you don't know | 16 |
| 77 | 16:13 | see my graph: importance and relationships | 36 |
| 81 | 16:16 | up to 10 agents, no slop rampage | 13 |
| 86 | 16:19 | structured like website pages | 33 |
| 89 | 16:21 | any wins so far? | 22 |
| 91 | 16:22 | ask more clearly | 11 |
| 95 | 16:23 | see the lean code, not manage from above | 22 |
| 97 | 16:23 | decisions 1–3 | one-off (Fable yes → 10) |
| 100 | 16:27 | investigate Alpöge, mathpocalypse | one-off |
| 102 | 16:28 | whats this proven? | 22 |
| 105 | 16:32 | not trying to prove anything, goals keep updating | 17 |
| 108 | 16:34 | list of surprises should keep growing | 18 |
| 112 | 16:34 | not clear tab names | 38 |
| 115 | 16:35 | this is not archive | 38 |
| 118 | 16:37 | semiology Bertin | 34 |
| 121 | 16:38 | review everything i've said … follow my advice | one-off (audit; → 42) |

Messages 2, 3, 5, 6, 8–13, 15–18, 21, 23, 24, 26–28, 30–34, 36–39, 42, 43, 45, 46, 48–53, 55–57, 59, 61–63, 65, 66, 68–71, 73, 74, 76, 78–80, 82–85, 87, 88, 90, 92–94, 96, 98, 99, 101, 103, 104, 106, 107, 109–111, 113, 114, 116, 117, 119, 120 are the orchestrator's, images or command echoes.

## C. Orchestrator log after the transcript (`bdff118c…jsonl`, user messages and queued messages, Vilnius)

| Time | Your words (short) | Rule |
|---|---|---|
| 16:45 | linkedin post … with a visual result | 47 |
| 16:45 | not real post · in this design board · another tab perhaps | 47; placement one-off |
| 16:48 | real math research paper as a working draft | 48 |
| 16:52 | use all the latest tech | 21 |
| 16:52 | a bit broken, can't see if it's work in progress | 28 |
| 16:53 | post should include how I came up with the idea | 47 |
| 16:54 | update the handoff; track tokens for the price | 20, 49 |
| 16:57 | filter by the matrix; log / Elo-like scale | 39, 18 |
| 16:59 | agent to update all boards | one-off |
| 17:03 | explain the plan in a deck with voiceover, 3rd-year undergrad | 44, 45 |
| 17:04 | is this live? updated? | 28 |
| 17:04 | another presentation for these | one-off |
| 17:05, 17:06 | i moved these … moved these together | 27 |
| 17:07 | links to presentations instead of writing sources | 37 |
| 17:07 | i don't see the real research paper | 48 |
| 17:08 | time should be Vilnius | 12 |
| 17:09 | tokens and €200 subscription weekly window, not API | 49 |
| 17:10 | lean setup not finished? | one-off question |
| 17:11 | wrong time zone again | 12 |
| 17:51 | voiceover that plays automatically | 44 |
| 17:53 | update all boards | one-off |
| 17:53, 17:54 | nice voice not robotic; kokoro or google; we have kokoro | 43 |
| 17:57 | boards always full vertical, not scrolling | 32 |
| 17:58 | big links to presentations here too | 37 |
| 18:01 | still robotic voice | 43 |
| 18:15 | new agent per task, onboarding copy, don't fill context | 1, 14, 15 |
| 18:16 | links to results; don't be wordy | 23, 24 |
| 18:16–18:20 | one chronological record with sorting; merge (×6) | 30 |
| 18:23 | live view of what each agent works on | 29 |
| 18:24 | very few working | 13 |
| 18:24 | every new task to new agent !!! | 1 |
| 18:29 | archive label and red outline | 31 |
| 18:31 | not ok when a small bit is left to scroll | 32 |
| 18:34 | mock up a bar race / line race | one-off (→ 40) |
| 18:36 | still robotic voice | 43 |
| 18:37 | PCA of topics, 5 categories | one-off |
| 18:43 | very different style for ours and not ours | 26 |
| 18:44 | move explanations out of the tool | 25 |
| 18:46, 18:51 | update your handoff; re-read it yourself | 20 |
| 18:53 | time not tokens | 40 |
| 19:00 | still robotic; race should show agents, worked vs blocked | 43, 40 |
| 19:00 | still overcrowded; use more loops/goals for agents | 25, 8 |
| 19:01 | archive after task; new fresh agent with onboarding; sort my rules, this higher | 2, 1, 42 |
| 19:01 | i read at 50 words a minute | 4 |
| 19:02 | no reply = not read, loud with widgets; save all rules to the board | 5, 42 |
| 19:02 | widgets not questions | 5, 6 |
| 19:03 | add possibility to add custom reply, don't clutter widget | 6 |
| 19:03 | all agents should be new sessions not sub agents | 3 |
| 19:04 | always give links so i can see related info and agents | 7 |
| 19:05 | look at this mess - one clean widget please | 6, 5 |
| 19:06 | be louder if important or decide yourself; delegate all, don't work yourself | 5, 3 |
| 19:06 | collect all my advice … for future agents sorted and clarified | 42 (this frame) |
| 19:07 | not a race: per agent, playable, which tasks ran at that time; too small, no motion | 40 |
| 19:07 | create a few mockups of how it could look | one-off (→ 40) |

Not found in the log: your answers to question cards (every recorded card answer is "did not answer, sent a message instead"), which itself supports rule 5.

## D. Advice audit (`audit/ADVICE-AUDIT-1.md`)
Items 1–41 map to the rules through the transcript messages in table B. Table C of the audit: replies ≤30 words → 3; naming and DONE/ARCHIVE/BLOCKED renames → 49; new session per task → 1; live links → 21; English → 9; Desktop\coding → 48.

## Status evidence for the 11 marked IGNORED
1. New agent per task: you, 19:01, "its being ignored"; 18:24 "every new task to new agent !!!".
2. Archive after task: orchestrator still asked at 19:02 whether to archive 11 finished agents.
3. Sessions, not subagents: subagent hand-backs in the orchestrator log 16:50, 18:58, 18:59; you said it again 19:03 and 19:06.
4. Short replies: you, 19:01, "you're replying to a void".
6. One clean widget: you, 19:05, "look at this mess".
7. Links with every ask: you, 19:04, "i have no clue what you're asking".
13. Keep up to 10 busy: you, 18:24, "very few working".
25. Explanations aside: you, 19:00, "still clearly overcrowded … the explanation removal agent failed".
40. Agent race: you, 19:07, "this is not a race … impossible to see, too small, no motion".
43. Natural voice: "still robotic voice" at 18:01, 18:36 and 19:00.
51. DONE/ARCHIVE/BLOCKED renames: never done (audit table C); keep or drop is your call.

## Not done
- Not seen rendered on the live canvas. I did not edit `canvas.json`; the layout owner placed the frame and applied the height.
- Statuses are as of 19:05 and will go stale; rebuild from `rules-data.js` when they change.

## E. Your messages 19:07–21:47 Vilnius → rules (new numbering)

Sources: user and queued messages in the orchestrator logs `bdff118c…`, `5a23a174…`, `4c57d249…` (forks of one conversation, deduplicated), your direct session `e244a8d8…`, voice-call turns (19:47–19:51). Times are log UTC + 2. Not counted: image-only messages, "[Request interrupted]", the /goal command echo, Claude's voice replies, and other sessions' messages.

| Time | First words | Rule |
|---|---|---|
| 19:07 | this is not a race should be like this but per agent | 46 |
| 19:07 | create a few mockups of how it could look | one-off task (→ 46) |
| 19:09 | have an agent create a presentation how we could use this | one-off task (deck; → 49, 51) |
| 19:09 | this is good widget - clear, simple | 7 (status IGN → PART) |
| 19:10 | not clear | one-off (feedback on a screenshot; target unknown) |
| 19:12 | style all notes more differently from main boards | 29 (new) |
| 19:12 | live status should be updated with milisecond latency | 35 |
| 19:12 | no sub agents!!! | 3 |
| 19:13 | the only allowed hook is the goal and it should be added to the board | 20 (new) |
| 19:16 | all of my tasks/prompt should have clear <category 1w>-<name <3w> | 17 (new) |
| 19:17 | all play controls should be sticky as i can't use them if i scroll | 32 (new) |
| 19:47 | (voice) so did we discover something here? / with the refuted one? | one-off question |
| 19:48 | (voice) So how is it what's refuted? if it's already known? | one-off question |
| 19:48 | (voice) can we talk about the top three discoveries … S2 I2 | one-off question |
| 19:49 | (voice) talk about the F227 | one-off question |
| 19:49 | (voice) Why does it say that it's ours? | 30 |
| 19:50 | (voice) Yes, change it. The whole point of this is to find something … new | 30 |
| 19:50 | (voice) So what about F271, F273? / Yeah, Is it ours? / Are F271 and F273 ours? | one-off question (→ 30) |
| 19:50 | (voice) Just delegate. | 1, 3 |
| 19:51 | explain theorem J simply | one-off question |
| 19:52 | update labels so i can clearly see whats new novel discoveries | 30 |
| 19:52 | and set an agent to create a presentation on the j theorem | one-off task |
| 19:57 | and set another agent to get a better tts than kokoro … math terms | 49 |
| 19:57 | … keep your responses clear and use widgets like we talked before | 7, 5 |
| 19:57 | … what are you working on for 3 minutes you should only delegate and archive old agents | 3, 2 |
| 19:57 | and no sub agents!!! all tasks to new agents always every small task! remember | 1, 3 |
| 19:58 | create two orchestrators below you and hand tasks to them | 4 (superseded by its 21:42 form) |
| 20:00 | and rm all hooks | 20 |
| 20:01 | stop hooks | 20 |
| 20:02 | whats this | one-off question |
| 20:02 | do we have presentations about these | one-off question (→ 43) |
| 20:04 | archive old sessions so that all sessions are under the sub orchestrators | 2, 4 |
| 20:07 | create another board like this … newest agents should appear on top | 46, 33 (new) |
| 20:08 | So create those mockups on the board … Windows app … new style there | one-off task |
| 20:09 | mark all of the legacy versions as archive … red outline and moved | 37 |
| 20:11 | walk me through these | one-off question |
| 20:11 | or archive | 2 |
| 20:26 | allow/install everything you need | 58 (new) |
| 20:28 | i don't read | 5 |
| 20:28 | replies under 30w remember? | 5 |
| 20:28 | also use the science plugins to their fullest | 24 |
| 20:29 | empty | one-off (feedback on a screenshot) |
| 21:13 | is there novelty here? | one-off question (→ 30) |
| 21:15 | move explanations to "tutorial" butn with popups, and add smooth slow (1s) transistions … top 10 list plus longtail | 28, 33 |
| 21:15 | also the controls should be sticky and use the lima marketing design system | 32, 41 |
| 21:17 | use this one too | 41 (design system shown in a screenshot) |
| 21:17 | adjust all boards byt he design systems | 41 |
| 21:17 | and create a presentation on this too - remember if i don't respond … be louder | one-off task; 6 |
| 21:18 | Yes, start Fable on the Dubinin exercise | one-off decision (→ 11) |
| 21:21 | linkedin posts should have video with voiceover not images | 54 (new; 53 superseded) |
| 21:22 | (direct session) check this post - is it legit? research / do you know who wrote it? | one-off task |
| 21:24 | have an agents also create one numbephile style video … and one pbs spacetime style video | one-off task |
| 21:27 | and remove the info about me and claude from it and tokens, should just state the math | one-off (edit to the 21:24 videos/post; not read as a standing rule) |
| 21:42 | new rule none of your new agents or new orchestrators should create sub agents - lets create three layers | 4 (new), 3, 2, 11 |
| 21:42 | … create a handoff transcript of everything i've said … about orchestration … into a new design board | one-off task (the "Board - Orchestration Rules" session) |
| 21:47 | archive old agents and fix ordering | 2 |

Unmapped: none.

### Memory and rule files changed since 19:10
| File (time) | Rules |
|---|---|
| silence-means-unread (19:10, good-widget format) | 6, 7 |
| task-labels-and-sticky-controls (19:23) | 17, 32 |
| no-subagents-anywhere (19:58) | 3, 1 |
| linkedin-post-format (21:21) | 54 |
| three-layer-orchestration (21:43), ORCHESTRATION-RULES.md (~21:20) | 4, 14 superseded |
| AGENT-ONBOARDING.md "Installs allowed" (20:20), "Your place in the tree" (21:20) | 58, 4 |
| orchestrator-handoff.md (21:43) | read; nothing beyond the rules above |

### Status changes (new numbering)
- Superseded: 14 (up to 10 agents → rule 4), 53 (image post → 54), 59 (DONE/ARCHIVE renames → 17 and 2).
- IGN → PART: 7 (praised 19:09, reminded 19:57), 28 (notes frames exist; tutorial button asked 21:15), 30 (F227 mislabelled at 19:49, corrected by F304).
- IGN → CAN'T TELL: 49 (the request changed to a maths-capable voice; the TTS session's outcome not checked).
- NEW → PART: 6 (reminder 21:17). NEW → FOLLOWED: 9, 48.
- Still IGNORED: 1, 2, 3, 5, 8 (all repeated tonight except 8, which has no new evidence either way).
- New rules: 4, 17, 20, 29, 32, 33, 54, 58.

## F. Tests, 21:52 build

| Test | Result |
|---|---|
| Every user message 19:07–21:47 mapped (table E) | PASS: 56 rows, none unmapped |
| In-frame count equals rules | PASS: heading "all 59 (56 in force, 3 superseded)"; 59 rows |
| Canvas title count equals rules | see section G (canvas title is the layout owner's; requested in LAYOUT-REQUESTS.md) |
| Nothing cut off | Measured 5,505 px (headless Chrome, Geist loaded) → `$preview` and root 5540. Live canvas h is 4820 until the layout request is applied |
| No horizontal scroll | PASS: document width 1200, no element past 1200 px, no overflowing box |
| Stamp shows build time and sources | PASS: "Updated 21:5x Vilnius time · from your messages to 21:47 …, memory/*.md (17), ORCHESTRATION-RULES.md …" |
| Controls sticky | N/A: the Rules frame has no controls (static list) |
| Design system | PASS: built through board/ds/hook.js (LiMA + Marks & Channels pass marker present) |

## G. Publish and live check (21:53 Vilnius)

| Test | Result |
|---|---|
| Published once | PASS: version `1796759530-d5ac`, `project/Rules.dc.html` only (patch). Live file re-read: sha256 `7dfdfc75…` = local build |
| Other frames and canvas.json untouched | PASS: canvas.json sha `4656cc98…` unchanged |
| **Nothing cut off on the canvas** | **FAIL** until the layout request is applied: canvas h is still 4820, content 5,505, so rules **52–59** (keep PC silent … name sessions) fall below the frame edge |
| **Canvas title count** | **FAIL** until applied: title still says "all 51 … 11 being ignored"; should be "all 59 (56 in force, 3 superseded) … 5 being ignored now" |

Why not fixed: the publish reply said **0 publishes left today for this user** (resets in about 4 hours, ~01:50 Vilnius). The fix is the request at the end of `board/LAYOUT-REQUESTS.md` (h 4820 → 5540 and the title), for the layout owner once publishing works again. Not seen rendered on the live canvas by me.
