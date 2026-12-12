# Notes style check: notes frames look unlike main frames

Written 2026-12-08 19:19 Vilnius time by "Board - Notes style". User, looking at a notes frame: "style all notes more differently from main boards".

**The style (one for every `*-notes.dc.html`):** Marks & Channels **dark theme** (tokens.json, theme `dark`): surface `#141519`, ink `#ecebe6`, ink-muted `#a2a4ac`, rule `#34363d`, links sky `#8acdf2`, the "not ours" orange becomes cat-2 dark `#f0b23a`, red becomes cat-4 dark `#f07a2a`. Plus a hatched 16 px strip across the top (Bertin's texture channel) and section labels in IBM Plex Mono uppercase. Main frames stay on the light surface `#fbfaf7`. Only colours and type change; no word added or removed; sizes (`$preview`, root height) unchanged.

**Tool:** `board/declutter/notes-style.js` (module, or `node board/declutter/notes-style.js <files>`; idempotent, marks the root `data-notes-style="dark-1"`). Hooked into every generator that writes a notes frame: `declutter/notes.js` (all 440 px notes frames), `race/split-notes.js` (RecordRace-notes), `timeline/build-notes.js` (TimelineMock-notes). The Goal frame's owner applied it to Goal-notes themselves.

**Pass test, per frame:** (1) the live file has the `dark-1` marker, dark surface and no light surface colour; (2) its visible text, tags stripped, is identical to the pre-restyle live file (word check); (3) its main frame's root is the light surface `#fbfaf7`.

Published 19:15 Vilnius (version 1796750145-e8ae). Re-read live 19:16 (all 21 byte-identical to what I published) and again 19:18 (version 1796750310-9a59 / 1796750326-fe3e: 20 unchanged; TimelineMock-notes republished by its owner, Goal-notes new, both already in the style).

| Notes frame | Page | Main frame | Style live | Words (before → after) | Main frame light | Pass |
|---|---|---|---|---|---|---|
| AgentTimeline-dvew-notes | now | AgentTimeline-dvew (archive) | yes | 129 → 129, text identical | yes | **yes** |
| Findings-notes | now | Findings | yes | 429 → 429, text identical | yes | **yes** |
| Lean-notes | now | Lean | yes | 245 → 245, text identical | yes | **yes** |
| Map-notes | now | Map | yes | 50 → 50, text identical | yes | **yes** |
| Record-notes | now | Record | yes | 161 → 161, text identical | yes | **yes** |
| RecordRace-notes | now | RecordRace | yes | 557 → 557, text identical | yes | **yes** |
| RecordTopics-notes | now | RecordTopics | yes | 477 → 477, text identical | yes | **yes** |
| Strategy-notes | now | Strategy | yes | 193 → 193, text identical | yes | **yes** |
| Timeline-notes | now | Timeline | yes | 208 → 208, text identical | yes | **yes** |
| ValueSpaces-notes | now | ValueSpaces | yes | 104 → 104, text identical | yes | **yes** |
| KnowCritique-rc69-notes | research | KnowCritique-rc69 | yes | 115 → 115, text identical | yes | **yes** |
| KnowExplore-notes | research | KnowExplore | yes | 59 → 59, text identical | yes | **yes** |
| KnowLit-5zxt-notes | research | KnowLit-5zxt | yes | 68 → 68, text identical | yes | **yes** |
| KnowMath-aqvo-notes | research | KnowMath-aqvo | yes | 140 → 140, text identical | yes | **yes** |
| ResAlpoge-notes | research | ResAlpoge | yes | 106 → 106, text identical | yes | **yes** |
| ResMathpoc-notes | research | ResMathpoc | yes | 83 → 83, text identical | yes | **yes** |
| ResTools-notes | research | ResTools | yes | 125 → 125, text identical | yes | **yes** |
| PostDraft-notes | post | PostDraft | yes | 389 → 389, text identical | yes | **yes** |
| PostDraft2-notes | post | PostDraft2 | yes | 423 → 423, text identical | yes | **yes** |
| Paper-notes | paper | Paper (part 1) | yes | 79 → 79, text identical | yes | **yes** |
| TimelineMock-notes | now | TimelineMockA/B/C | yes (owner republished 19:17 with notes-style.js) | restyle by me: identical; owner's 19:17 version is their own new text | yes (A checked live) | **yes** |
| Goal-notes | now | Goal | yes (new, built by its owner in this style) | new frame, no earlier version to compare | yes (seen on canvas) | **yes** |

All 22 notes frames on the live board pass.

## Seen on the live canvas
19:16–19:17 Vilnius in Claude in Chrome, page 1 zoomed to fit (5–6 %): main frames show as white pages, notes frames as dark text columns beside them; the hatched strip shows as a grey cap. The editor canvas is dark here, so the notes panels sit close to the canvas colour: they read as "beside, secondary", and their text block still marks them. Pages 2, 5 and 6 were not looked at in the browser; their files pass the same file checks.

## Not done or not verified
- Main frames' backgrounds were checked from the 19:07 live copies in `declutter/r2/live/` and `declutter/live/` (all `#fbfaf7`), not re-read at 19:18; main frames were not edited.
- If the user prefers the notes to stand out more on the dark editor canvas, add a 2 px `#4a4c54` outline in `notes-style.js` (one line) and rerun it on the live files.
