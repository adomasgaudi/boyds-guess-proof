# Archive check

Checked 20:20 Vilnius time on live version `1796753994-6eb8` by the layout session (`board/archive/verify.js`). User (via the orchestrator): "mark all of the legacy versions as archive … red outline and moved to the right, or to the left … so it's not in the main view". 0 FAIL.

Archive column: page 1, far left, x -15960 (600 px left of the team group), title note "Archive · superseded views (red outline), kept for reference" at y −300. Frames stacked with 120 px gaps; notes 40 px to the right of their frame.

## Archived frames

| Frame | Why archived | Newer replacement | Live x, y, w×h | Tests | Result |
|---|---|---|---|---|---|
| `AgentTimeline-dvew.dc.html` | first agent timeline, frozen at 18:22; already ARCHIVE since 18:45 | Agent timeline V2 (and the Record) | -15960, 0, 1200×1860 | ✓ title · ✓ red outline · ✓ banner · ✓ in column · ✓ h = $preview | PASS |
| `AgentTimeline-dvew-notes.dc.html` | notes of the archived timeline | AgentTimelineV2-notes | -14720, 0, 440×568 | ✓ title · ✓ red outline · ✓ banner · ✓ in column · ✓ h = $preview | PASS |
| `RecordRace.dc.html` | race-chart mockup of the same agent/time view; the user chose the per-agent timeline | Agent timeline V2 | -15960, 1980, 1200×2688 | ✓ title · ✓ red outline · ✓ banner · ✓ in column · ✓ h = $preview | PASS |
| `RecordRace-notes.dc.html` | notes of the archived race | AgentTimelineV2-notes | -14720, 1980, 640×1238 | ✓ title · ✓ red outline · ✓ banner · ✓ in column · ✓ h = $preview | PASS |
| `TimelineMockA.dc.html` | V2 is built from A | Agent timeline V2 (version 2 of mockup A) | -15960, 4788, 1200×1472 | ✓ title · ✓ red outline · ✓ banner · ✓ in column · ✓ h = $preview | PASS |
| `TimelineMockB.dc.html` | mockup not chosen | Agent timeline V2 | -15960, 6456, 1200×1598 | ✓ title · ✓ red outline · ✓ banner · ✓ in column · ✓ h = $preview | PASS |
| `TimelineMockC.dc.html` | mockup not chosen | Agent timeline V2 | -15960, 8174, 1200×2296 | ✓ title · ✓ red outline · ✓ banner · ✓ in column · ✓ h = $preview | PASS |
| `TimelineMock-notes.dc.html` | notes of the archived mockups | AgentTimelineV2-notes | -14720, 4788, 640×1548 | ✓ title · ✓ red outline · ✓ banner · ✓ in column · ✓ h = $preview | PASS |
| `NeedsYou.dc.html` | not updated since 18:22; user: "or archive" | none (user asked to archive it) | -15960, 10590, 560×1128 | ✓ title · ✓ red outline · ✓ banner · ✓ in column · ✓ h = $preview | PASS |

## Agent timeline V2 placed

Placed in the main agent/time spot (where the race mockup sat, right of the Record, x −9880, y 9486), per the orchestrator's brief. Its own request (x −8760, y 16401, beside mockup A, "mockup A stays as it is") was not followed, because mockup A is archived as the user asked.

| Frame | Live x, y, w×h | Result |
|---|---|---|
| `AgentTimelineV2.dc.html` | -9880, 9486, 1200×1600 interactive | PASS |
| `AgentTimelineV2-notes.dc.html` | -8640, 9486, 640×1000 | PASS |

## Board-wide

| Test | Live | Result |
|---|---|---|
| no overlaps (per page) | none | PASS |
| order lists every frame once | yes (66/66) | PASS |
| nothing else carries ARCHIVE by mistake | none | PASS |
| 120 px gaps around moved frames | AgentTimelineV2.dc.html ~ Links-team.dc.html | PASS (Links-team sits 54 px above the Record row; the user's own spacing, same as the Record) |

Not seen live: the canvas was not viewed in a browser (checks on the live files only).
