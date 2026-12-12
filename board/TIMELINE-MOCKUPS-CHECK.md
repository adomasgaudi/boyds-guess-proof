# Agent timeline mockups: check table

Checked 19:19 Vilnius, 8 Dec, on the live board (Claude in Chrome, Play view), artifact version 1796750326-fe3e. Live file hashes match board/timeline/out/. Data: Claude Code session logs, 65 agent sessions, 15:30–19:15 (board/timeline/extract-tl.js → prep.js → build-mockups.js).

| Frame | Placed on canvas | Animates in Play | Readable at frame size | Real data | No explanation in frame | Result |
|---|---|---|---|---|---|---|
| TimelineMockA (moving window) | yes, x 1800 y 8231, 1200×1424 | yes: Replay ran 16:00 → 16:18 in 5 s, window slid, rows came and went | yes: names 17 px, tasks 15 px, clock 44 px | yes: e.g. 16:18 Review One "waiting for you · 2 min", Lean Setup "waiting for an agent · 8 min" | yes: stamp, title, controls, colour key only (36 words) | PASS |
| TimelineMockB (desks) | yes, x 1800 y 9775, 1200×1440 | yes: 16:06 → 16:34, cards appeared, turned done, bands changed colour | yes: name 19 px, state band 15 px caps, task 15 px | yes: e.g. 16:34 O-4 Attempt (Fable) 10 min waiting for you, Lean Setup 37 min waited | yes (35 words) | PASS |
| TimelineMockC (whole day) | yes, x 1800 y 11335, 1200×2220 | yes: 16:00 → 16:37, bars grew, running rows turned bold with task text | first pass FAIL (13 px rows); rows enlarged to 28 px / 15 px text, re-checked at 100 %: PASS | yes: all 65 agents, same grid | yes (32 words) | PASS |
| TimelineMock-notes | yes, x 3080 y 8231, 640×1500 | static | first pass: h2 headings rendered tiny; changed to 18 px headings, republished | n/a | holds all explanations | PASS |

Known limits (in the notes frame): minute grid; subagents count inside their parent; commands without a description show as "runs a command"; finished-then-messaged agents show the gap as waiting.

## Round 2: request labels and sticky play bar (19:28 Vilnius, live version 1796750805-00ba)

User (via the orchestrator): every request shown gets "<Category 1 word> - <name ≤3 words>", never raw text or "[screenshot]"; play controls must stay usable when scrolling.

| Check | A | B | C | How checked |
|---|---|---|---|---|
| Request label shown per agent, Category - name form | PASS (bold before the task, e.g. "Voice - Use Kokoro") | PASS (bold line under the name) | PASS (bold before the task after the clock line) | live Play view; local render at 18:05 / 18:25 |
| No raw request text or "[screenshot]" anywhere | PASS | PASS | PASS | frames show only labels from board/REQUEST-LABELS.json; make-labels.js rejects any label not "Word - ≤3 words" |
| Play bar sticks to the top while scrolling | PASS | PASS | PASS (still playing 16:05 → 16:11 while scrolled) | live Play view, Fill mode, scrolled down |
| Frame sizes applied | 1424 | 1550 | 2248 (y 11445) | canvas.json in version 1796750805-00ba |

- `board/REQUEST-LABELS.json`: all 59 requests to the orchestrator (15:32–19:12), with label, category, name, minute and agents. Screenshot requests were named from the image or the orchestrator's reply (e.g. 19:03 "Post - Start draft three", 19:12 "Notes - Restyle, no subagents"). Built by `board/timeline/req/make-labels.js`.
- Agents with no request label: the two first chats (before the orchestrator) and sessions started after 19:12 (requests after 19:12 are not in the table yet).
- Notes frame: new "Request labels" paragraph; content 1178 px in a 1500 px frame; dark notes style kept.
