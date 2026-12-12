# Grid doubled check: Board - Grid Add Doubled (9 Dec 2026, 20:16 Vilnius)

User: "so why is dimitrov doubled is not here? surely it should be phd level at least right? just an idea or conjecture?"
Why it was missing: the doubled Dimitrov constant (RESULTS.md row 7) had no row of its own in `FINDINGS.md`; only the outside preprint row F298 and the negative "not yet in Lean" row F370 existed, neither a result of ours, so the grid had nothing to place. No filter excluded it.
Publishes: construction mark `1796839973-88e7` (20:12), final `1796840160-ad0a` (20:16), over live `1796839693-cd06`.
Checked: local render in the Browser pane (`board/griddoubled/grid-local.jpg`: PhD × Proved on paper cell holds one white mark with a dashed outline; list row text and reasons; row 7 chips; no console errors) and the publish result (files sent from disk). Not checked: the live canvas screen.
Build: `node board/proofaxis/build.js <live Findings> out` then `node board/griddoubled/patch-row7.js out`; `node board/proofaxis/notes.js <live notes> out`. Backups of the edited files: `board/griddoubled/*.before.*`.

## Placement of F371
| Scale | Value | Reason |
|---|---|---|
| Surprise | PhD specialist | doubling Dimitrov's Annals constant would surprise a specialist (Professional if it were first); He + shou (Nov 2026) already have it, so it stays at PhD; an end-to-end Lean proof would be the new part |
| Proof level | Proved on paper (AI-refereed) | row 2 (via Theorem J, AI-refereed) + He's bound (AI-refereed, and Lean-checked by us) |
| Lean | in progress (dashed outline), not a Lean column | statement frozen; assembly stopped part-way, 44 of 76 ported files build (F369, F370) |
| Closeness | Same theorem known (white fill) | He Qijun + shou, Nov 2026 preprints (F298); ours is a second route |

| Check | Result |
|---|---|
| Reason it was missing found and written in the notes frame (one line) | PASS |
| F371 appended to FINDINGS.md (append-only, next free number, S1 I1, kind `proved · restatement (He Qijun + shou, Nov 2026)`) | PASS |
| F371 on the grid at PhD × Proved on paper, white fill (Same theorem known) | PASS |
| Lean in progress marked with a dashed outline; legend + notes explain it; not moved to a Lean column | PASS |
| Surprise reason written in the row (grade.js HAND and FINDINGS row) | PASS |
| Counts consistent: 376 rows, 207 results of ours (PhD 3, Graduate 32, Undergraduate 172), Same theorem known 50, expert review 0 of 207; METRICS.md updated | PASS |
| RESULTS.md row 7 and the frame's results table row 7 agree: known (He + shou), proved on paper, not proved in Lean | PASS |
| Other rows unchanged (diff of the frame: only headline counts, legend line, D data with F371, mark style, row 7 chips) | PASS |
| User's hand edit kept: list pills empty | PASS |
| Construction mark removed (mine); no other worker's mark live at publish | PASS |
| Live re-read before publish: base `1796839973-88e7` = my construction version (sha256 1fd62837…) | PASS |
| Published Findings.dc.html sent from the local build (sha256 56311834e51a…), publish accepted | PASS |
| Published Findings-notes.dc.html sent from the local build (sha256 8b797597b0ce…), publish accepted | PASS |
| Live canvas screen looked at | NOT CHECKED (agent browser not signed in) |
