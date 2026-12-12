# Agent timeline version 2: check table

Checked 2026-12-08 20:19 Vilnius by "Board - Agent Timeline V2". Frame `AgentTimelineV2.dc.html` (1200 × 1600, list scrolls inside) and notes `AgentTimelineV2-notes.dc.html` (640 × 1000, dark notes style), published in artifact version 1796753903-29ad. Mockup A untouched. Placement requested in `board/LAYOUT-REQUESTS.md` (x −8760, y 16401, beside A).

Data: Claude Code session logs, 79 agent sessions 15:30–20:13, and 70 requests (68 typed to the orchestrator, your /goal at 16:38, your first chat). Generator `board/timeline/v2/`: requests2.js → labels2.js → prep2.js → build2.js, build-notes2.js. Play-through check: `node check2.js out/AgentTimelineV2.dc.html` runs the frame's own code from 15:30 to the end in 0.3-minute steps (as 1× Play), 965 steps.

| Check | Test | Result |
|---|---|---|
| No row jumps | at every step, each row's place changes only by the number of rows that newly appeared above it; no row ever disappears or swaps | PASS: 0 violations in 965 steps (max 120 rows) |
| Orchestrators pinned, newest on top | pinned rows first (Orchestrator, then Math and Presentation from 19:58); other rows in non-increasing time of appearance | PASS: 0 order violations |
| Every agent shows its parent request | every agent row (except the top orchestrator, which shows the latest request) has a "↳ Category - Name · HH:MM" line | PASS: 0 agents without a parent; 47 parents set by hand from briefs where "request current at dispatch" was wrong (e.g. the old mockups tagged 19:13–19:34 agents "Notes - Restyle") |
| Given-time marks | each given request's diamond shows on some row while it is in the window; dashed line from given to start on agent rows | PASS: 70 of 70 requests' marks shown |
| Requests with no agent | request rows (italic) appear at the minute given; show "sent to …" or "no agent yet" | PASS: up to 41 such rows; e.g. 20:00 "Setup - Remove all hooks", 20:09 "Board - Archive legacy frames", 20:11 "Sessions - Walk me through" |
| "worked / waited" minutes removed | no minute-count text on rows | PASS |
| Nothing cut off | in the browser with Inter loaded, every 1 min from 15:30 to the end: any text with ellipsis whose content overflows | first pass FAIL ("Docs - Refresh HANDOFF and STRATEGY"); names over 30 characters now 15 px; "sent to" lists capped at 2 names + "N more"; re-run: PASS, 0 overflows |
| No explanation inside the frame | frame text = stamp, title, controls, colour key, rows | PASS: all explanations in the notes frame (content 964 px in a 1000 px frame) |
| Play bar stays usable | controls sit above the scrolling list (sticky) | PASS locally |

## Not verified
- **Live canvas**: not seen. Claude in Chrome was not connected and the built-in browser is not signed in to claude.ai. Checked: the publish succeeded (version 1796753903-29ad) with the files above; the frame uses only constructs mockup A already uses live (sc-for, inline styles, the same Play logic). The frame is not placed until the layout keeper applies the request.
- Whether the real board runtime keeps the inner scroll position while playing (the local stand-in re-renders and resets it).
- Parent requests for 47 agents are my reading of their briefs and titles; the rule and the hand list are in `prep2.js` (OVR).

## Placement (20:2x Vilnius)
The layout keeper placed V2 at x −9880, y 9486, beside the Record, with its notes at x −8640, y 9486 (version 1796753994-6eb8). Sizes, the interactive flag and the titles are as requested. This is the main spot, not the spot I asked for beside A: per the user, via the orchestrator, mockups A, B and C moved to the Archive column (see board/ARCHIVE-CHECK.md). Not yet seen on the live canvas.
