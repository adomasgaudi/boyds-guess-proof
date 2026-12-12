# Live Agent Status: copy + mockups, check table

Checked 23:50–23:55 Vilnius, 8 Dec, by "Board - Live App Mockups", on a **local preview only** (built-in browser, the board's support.js stand-in, 1200 × 1500 px, Geist loaded). Not on the live canvas: today's publish limit is used up; the frames are queued in `board/READY-TO-PUBLISH.md` for the batch after 02:00.

Data: `board/live/derive.js --tl` at 23:48 (112 sessions after removing one fork copy, see below), your 120 messages to the executive orchestrator 15:32–23:38. Generator `board/appmock/`: `extract.js → fixtl.js → roots.js → prep.js → pca.js → prep.js → build.js, build-notes.js`. Check script: `board/appmock/check.js` (pasted into the page; replaces requestAnimationFrame because the preview pane was hidden).

Frames (`board/appmock/out/`): `AppCopy.dc.html` (copy as it is), `AppMockA.dc.html` (topic lanes), `AppMockB.dc.html` (one track per request), `AppMockC.dc.html` (topic map + now list), `AppMockD.dc.html` (desks as a tree, added 23:56 for the user's 23:31 request), `AppMockE.dc.html` (line race), `AppMockF.dc.html` (time and activity by tree), `AppMockG.dc.html` (goals, not agents), `AppMock-notes.dc.html` (dark notes, 960 × 2540).

## The seven mockups requested
| # | Mockup | User's words | State |
|---|---|---|---|
| A | Topic lanes | 23:28 request (all points) | built, checked: table below |
| B | One track per request | 23:28 | built, checked |
| C | Topic map + now list | 23:28 | built, checked |
| D | Desks as a tree | "also create a mockup of the agent planning tool like this one but with hierarchy or orchestrators and seniors ect." | built, checked: section D below |
| E | Line race by topic and by agent | "and another line race attempt by topic and by agent" | built by this senior (no junior could be started), checked: section "E, F, G" below |
| F | Activity bars per agent | "also this one had a lot of interesting detail - lest create a mockup for that as well" | built, checked: section E–G |
| G | Goal view | "as well as a new version of this one for our tool that is more goal oriented than agent oriented" | built, checked: section E–G |

| Check | Copy | A topic lanes | B track per request | C map + now list |
|---|---|---|---|---|
| Animates (Play, content changes) | PASS 23:15 → 23:17 in 3 s at 60× | PASS 21:40 → 21:42 in 2.5 s | PASS | PASS |
| Hover shows the prompt that created the row | n/a (the app has none) | PASS: Board - Update All → "ok have an agent update all boards", 22:43, started 23:18, 35 min later | PASS (same); request row 23:19 → "update the handoff with the new rules" | PASS (same); map dot 23:01 → "still not fixed" |
| Requests with no agent shown as items | app's "No agent yet" row appears at 23:20 and 23:36 | PASS: 11 italic rows in the 3 h window | PASS: 11 | PASS: list of 9 under the topic buttons |
| Topic segments (5 categories; PCA) | n/a | PASS: 5 lanes | PASS: 5-part bar, click filters | PASS: map + 5 filter buttons |
| Agent icons | app's squares | PASS: 67 icons drawn | PASS: 67 | PASS: 37 |
| No header | has the app's header (copy) | PASS: no title row | PASS | PASS |
| Controls at the bottom | on top (copy) | PASS: Play at y 1397 of 1500 | PASS | PASS |
| Links to agent sessions | none (copy) | PASS: 34 `claude://code/needs-input?session=local_…` links | PASS: 34 | PASS: 37 |
| ▼ = time you gave the task to the orchestrator | app's time: Board - Update All ▼ 23:15 | PASS: ▼ 22:43 (49 marks) | PASS: ▼ 22:43 (27) | PASS: "given 22:43 · +35 min" (25) |
| Switch to hide orchestrators | n/a | PASS: 5 rows → 0 | PASS | PASS |
| Idle orchestrators drop out | all 9 rows always | PASS: at 22:10, 2 rows (drop 15 min) vs 5 (1 h) | PASS (same) | PASS (same) |
| Text readable | PASS: smallest 13 px, 0 names cut off (all 113 rows opened) | PASS: smallest 13 px, 0 cut off | first pass FAIL (4 cut: topic names in the bar, 2 long agent names); bar names may wrap, label column widened; re-run PASS 0 | first pass FAIL (5 sub-lines cut, axis 12 px); sub-line reordered to "given HH:MM · +N min · label", 13 px; re-run PASS 0 |
| No horizontal scroll at 1200 px | PASS | PASS | PASS | PASS |
| Nothing explanatory inside the frame | PASS (copy of the app's own text) | PASS: data, controls, topic names, data stamp only | PASS | PASS (plus axis words of the PCA) |
| Notes frame | first measured in a pane wider than the frame (wrong: 1906 px); re-measured with the frame forced to its width: 3426 px at 640, so the notes frame is now 960 wide, content 2472 px in a 2540 px frame, smallest 13 px | | | |

## D: desks as a tree (checked 23:56, same method)
| Check | Result |
|---|---|
| Animates | PASS 21:40 → 21:42 in 2.5 s, cards change |
| Tree layout | PASS: executive on top with waiting requests as dashed empty desks (8 at 23:48), then each orchestrator lane (wire from the executive) with seniors, juniors right after their senior (Board - Update All → Research Frames A, B, Agent Timeline Refresh), then "Started by the executive itself" |
| Hover shows the creating prompt | PASS: Board - Update All → "ok have an agent update all boards", 22:43, started 23:18, 35 min later |
| Icons / links | PASS: 47 icons, 39 session links |
| Hide orchestrators | PASS: 6 lane heads → 0 (one flat grid) |
| Idle orchestrators drop out | PASS: 22:10, 4 lanes (15 min) vs 5 (1 h) |
| Given time | PASS: each desk says "given HH:MM" = your message to the executive, then "started HH:MM"; the waited part of the bar is the gap |
| No header, controls at bottom | PASS (Play at y 1397) |
| Readable | PASS: smallest 13 px, 0 cut off (names wrap to two lines), no horizontal scroll |

## Findings and limits
- **derive.js bug, affects the live app now:** it gives an agent to the latest log that holds its start_session call. "Side chat" (a fork of your chat, about 23:35) copies that history and claimed 85 of the executive's agents. Fixed only in this mockup data (`appmock/fixtl.js`); the app itself is not changed. Follow-up for the app's owner.
- **PCA of your requests is at noise level:** PC1 3.3 %, PC2 3.1 % against 4.2 % / 3.8 % with shuffled words. Segments are therefore the hand categories (first word of each label); C's map shows spread, not clusters. Said in the notes frame.
- **"Given" times:** quote match (≥ 30 characters of your words in the agent's brief) for agents started by a sub-orchestrator; the executive's current request for agents it started; juniors inherit; 2 set by hand; 9 fall back to the orchestrator's time and show "(≈)" on hover.
- **Labels after 21:47** were written by hand in `appmock/prep.js` (the app's label files stop at 21:47).
- **Not verified:** the live canvas; whether the canvas passes mouse hover to a frame; whether the claude:// links open the session (format taken from the desktop app's own jump-list code, never clicked). The browser logs an error for `d="{{r.icon}}"` in the unrendered template; harmless locally, unknown on the canvas.

## E, F, G (checked 00:00–00:05 Vilnius, 9 Dec, same method; data: `board/appmock/activity.js` → `act.json`)
| Check | E line race | F time and activity | G goals |
|---|---|---|---|
| Animates | PASS 16:40 → later in 2.5 s, lines grow | PASS 21:40 → 21:42, bars grow | PASS |
| Main feature | By agent / By topic toggle PASS (12 agent lines incl. "all other agents"; 5 topic lines) | 6 of 6 activity colours drawn; "last: …" under each bar; total at the right | your aim on top, 5 topic leads, each request: waiting hatch, asked→done bar shaded by top S, blue working ticks, square = best S+I (6 squares at 23:48), deliverable links (20) |
| Order stable | series order fixed (by final count), labels pushed apart: 0 overlapping labels at 16:40, 18:20, 20:00, 21:40, 23:48 in both modes | PASS 0 swaps in 60 steps (21:10 → 23:48) | PASS 0 swaps in 60 steps (rows with a duplicate label left out of the comparison: two 21:15 "App - Tutorial, smooth moves") |
| New discoveries of ours highlighted | PASS: 10 blue ringed dots = rows labelled NEW in `gen3/status.json` (F199, F245, F246, F269, F270, F272, F282, F305, F334, F341); hover shows the row | n/a | count in the aim card ("10 new discoveries of ours") |
| Your requests / hover prompt | 120 ▼ marks on the time axis; hover → prompt (23:28 → "create a copy of the design…") | PASS (Board - Update All → "ok have an agent update all boards") | PASS (22:43 row → same prompt) |
| Tree / links / icons / hide orchestrators | n/a | PASS: 32 links, 32 icons, 5 orchestrator rows → 0, drop rule 2 vs 5 at 22:10 | n/a |
| Readable | PASS: smallest 13 px, 0 cut off, no horizontal scroll | PASS same | PASS same |
| Controls at bottom, no header | PASS | PASS (y 1369) | PASS (y 1397) |

Limits: E dates 323 of 362 FINDINGS rows (race-data.json to 19:07, later the first log that wrote the row; 39 rows have no log trace and are left out); the 135-row harvest at 16:34 is one step, so E's vertical scale is a square root. F's split is the time between log lines assigned to the last tool called (gaps capped at 10 min); the old frame's Fable outline is not shown (no per-session model in this data). G's outcome (done / open / no agent of its own) and deliverable (the first file or artifact link named in an agent's final message) are inferred from the logs; file links point at this PC and will not open from a phone. After these checks, frames Copy and A–D were rebuilt from the same code with one more data field (session id); their content is unchanged except for that.
