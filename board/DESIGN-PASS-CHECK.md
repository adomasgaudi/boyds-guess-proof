# Design pass check: every current frame against the design-system map

Checked 21:46 Vilnius time on the LIVE files of version 1796759111-ef51 (published 21:45 Vilnius by this session; every one of the 57 files byte-identical to what was sent). Words: visible text of each frame compared with the pre-pass live version 1796757418-ded5.

Checklist: `board/DESIGN-SYSTEM-MAP.md` §3. Automated by `board/ds/check.js` (L1 tokens, L2 fonts, E5 decoration, E6 hues, E8 dark notes, words unchanged); E1–E4 and E7 judged by hand from each frame's legend and markup, recorded in `board/ds/encodings.json`. Archived frames (red outline) were left as they are, by design.

| Frame | Page | Kind | Encoding (mark → channels) | L1 tokens | L2 Geist | E5 no decoration | E6 hues | E7 ours/not ours | E8 notes dark | Words same | Height (content / frame) | Result |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| AgentTimelineV2-notes | now | text | notes (dark) | ✓ | ✓ | ✓ | 1 (blue) | n/a | ✓ | ✓ | Inter 706 → Geist 706 / frame 1000 | **PASS** |
| AgentTimelineV2 | now | chart | one row per agent session, a bar per working stretch: x position and length (aligned) → time and duration; fill hue → working = blue, waiting on you = red, done = ink, idle = soft grey, Fable/outside = orange; tick mark → when you gave the task | ✓ | ✓ | ✓ | 3 (blue, orange, red) | distinct (hue + dashed border + words) | ✓ | ✓ | scrolls inside (interactive) | **PASS** |
| Findings-notes | now | text | notes (dark) | ✓ | ✓ | ✓ | 2 (blue, orange) | n/a | ✓ | ✓ | Inter 661 → Geist 661 / frame 1250 | **PASS** |
| Findings | now | chart | one row per finding; matrix cells (interlocking) for S x I: matrix position → surprise S (x) x importance I (y), absolute log scales; cell luminance (blue ramp) → number of findings in the cell; badge hue + border texture → ours (blue, solid) vs not ours (orange, dashed); badge text → novelty class | ✓ | ✓ | ✓ | 1 (orange) | distinct (hue + dashed border + words) | ✓ | ✓ | scrolls inside (interactive) | **PASS** |
| Goal-notes | now | text | notes (dark) | ✓ | ✓ | ✓ | 1 (blue) | n/a | ✓ | ✓ | Inter 602 → Geist 602 / frame 1100 | **PASS** |
| Goal | now | chart | one tick per hook check (unconstrained): x position → time of the check (aligned axis 16:38 -> latest); fill hue → met (blue) / not met (red), with the words MET / NOT MET; checklist box shape → done (ticked) / missing (empty) | ✓ | ✓ | ✓ | 2 (blue, red) | n/a | ✓ | ✓ | Inter 799 → Geist 795 / frame 920 | **PASS** |
| GoalSrc-POST-DRAFT-3 | now | text | read-only copy of a source file | ✓ | ✓ | ✓ | 0 () | n/a | ✓ | ✓ | scrolls inside (interactive) | **PASS** |
| GoalSrc-PREPRINTS-CHECK | now | text | read-only copy of a source file | ✓ | ✓ | ✓ | 0 () | n/a | ✓ | ✓ | scrolls inside (interactive) | **PASS** |
| GoalSrc-PRIOR-ART-3 | now | text | read-only copy of a source file | ✓ | ✓ | ✓ | 0 () | n/a | ✓ | ✓ | scrolls inside (interactive) | **PASS** |
| GoalSrc-REFEREE-SN | now | text | read-only copy of a source file | ✓ | ✓ | ✓ | 0 () | n/a | ✓ | ✓ | scrolls inside (interactive) | **PASS** |
| KnowCritique-rc69-notes | research | text | notes (dark) | ✓ | ✓ | ✓ | 1 (blue) | n/a | ✓ | ✓ | Inter 312 → Geist 312 / frame 450 | **PASS** |
| KnowCritique-rc69 | research | chart | one square per review finding: size (area) → severity: fatal / serious / minor; fill → fixed vs open | ✓ | ✓ | ✓ | 2 (blue, red) | n/a | ✓ | ✓ | Inter 1632 → Geist 1633 / frame 1730 | **PASS** |
| KnowExplore-notes | research | text | notes (dark) | ✓ | ✓ | ✓ | 1 (blue) | n/a | ✓ | ✓ | Inter 224 → Geist 224 / frame 290 | **PASS** |
| KnowExplore | research | text | table of explorations with status words | ✓ | ✓ | ✓ | 2 (blue, red) | n/a | ✓ | ✓ | Inter 1724 → Geist 1724 / frame 1774 | **PASS** |
| KnowLit-5zxt-notes | research | text | notes (dark) | ✓ | ✓ | ✓ | 1 (blue) | n/a | ✓ | ✓ | Inter 285 → Geist 285 / frame 330 | **PASS** |
| KnowLit-5zxt | research | chart | one row per claim checked for novelty: luminance step → known -> partly known -> not found; dashed outline → unread, needs library access | ✓ | ✓ | ✓ | 1 (blue) | n/a | ✓ | ✓ | Inter 1834 → Geist 1835 / frame 1870 | **PASS** |
| KnowMath-aqvo-notes | research | text | notes (dark) | ✓ | ✓ | ✓ | 1 (blue) | n/a | ✓ | ✓ | Inter 400 → Geist 400 / frame 540 | **PASS** |
| KnowMath-aqvo | research | chart | one block per result, grouped by source file: spatial region → source file; fill value/hue → proved / checked in Lean / restatement / conjecture | ✓ | ✓ | ✓ | 2 (blue, red) | n/a | ✓ | ✓ | Inter 5535 → Geist 5536 / frame 5660 | **PASS** |
| Lean-notes | now | text | notes (dark) | ✓ | ✓ | ✓ | 1 (blue) | n/a | ✓ | ✓ | Inter 509 → Geist 509 / frame 780 | **PASS** |
| Lean | now | text | status list (pass counts as text, mono numbers) | ✓ | ✓ | ✓ | 2 (blue, red) | n/a | ✓ | ✓ | Inter 1648 → Geist 1650 / frame 1700 | **PASS** |
| Links-archive | research | text | link tiles | ✓ | ✓ | ✓ | 0 () | n/a | ✓ | ✓ | Inter 195 → Geist 159 / frame 230 | **PASS** |
| Links-now | now | text | link tiles | ✓ | ✓ | ✓ | 0 () | n/a | ✓ | ✓ | Inter 195 → Geist 159 / frame 230 | **PASS** |
| Links-research | research | text | link tiles | ✓ | ✓ | ✓ | 0 () | n/a | ✓ | ✓ | Inter 195 → Geist 159 / frame 230 | **PASS** |
| Links-science-team | now | text | link tile, outside-facts style (orange, dashed) | ✓ | ✓ | ✓ | 1 (orange) | distinct (hue + dashed border + words) | ✓ | ✓ | Inter 183 → Geist 183 / frame 220 | **PASS** |
| Links-science | research | text | link tile, outside-facts style (orange, dashed) | ✓ | ✓ | ✓ | 1 (orange) | distinct (hue + dashed border + words) | ✓ | ✓ | Inter 183 → Geist 183 / frame 220 | **PASS** |
| Links-team | now | text | link tiles | ✓ | ✓ | ✓ | 0 () | n/a | ✓ | ✓ | Inter 195 → Geist 159 / frame 230 | **PASS** |
| Links-thmJ-goal | now | text | link tile, ours style (blue) | ✓ | ✓ | ✓ | 1 (blue) | distinct (hue + dashed border + words) | ✓ | ✓ | Inter 183 → Geist 183 / frame 240 | **PASS** |
| Links-thmJ-paper | paper | text | link tile, ours style (blue) | ✓ | ✓ | ✓ | 1 (blue) | distinct (hue + dashed border + words) | ✓ | ✓ | Inter 183 → Geist 183 / frame 240 | **PASS** |
| Links-thmJ-src | now | text | link tile, ours style (blue) | ✓ | ✓ | ✓ | 1 (blue) | distinct (hue + dashed border + words) | ✓ | ✓ | Inter 183 → Geist 183 / frame 260 | **PASS** |
| Map-notes | now | text | notes (dark) | ✓ | ✓ | ✓ | 1 (blue) | n/a | ✓ | ✓ | Inter 225 → Geist 225 / frame 250 | **PASS** |
| Map | now | chart | one node per workstream or result (unconstrained box): size → importance; fill value/hue → done = ink, live = blue, needs you = red; border texture → dashed grey = closed or dropped; spatial region → cluster (how we got here, live lead, settled) | ✓ | ✓ | ✓ | 2 (blue, red) | n/a | ✓ | ✓ | Inter 1100 → Geist 1100 / frame 1100 | **PASS** |
| Paper-notes | paper | text | notes (dark) | ✓ | ✓ | ✓ | 2 (blue, red) | n/a | ✓ | ✓ | Inter 285 → Geist 285 / frame 270 (already over before this pass; layout owner told) | **PASS** |
| Paper-part2 | paper | text | paper, part 2 (document) | ✓ | ✓ | ✓ | 2 (blue, red) | n/a | ✓ | ✓ | – | **PASS** |
| Paper-part3 | paper | text | paper, part 3 (document) | ✓ | ✓ | ✓ | 2 (blue, red) | n/a | ✓ | ✓ | – | **PASS** |
| Paper-part4 | paper | text | paper, part 4 (document) | ✓ | ✓ | ✓ | 2 (blue, red) | n/a | ✓ | ✓ | – | **PASS** |
| Paper | paper | text | paper, part 1 (document, maths as SVG) | ✓ | ✓ | ✓ | 2 (blue, red) | n/a | ✓ | ✓ | Inter 5567 → Geist 5568 / frame 5750 | **PASS** |
| PostDraft-notes | post | text | notes (dark) | ✓ | ✓ | ✓ | 1 (blue) | n/a | ✓ | ✓ | Inter 900 → Geist 899 / frame 1400 | **PASS** |
| PostDraft | post | text | post draft (document) with one image | ✓ | ✓ | ✓ | 2 (blue, red) | n/a | ✓ | ✓ | Inter 6702 → Geist 6678 / frame 4800 (already over before this pass; layout owner told) | **PASS** |
| PostDraft2-notes | post | text | notes (dark) | ✓ | ✓ | ✓ | 1 (blue) | n/a | ✓ | ✓ | Inter 882 → Geist 882 / frame 1390 | **PASS** |
| PostDraft2 | post | text | post draft (document) with figures drawn from its own numbers | ✓ | ✓ | ✓ | 2 (blue, red) | n/a | ✓ | ✓ | Inter 6640 → Geist 6568 / frame 4900 (already over before this pass; layout owner told) | **PASS** |
| Record-notes | now | text | notes (dark) | ✓ | ✓ | ✓ | 1 (blue) | n/a | ✓ | ✓ | Inter 515 → Geist 515 / frame 640 | **PASS** |
| Record | now | chart | one row per request, decision or agent task: x position and length → start time and minutes on a shared 15:30-21:00 axis; status mark shape/fill → done / partly / running / open / closed / can't tell; left bar hue → topic (5 hues); letter → kind Q / D / A | ✓ | ✓ | ✓ | 5 (blue, orange, green, violet, pink) | n/a | ✓ | ✓ | scrolls inside (interactive) | **PASS** |
| RecordTopics-notes | now | text | notes (dark) | ✓ | ✓ | ✓ | 1 (blue) | n/a | ✓ | ✓ | Inter 765 → Geist 765 / frame 1420 | **PASS** |
| RecordTopics | now | chart | bars (one per topic) and points (one per row) in a PCA map: bar length (fixed band) → rows per topic; point position → first two principal components; hue → topic (5 hues, same as Record) | ✓ | ✓ | ✓ | 5 (blue, red, green, violet, pink) | n/a | ✓ | ✓ | Inter 1261 → Geist 1265 / frame 1580 | **PASS** |
| ResAlpoge-notes | research | text | notes (dark) | ✓ | ✓ | ✓ | 1 (blue) | n/a | ✓ | ✓ | Inter 285 → Geist 285 / frame 370 | **PASS** |
| ResAlpoge | research | chart | one point per dated event on a vertical timeline: y position → date; size (area) → importance; fill vs outline → read in a primary source vs press only | ✓ | ✓ | ✓ | 2 (blue, red) | n/a | ✓ | ✓ | Inter 1631 → Geist 1632 / frame 1720 | **PASS** |
| ResMathpoc-notes | research | text | notes (dark) | ✓ | ✓ | ✓ | 1 (blue) | n/a | ✓ | ✓ | Inter 285 → Geist 285 / frame 350 | **PASS** |
| ResMathpoc | research | chart | one point per dated event on a vertical timeline: y position → date; size (area) → importance; fill / texture → fact vs unchecked claim vs weak source | ✓ | ✓ | ✓ | 1 (red) | n/a | ✓ | ✓ | Inter 1448 → Geist 1448 / frame 1470 | **PASS** |
| ResTools-notes | research | text | notes (dark) | ✓ | ✓ | ✓ | 1 (blue) | n/a | ✓ | ✓ | Inter 346 → Geist 346 / frame 470 | **PASS** |
| ResTools | research | chart | one row per group or tool; gap bars: bar length (fixed band) → gap between their setup and ours; fill vs outline → practitioner report vs vendor claim | ✓ | ✓ | ✓ | 2 (blue, red) | distinct (hue + dashed border + words) | ✓ | ✓ | Inter 1649 → Geist 1648 / frame 1710 | **PASS** |
| Rules | now | chart | one row per rule; one stacked bar for the totals: y position → priority rank; segment length → count per state; hue → being ignored = red, followed = ink, other = soft | ✓ | ✓ | ✓ | 2 (blue, red) | n/a | ✓ | ✓ | Inter 4595 → Geist 4595 / frame 4820 | **PASS** |
| Strategy-notes | now | text | notes (dark) | ✓ | ✓ | ✓ | 1 (blue) | n/a | ✓ | ✓ | Inter 627 → Geist 627 / frame 800 | **PASS** |
| Strategy | now | chart | points on one number line (the constant), plus result rows: x position (aligned) → value of the constant (0.15-0.45); fill → proved = ink, conditional on the conjecture = blue outline, outside result = orange; text label → source and year | ✓ | ✓ | ✓ | 2 (blue, orange) | distinct (hue + dashed border + words) | ✓ | ✓ | Inter 1670 → Geist 1654 / frame 1690 | **PASS** |
| Timeline-notes | now | text | notes (dark) | ✓ | ✓ | ✓ | 1 (blue) | n/a | ✓ | ✓ | Inter 544 → Geist 544 / frame 740 | **PASS** |
| Timeline | now | chart | one bar per event, rows = workstreams: x position (aligned) → time of day, Vilnius; y region → workstream; fill value/hue → done = ink, turning point, dropped = soft grey, running = blue | ✓ | ✓ | ✓ | 2 (blue, red) | n/a | ✓ | ✓ | Inter 1875 → Geist 1876 / frame 1900 | **PASS** |
| ValueSpaces-notes | now | text | notes (dark) | ✓ | ✓ | ✓ | 1 (blue) | n/a | ✓ | ✓ | Inter 285 → Geist 285 / frame 370 | **PASS** |
| ValueSpaces | now | chart | one square per (value space, property) cell: shape → yes = filled square, no = outlined square, open = blue dot, not applicable = grey dash; position → row = property, column = value space | ✓ | ✓ | ✓ | 2 (blue, orange) | n/a | ✓ | ✓ | Inter 596 → Geist 598 / frame 630 | **PASS** |

## Bug found after publishing (22:05 Vilnius) and its fix

- The first pass rewrote the quotes around "IBM Plex Mono", which broke the scripts of **Record, Findings and AgentTimelineV2** (buttons dead; reported by "Board - Sticky Play Controls", who fixes those three in their own publish) and left malformed SVG `font-family` attributes in **Strategy, Timeline, PostDraft, PostDraft2** (text still shows; the monospace fallback is lost). Those seven rows above were PASS on the old checklist, which had no script-syntax test; they FAIL until the fixes are live.
- Fixed in `board/ds/lima-pass.js` (only the family name is swapped, quotes untouched) and the checklist gained a script-syntax test (`board/ds/jscheck.js`): every inline script of all 57 frames, rebuilt with the fixed pass, parses.
- **Not published:** the board hit the daily publish cap (200, resets 02:00 Vilnius). Ready to send, patch mode: `board/ds/out2/{Strategy,Timeline,PostDraft,PostDraft2,PostDraft5}.dc.html` (PostDraft5 is a new frame from the post session, restyled; not yet placed on the canvas). Do not send Record, Findings, AgentTimelineV2, RecordRace: the sticky-controls session owns that fix.
- Frames built by other sessions after 21:45 (Goal, Goal-notes, Map, Map-notes, Rules, GoalSrc-HE-LEG, GoalSrc-KAPPA-BOUND, GoalSrc-POST-DRAFT-5) came out of hooked generators already in the LiMA style; their scripts parse and they have no broken attributes.
