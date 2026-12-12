# Grid outside examples check: Board - Grid Outside Examples (9 Dec 2026, 20:01 Vilnius)

User's request: "why whole blocks are 'not ours'? should be blocks in them that are examples that are not ours and rm them by default but add filter option to show them".

Frame: `project/Findings.dc.html` (surprise × evidence grid). Published as version `1796839234-98cc`, after the construction mark `1796838852-2da7`: 2 publishes.
Built by applying `board/surprise/ox/patch.js` to the live file as it stood at version `1796839049-c88f`, which already held the "Remake Surprise Grid" 19:56 build. The patch does not touch that build's content. The script can be run again on later builds and leaves an already patched file unchanged.

| Check | Result |
|---|---|
| No whole grid cell is styled "not ours": no cell has a dashed orange border or fill, with outside marks hidden or shown (in-page count of dashed cells: 0 and 0) | PASS |
| Our own marks keep their normal style in every cell (cell border `1px solid #e6e6e8`, hatch for Not searched, squares unchanged) | PASS |
| Outside examples are their own small marks inside the cell: a dashed orange ring and an italic caption, with the full description on hover (`title`) | PASS |
| Outside marks are hidden by default (0 marks on load; button reads "○ Outside examples (8)") | PASS |
| The filter shows them: the "Outside examples" toggle next to the Show buttons shows all 8 marks and the toggle hides them again. They are also shown under the "Outside facts only" view | PASS |
| Counts unchanged: Results of ours (206), New discoveries only (11), Everything (375), Outside facts only (76); grid totals per cell unchanged | PASS |
| Legend: the "not ours" box became the outside-example ring, with the note "hidden until you press Outside examples" | PASS |
| My construction mark removed. The "Grid Proof Axis" worker's mark is left as it was (their work) | PASS |
| Published `project/Findings.dc.html` = local `board/surprise/ox/final/project/Findings.dc.html`, sha256 `e5d06d22444a1b22…` on both | PASS |
| Layout untouched: canvas.json not sent; only Findings.dc.html published | PASS |

Screenshots from the local Browser pane (`node board/local-dev/server.js 8795`): `board/surprise/ox/grid-outside-hidden.jpg` (default) and `board/surprise/ox/grid-outside-shown.jpg` (toggle on).

**Not checked:** the live board screen. Agents' browsers are not signed in to claude.ai.

**For later builders of Findings.dc.html** ("Remake Surprise Grid", "Grid Proof Axis"): `board/surprise/build.js` still produces the old whole-cell style. Run `node board/surprise/ox/patch.js <built file> <out>` before you publish, or fold the change into `build.js`. Otherwise a rebuild will bring the orange cells back.

**Later:** the Grid Proof Axis worker published version `1796839693-cd06`, built on mine. I checked that live file: the old dashed whole-cell style is gone, the `ox` toggle state is there, the patch marker is present, and the file has no construction marks. The grid code now lives in `board/proofaxis/build.js`.
