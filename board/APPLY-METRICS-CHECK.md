# Apply Metrics: check (Board - Apply Metrics, 9 Dec 2026, 19:46 Vilnius)

Task: switch every other board frame that rates findings on the old S / I / W scales or audience sizes to the new metrics. Left alone: the surprise grid and Results frame (`Findings.dc.html`, `Findings-notes.dc.html`, owned by "Board - Remake Surprise Grid") and `ResultsExplained*` (owned by "Board - Results Explained").

New metric names are taken from the grid worker's `board/surprise/grade.js` (19:37). `board/METRICS.md` did not exist at publish time.
- **Surprise level:** 12th grade · undergraduate · graduate · PhD specialist · professional · sub-Fields Medal · Fields Medal
- **Closeness of known work:** same result known · beaten · close relative known · partial search · full search · not searched
- **Proof level:** computed · proved on paper · AI-refereed · Lean-checked

Published as version `1796838034-6fc2`. The construction mark went out first, in `1796837970-cb00`. Two publishes in total.

## Frames scanned (all 78 own files)

Searched for: `S0–S5`/`I0–I5` ratings, `S + I`, `W =`, "log scale", "odds against", "audience", "Riemann-level", "anchor I".

| Frame | Old scale found | Action | Old gone | New labels | Renders locally | Live = local (sha256) |
|---|---|---|---|---|---|---|
| Rules.dc.html | "rated on absolute log scales"; "absolute S and I scales" | Rule headline and DO text rewritten to the three new scales; the user's 9 Dec words added beside the 8 Dec quote | PASS | PASS | PASS (screenshot, localhost:8795/apply-metrics/out/Rules.dc.html) | PASS `ced4088a…` |
| Strategy-notes.dc.html | "rate S1 I1 on the log scales … Riemann-level result is S3 I5" | Sentence rewritten with grid grades: Theorem J = PhD specialist · full search · Lean-checked, one kernel; 0.3794 = graduate. Header now says that one sentence was rewritten | PASS | PASS | PASS (screenshot) | PASS `bc8889af…` |
| Findings / Findings-notes | S·I grid, audience columns | Not touched: the grid worker owns them | n/a | n/a | n/a | n/a |
| ResultsExplained (+part2, notes) | – | Not touched: another worker owns them | n/a | n/a | n/a | n/a |
| RecordRace + notes | Dots "weight S + I ≥ 2"; "sum of 10^(S+I)" | Not changed: the frame is ARCHIVED (superseded mockup, red outline). Archived frames keep their record | – | – | – | – |
| Record.dc.html | "Alpöge-level, not Riemann-level"; "Findings on the new log scale" | Not changed: these are logged events (what was said or done on 8 Dec), not ratings | – | – | – | – |
| KnowCritique-rc69 | "W5", "S1", "W8" | Not a rating: labels of assumptions (weak/strong) | – | – | – | – |
| ResAlpoge | "lines of Lean, log scale" | Not a rating: chart axis | – | – | – | – |
| KnowExplore | "Wrong audience: Lean community only" | Not a rating | – | – | – | – |
| All other frames (Goal, Map, Timeline, Strategy, Lean, ValueSpaces, Know*, Res*, PostDraft*, GoalSrc-*, Links-*, AgentTimeline*, NeedsYou, TimelineMock*) | none | Nothing to change | – | – | – | – |
| Paper, Paper-part2/3/4 | not scanned (1–1.3 MB rendered paper) | The paper states theorems, not board ratings | – | – | – | – |

## FINDINGS.md
Not changed. The only frame that reads its S/I columns is `Findings.dc.html`, the grid worker's frame. Its re-grade lives in `board/surprise/grade.js`. Changing the file's columns here would race that work.

## What was checked
The local renders (screenshots in the Browser pane) and the published files (sha256). The live board screen was not checked.

## Update 19:42 Vilnius: expert review is its own scale
The executive passed on the user's words, verbatim: "i don't think human read is more proof than several hernels we'd need a more substantial expert to evaluate not only the math but the lean code for the "human read part"".
- Rules: headline now reads "… machine checking and expert review". The DO text gives four scales, with machine checking (computed, proved on paper, AI-refereed, Lean single kernel, Lean multi-kernel) and, separately, expert review (a specialist checks the maths and that the Lean statement says what we claim). The quote is added verbatim, typo included.
- Strategy notes: "nothing is human-checked" is replaced by "Expert review, a separate scale from machine checking, is still at zero".
- METRICS.md still did not exist; the wording comes from the executive's message.
- Rendered locally (screenshots), published as version `1796838107-827a`, live = local by sha256: Rules `45334fa2…` PASS, Strategy-notes `05a3b107…` PASS. Three publishes in total today, counting the mark.
