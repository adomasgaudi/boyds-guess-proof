# Declutter check: tool in the frame, explanations in the notes frame beside it

Written 2026-12-08 19:08 Vilnius time by "Board - Declutter round 2". Scheme and pass rule: `board/declutter/RULES.md`.

**Pass** means that in the live published file, rendered to text (`board/declutter/r2/dump.js`), no block explains (method, sources beyond file names in the stamp, how-to-read, caveats, "built by", long captions, commentary). What stays: title, short stamp, controls, compact legends, data, labels, list items, and the ours-vs-outside labels. Every moved fragment was checked word for word against its notes frame (`verify.js`: missing 0).

All files were re-read live at **19:07 Vilnius** (version 1796749547-ee0f). For the five frames changed in round 2, the live file is byte-identical to the checked output.

| Frame | Fragments moved (round 1 + round 2) | Notes frame | Passes | Checked live (Vilnius) |
|---|---|---|---|---|
| Map | 2 + 0 | Map-notes | yes | 19:07 |
| Timeline | 10 + 0 | Timeline-notes | yes | 19:07 |
| Strategy | 13 + 0 | Strategy-notes | yes | 19:07 |
| Lean | 10 + 0 | Lean-notes | yes | 19:07 |
| Findings | 14 + 0 | Findings-notes | yes | 19:07 |
| ValueSpaces | 3 + 0 | ValueSpaces-notes | yes | 19:07 |
| NeedsYou | 0 + 0 | none (nothing to move) | yes | 19:07 |
| AgentTimeline (archive) | 4 + 1 (archive banner explanation) | AgentTimeline-dvew-notes | yes | 19:07 |
| Record | 7 + 0 | Record-notes | yes | 19:07 |
| RecordTopics | 0 + 17 | RecordTopics-notes (new) | yes | 19:07 |
| ResAlpoge | 3 + 0 | ResAlpoge-notes | yes | 19:07 |
| ResMathpoc | 3 + 0 | ResMathpoc-notes | yes | 19:07 |
| ResTools | 4 + 0 | ResTools-notes | yes | 19:07 |
| KnowMath | 6 + 0 | KnowMath-aqvo-notes | yes | 19:07 |
| KnowLit | 3 + 0 | KnowLit-5zxt-notes | yes | 19:07 |
| KnowCritique | 4 + 0 | KnowCritique-rc69-notes | yes | 19:07 |
| KnowExplore | 2 + 0 | KnowExplore-notes | yes | 19:07 |
| PostDraft (post 1) | 0 + 14 | PostDraft-notes (new) | yes | 19:07 |
| PostDraft2 (post 2) | 0 + 14 | PostDraft2-notes (new) | yes | 19:07 |
| Paper, part 1 | 0 + 3 (banner) | Paper-notes (new) | yes | 19:07 |
| Paper, parts 2–4 | 0 | none | yes (paper body only, plus a "Part n of 4" line) | 19:07 |
| Links tiles (4) | 0 | none | yes (link tiles; "links open in Play or full screen" kept as the control's label) | 19:07 |
| **RecordRace** | 0 | none | **no** | 19:07 |

## What fails, and why

**RecordRace** was not edited: the brief reserved it for the session fixing it ("Board - Record Race Mockup"). The live file (19:05 build) still has a 271-character stamp with method and "built by" text, a subtitle sentence, the how-to line ("On the canvas this frame shows the end of the day…"), a 489-character method paragraph under section 1, the section 2 description, and the "What else could be raced" section. The move list is in `board/DECLUTTER-NOTES.md` §4. A notes frame would go at x 3040 (40 px right of the race frame).

## Judgement calls (kept in the tool)
- Stamps keep the time and the source file names (the board rule: every frame says when and from what). Some, like KnowMath's and Strategy's, are long lists of files.
- Section headings with a channel legend, such as "· bar = how far the literature already answers it", count as compact legends.
- Post text, the paper body, figures and their labels are the content, so they stay. The "How sure" swatch labels and status labels in the posts mark ours vs outside, so they stay too.
- The ARCHIVE banner keeps "ARCHIVE · superseded by the Record frame next to it", because of the user's archive rule.

## Not done or not verified
- Placement of the new notes frames and the height change are filed in `board/LAYOUT-REQUESTS.md` ("Declutter round 2") for the Layout Keeper. Until it applies them, the new notes frames sit wherever the editor auto-places them.
- Frames that got shorter (both posts, RecordTopics and Paper part 1) keep their old heights, so there is empty space at the bottom. They were not measured.
- Not looked at on the live canvas in a browser. This check reads the live files.
- If these generators are rerun, they put the text back: `board/topics/build-frame.js` (RecordTopics) and `paper/build-html.js` (the paper banner). The round 1 generators are listed in `board/HANDOFF.md` §8.
- Working files are in `board/declutter/r2/` (live copies, outputs, specs, per-frame reports, and the final live dumps in `final/`).
