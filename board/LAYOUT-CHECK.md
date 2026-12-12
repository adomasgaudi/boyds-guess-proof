# Layout check: LAYOUT-REQUESTS.md against the live canvas.json

Checked 20:03 Vilnius time against live version `1796752984-48b8` by the layout session (script `board/thmj/check.js`). Where a later request replaced an earlier one, the later value is expected. 0 FAIL.

| Request | Entry | Expected | Live | Result | Note |
|---|---|---|---|---|---|
| Findings 18:33 | `Findings.dc.html` | h 2400, is_interactive true, page now, w 1200, x 2200, y 0, title as requested | now x 2200 y 0 1200×2400 int | PASS | x 2200 from Declutter |
| Findings 18:33 | `Findings-part2.dc.html` | removed | absent | PASS |  |
| Findings 18:33 | `Findings-part3.dc.html` | removed | absent | PASS |  |
| Page 2 18:40 | `ResAlpoge.dc.html` | page research, x 0, y 0, h 1720 | research x 0 y 0 1200×1720 | PASS | h per Declutter |
| Page 2 18:40 | `ResMathpoc.dc.html` | page research, x 0, y 1880, h 1470 | research x 0 y 1880 1200×1470 | PASS | h per Declutter |
| Page 2 18:40 | `ResTools.dc.html` | page research, x 0, y 3500, h 1710 | research x 0 y 3500 1200×1710 | PASS | h per Declutter |
| Page 2 18:40 | `KnowLit-5zxt.dc.html` | page research, y 917, h 1870, title as requested | research x -1968 y 917 1200×1870 | PASS |  |
| Page 2 18:40 | `KnowCritique-rc69.dc.html` | page research, y 2907, h 1730 | research x -1968 y 2907 1200×1730 | PASS | h per Declutter |
| Page 2 18:40 | `KnowMath-aqvo.dc.html` | page research, x -3768, y 917, h 5660 | research x -3768 y 917 1200×5660 | PASS | per Declutter |
| Page 2 18:40 | `KnowExplore.dc.html` | page research, x -3768, y 6697 | research x -3768 y 6697 1200×1774 | PASS | y 6697 per Declutter (optional move up) |
| Lean/plan titles 18:45 | `Strategy.dc.html` | h 1690, title as requested | now x 200 y 1220 1200×1690 | PASS |  |
| Lean/plan titles 18:45 | `Timeline.dc.html` | x -1800, h 1900, title as requested | now x -1800 y 0 1200×1900 | PASS |  |
| Lean/plan titles 18:45 | `ValueSpaces.dc.html` | x 2200, y 2520, h 630, title as requested | now x 2200 y 2520 1200×630 | PASS |  |
| RecordRace 18:43/19:07 | `RecordRace.dc.html` | x 1800, y 5471, w 1200, h 2640, is_interactive true, page 1 (no key) | (page 1) x 1800 y 5471 1200×2640 int | PASS | final h from 19:07 |
| RecordRace 19:07 | `RecordRace-notes.dc.html` | x 3080, y 5471, w 640, h 1190, page 1 (no key) | (page 1) x 3080 y 5471 640×1190 | PASS |  |
| Paper 18:52 | `Paper.dc.html` | page paper, x 0, y 0, w 1200, h ≥ content 5512, is_interactive undefined | paper x 0 y 0 1200×5750 | PASS | h and y changed by hand after the 18:55 placement (no session records it; kept): h still above the measured content, parts stacked with 120 px gaps |
| Paper 18:52 | `Paper-part2.dc.html` | page paper, x 0, w 1200, h ≥ content 5511, 120 px under Paper.dc.html | paper x 0 y 5870 1200×5780 | PASS | h and y changed by hand after the 18:55 placement (no session records it; kept): h still above the measured content, parts stacked with 120 px gaps |
| Paper 18:52 | `Paper-part3.dc.html` | page paper, x 0, w 1200, h ≥ content 4493, 120 px under Paper-part2.dc.html | paper x 0 y 11770 1200×4890 | PASS | h and y changed by hand after the 18:55 placement (no session records it; kept): h still above the measured content, parts stacked with 120 px gaps |
| Paper 18:52 | `Paper-part4.dc.html` | page paper, x 0, w 1200, h ≥ content 5402, 120 px under Paper-part3.dc.html | paper x 0 y 16780 1200×5840 | PASS | h and y changed by hand after the 18:55 placement (no session records it; kept): h still above the measured content, parts stacked with 120 px gaps |
| RecordTopics 18:48 | `RecordTopics.dc.html` | x 0, y 7591, w 1200, h 1580, page 1 (no key), title as requested | (page 1) x 0 y 7591 1200×1580 | PASS |  |
| Declutter 18:53 | `Lean.dc.html` | x -3600, h 1700 | now x -3600 y 0 1200×1700 | PASS |  |
| Declutter 18:53 | `Lean-notes.dc.html` | x -2360, y 0, w 440, h 780 | now x -2360 y 0 440×780 | PASS |  |
| Declutter 18:53 | `Timeline-notes.dc.html` | x -560, y 0, w 440, h 740 | now x -560 y 0 440×740 | PASS |  |
| Declutter 18:53 | `Map-notes.dc.html` | x 1640, y 0, w 440, h 250 | now x 1640 y 0 440×250 | PASS |  |
| Declutter 18:53 | `Strategy-notes.dc.html` | x 1440, y 1220, w 440, h 800 | now x 1440 y 1220 440×800 | PASS |  |
| Declutter 18:53 | `Findings-notes.dc.html` | x 3440, y 0, w 440, h 1250 | now x 3440 y 0 440×1250 | PASS |  |
| Declutter 18:53 | `ValueSpaces-notes.dc.html` | x 3440, y 2520, w 440, h 370 | now x 3440 y 2520 440×370 | PASS |  |
| Declutter 18:53 | `AgentTimeline-dvew.dc.html` | x -3000, y 5471 | (page 1) x -3000 y 5471 1200×1860 | PASS | user moved to −3000 at ~19:12 |
| Declutter 18:53 | `AgentTimeline-dvew-notes.dc.html` | x -1760, y 5471, w 440, h 520 | (page 1) x -1760 y 5471 440×520 | PASS | follows the user's move; h per round 2 |
| Declutter 18:53 | `Record-notes.dc.html` | x 1240, y 5471, w 440, h 640 | (page 1) x 1240 y 5471 440×640 | PASS | h 640 (two topic lines) |
| Declutter 18:53 | `ResAlpoge-notes.dc.html` | page research, x 1240, y 0, w 440, h 370 | research x 1240 y 0 440×370 | PASS |  |
| Declutter 18:53 | `ResMathpoc-notes.dc.html` | page research, x 1240, y 1880, w 440, h 350 | research x 1240 y 1880 440×350 | PASS |  |
| Declutter 18:53 | `ResTools-notes.dc.html` | page research, x 1240, y 3500, w 440, h 470 | research x 1240 y 3500 440×470 | PASS |  |
| Declutter 18:53 | `KnowMath-aqvo-notes.dc.html` | page research, x -2528, y 917, w 440, h 540 | research x -2528 y 917 440×540 | PASS |  |
| Declutter 18:53 | `KnowExplore-notes.dc.html` | page research, x -2528, y 6697, w 440, h 290 | research x -2528 y 6697 440×290 | PASS | y follows KnowExplore |
| Declutter 18:53 | `KnowLit-5zxt-notes.dc.html` | page research, x -728, y 917, w 440, h 330 | research x -728 y 917 440×330 | PASS |  |
| Declutter 18:53 | `KnowCritique-rc69-notes.dc.html` | page research, x -728, y 2907, w 440, h 450 | research x -728 y 2907 440×450 | PASS |  |
| Declutter 18:53 | `Links-archive.dc.html` | page research, x -3080 | research x -3080 y 640 1800×230 | PASS |  |
| Declutter (notes) | `note:fringe-video` | x -4040 | x -4040 | PASS |  |
| Declutter (notes) | `note:title` | x -3600, maxW 7480 | x -3600, maxW 7480 | PASS |  |
| Declutter (notes) | `note:fringe-o4` | x 2200 | x 2200 | PASS |  |
| Declutter (notes) | `note:note-iacido` | x -1800, maxW 6840 | x -1800, maxW 6840 | PASS | maxW per 19:08 |
| Declutter (notes) | `note:note-jn3m1y` | x -3768, maxW 3480 | x -3768, maxW 3480 | PASS |  |
| Declutter (notes) | `note:post-title` | maxW 3400 | maxW 3400 | PASS |  |
| Declutter 2 19:06 | `RecordTopics-notes.dc.html` | x 1240, y 7591, w 440, h 1420, page 1 (no key) | (page 1) x 1240 y 7591 440×1420 | PASS |  |
| Declutter 2 19:06 | `Paper-notes.dc.html` | page paper, x 1240, y 0, w 440, h 270 | paper x 1240 y 0 440×270 | PASS |  |
| Declutter 2 19:06 | `PostDraft2.dc.html` | page post, x 1720 | post x 1720 y 0 1200×4900 | PASS |  |
| Declutter 2 19:06 | `PostDraft-notes.dc.html` | page post, x 1240, y 0, w 440, h 1400 | post x 1240 y 0 440×1400 | PASS |  |
| Declutter 2 19:06 | `PostDraft2-notes.dc.html` | page post, x 2960, y 0, w 440, h 1390 | post x 2960 y 0 440×1390 | PASS |  |
| Rules 19:06/19:09 | `Rules.dc.html` | x 3840, y 5471, w 1200, h 4820, page 1 (no key), title as requested | (page 1) x 3840 y 5471 1200×4820 | PASS |  |
| Timeline mockups 19:14/19:25 | `TimelineMockA.dc.html` | w 1200, h 1424, is_interactive true, page 1 (no key), title as requested | (page 1) x 3534 y 12386 1200×1424 int | PASS | (user moved; position not checked) |
| Timeline mockups 19:14/19:25 | `TimelineMockB.dc.html` | w 1200, h 1550, is_interactive true, page 1 (no key), title as requested | (page 1) x 240 y 12323 1200×1550 int | PASS | (user moved; position not checked) |
| Timeline mockups 19:14/19:25 | `TimelineMockC.dc.html` | w 1200, h 2248, is_interactive true, page 1 (no key), title as requested | (page 1) x 1840 y 12255 1200×2248 int | PASS | (user moved; position not checked) |
| Timeline mockups 19:14 | `TimelineMock-notes.dc.html` | x 3080, y 8231, w 640, h 1500, page 1 (no key) | (page 1) x 3080 y 8231 640×1500 | PASS |  |
| Goal 19:17 | `Goal.dc.html` | page now, x -880, y -1580, w 1600, h 920, page-1 order #1, title as requested | now x -880 y -1580 1600×920 | PASS | first among page-1 entries in order (order is global; page 2, 5, 6 entries come first) |
| Goal 19:17 | `Goal-notes.dc.html` | page now, x 760, y -1580, w 440, h 1100, page-1 order #2, title as requested | now x 760 y -1580 440×1100 | PASS |  |
| Claude Science deck 19:23 | `Links-science.dc.html` | page research, x 0, y 5330, w 1200, h 220 | research x 0 y 5330 1200×220 | PASS |  |
| Claude Science deck 19:23 | `Links-science-team.dc.html` | x 5160, y 5471, w 1200, h 220, page 1 (no key) | (page 1) x 5160 y 5471 1200×220 | PASS |  |
| GoalSrc 19:22/19:24 | `GoalSrc-PRIOR-ART-3.dc.html` | page now, x -5320, y 0, w 1000, h 1600, is_interactive true, title as requested | now x -5320 y 0 1000×1600 int | PASS |  |
| GoalSrc 19:22/19:24 | `GoalSrc-REFEREE-SN.dc.html` | page now, x -5320, y 1720, w 1000, h 1600, is_interactive true, title as requested | now x -5320 y 1720 1000×1600 int | PASS |  |
| GoalSrc 19:22/19:24 | `GoalSrc-POST-DRAFT-3.dc.html` | page now, x -5320, y 3440, w 1000, h 1600, is_interactive true, title as requested | now x -5320 y 3440 1000×1600 int | PASS |  |
| GoalSrc 19:22/19:24 | `GoalSrc-PREPRINTS-CHECK.dc.html` | page now, x -5320, y 5160, w 1000, h 1600, is_interactive true, title as requested | now x -5320 y 5160 1000×1600 int | PASS |  |
| Theorem J deck 19:59 | `Links-thmJ-goal.dc.html` | page now, x -2200, y -1580, w 1200, h 240 | now x -2200 y -1580 1200×240 | PASS | beside the Goal (top of page 1) |
| Theorem J deck 19:59 | `Links-thmJ-src.dc.html` | page now, x -5320, y -620, w 1000, h 260 | now x -5320 y -620 1000×260 | PASS | top of the referee / preprints source column |
| Theorem J deck 19:59 | `Links-thmJ-paper.dc.html` | page paper, x 1240, y 390, w 1200, h 240 | paper x 1240 y 390 1200×240 | PASS | paper page, under Paper-notes |

| Scope | Test | Live | Result |
|---|---|---|---|
| Board-wide | no overlaps (per page) | none | PASS |
| Board-wide | `order` lists every boards entry once | yes (64 / 64) | PASS |
| Board-wide | no frame over 8000 px | none | PASS |

**Not seen live:** Claude in Chrome was not connected at 20:04 (two tries), and the built-in browser is not signed in to claude.ai, so the canvas was not looked at. All checks above are on the live canvas.json only. The Claude Science tile's live file links to https://claude.ai/artifact/YCz9kiWEEX2tUBrt65xEkR with a 30 px title in a 1200 × 220 frame (read from the file, not seen); both decks exist (`get_artifact`, 20:02).

**20:20 update:** rows for RecordRace, RecordRace-notes, TimelineMockA/B/C, TimelineMock-notes, AgentTimeline-dvew(-notes) and NeedsYou are superseded by the archive move (version 1796753994-6eb8); their check is in `board/ARCHIVE-CHECK.md` (all PASS).
