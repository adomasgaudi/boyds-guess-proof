# Findings frames: generator and publish notes (2026-12-08, Vilnius time)

`findings.js` rebuilds the findings frames from `FINDINGS.md`: every row, grouped by S × I cell (most notable first), and in part 1 a filterable matrix on the absolute log scales with the outside news (anchors from the FINDINGS.md scale tables) drawn in orange-bordered cells.

## Current mode: one scrolling frame (from 18:33 Vilnius)
The user's refined rule: long content goes in a normal-height frame that scrolls inside; never a frame that cuts off a small remainder. So:
- `node findings.js single 2400` writes `out/Findings.dc.html`: stamp, matrix, outside anchors, then all rows in a box that scrolls inside the 2400 px frame. No heights.json needed.
- Publish only `project/Findings.dc.html` (publish_files, patch mode, live version as base, long path form).
- Published 2026-12-08 18:34 Vilnius as version 1796747678-08a6. Layout applied by the layout session (version 1796747685-d733): h 2400, is_interactive, parts 2–3 removed, ValueSpaces at y 2520.
- Layout asked in `board/LAYOUT-REQUESTS.md`: Findings h 2400 plus `"is_interactive": true`; remove Findings-part2/part3 (entries and files). Until then the frame is 6524 px with an empty lower part and the two part frames still show the old static list.

## Filter behaviour
Click a cell, an S row label or an I column label; the list below shows just those rows, still grouped by cell. "All rows" resets; the second button hides or shows rows tagged as outside facts. Tested offline (component logic run in Node): all 264 rows, grouping, row/column/cell filters and the outside-facts toggle work.
On the canvas: the design type gives working controls and inner scrolling only to frames marked `is_interactive`; without it, use Play. Not seen live: in Claude in Chrome the canvas content stayed grey in every screenshot (cross-origin frame), so neither layout nor clicks were checked on the live canvas.

## Older stacked-parts mode (superseded)
`node findings.js measure` / `build <canvas.json>` split the list into full-height stacked parts using measured row heights (`out/heights.json`). Kept for reference only.

## Data note
The FINDINGS.md summary says nothing of ours reaches I2, but row F227 (kind `observed`) is rated S1 I2. The frame states this; the data is unchanged.

## Update 18:46 Vilnius: ours vs outside (generator `single.js`, replaces `findings.js single`)
- `node single.js 2400` → `out/Findings.dc.html`. Class from each row's Kind cell: `external` → outside fact (not ours); else `restatement` → ours, restating known work; else ours.
- Blue filled marks and an "OURS" pill = our own work; grey outlined marks and "OURS · RESTATES KNOWN WORK" = our restatements; orange dashed marks, tinted italic rows and "NOT OURS · OUTSIDE FACT" = outside. Outside items in the matrix are always text that says "not ours", never a bare count.
- The default view is "Ours only"; buttons switch to "Ours and outside facts" and "Outside facts only".
- Published as version 1796748368-1fb8. Seen live in Play view (#play-Findings) in Claude in Chrome: header counts, matrix, legend and list rendered; the view switch worked on click. Clicks in plain canvas view not tested.
- FINDINGS.md: appended F281, which flags F227 for re-rating, the out-of-date "Where we stand" summary (F271 and F273 are now S1 I2), and the duplicate numbers F265–F268.

## Update 18:58 Vilnius: decluttered (board/declutter/RULES.md)
Another session moved the explanations to `Findings-notes.dc.html` (built by `board/declutter/notes.js` from `board/declutter/specs/Findings.json`) at 18:56, live version 1796748801-1331. `single.js` now builds the same decluttered frame: the stamp ends `· notes ▶`; no intro paragraph, no legend sentence, no outside-news grid or "where we stand", no "scroll inside this box". Checked by diff against the live file: identical apart from the data rows and the stamp time. Do not add those blocks back; change the notes spec instead. Not republished (nothing to change).

## Update 20:00 Vilnius: audit corrections and "Ours and still new" (see board/FINDINGS-AUDIT.md)
- `single.js` reads cells from the right (F302 has stray pipes), primes a reused row number (F265′), and applies correction rows ("Audit sets Fxxx: kind `…`, S? I?", "Re-rates Fxxx: S? I?", "Corrects Fxxx: its kind is `…`"). Kinds containing "superseded" get the grey pill "OURS · SUPERSEDED, NOT NEW".
- New top box "Ours and still new" built from `status.json`: at most 5 rows, ranked by corrected S + I. The build fails if a listed row is not ours or is superseded.
- Check: `node verify-findings.js <Findings.dc.html>` must print ALL PASS. Run it on the local build and on the live file after every publish.
- Published as version 1796752591-038d.

## Update 20:03 Vilnius: six labels, opens on new discoveries
Labels: NEW · OUR DISCOVERY (status.json, novelty ok) / OURS · NOVELTY NOT YET CHECKED (status.json, novelty not ok) / OURS · BEATEN BY NEWER WORK / OURS · ROUTINE / OURS · RESTATES KNOWN WORK / NOT OURS · OUTSIDE FACT. D rows carry the label as index 7; the default view is 'novel'. Published as 1796752918-3935; Findings-notes edited in place (1796752961-48d5). Do not rebuild the notes from board/declutter/specs/Findings.json: it holds the old, wrong standing text.
