# Boyd update of the Gödel board: check (10 Dec 2026, 09:07 Vilnius)

Task: put the night's Boyd's-guess progress (9–10 Dec) on page 1 "Live project map" of the board (artifact `19f537fd-baf6-47e5-a9e5-1a64af31b90c`). Boyd's guess is **not proved**; nothing below is checked by a human; nothing is in Lean.

Sources read (file save times): `explore/BOYD-LITERATURE.md` 08:06, `BOYD-VERIFY.md` 08:06, `BOYD-REDUCTION.md` 03:48, `BOYD-HE-PUSH.md` 03:50, `BOYD-S-J2.md` 08:15, `BOYD-S-SMYTH.md` 08:23. Not present at 09:06: `BOYD-REFEREE.md`, `BOYD-F-EFFECTIVE.md`, `BOYD-RECIPROCAL.md`, `deck/BOYD-CHECK.md`.

Builders: `board/boyd/build.py` (Goal, Map, Timeline, Strategy, Lean), `board/boyd/build2.py` (Findings, ResultsExplained 1/2/notes, Links strips), `board/pca/pca.js` + `build.js` + `build2.js` (FindingsPCA, rerun on the new Findings frame), `board/boyd/layout.py` (canvas). Inputs: live copies in `board/boyd/base/`; findings data `board/boyd/findings.json`. Backups of RESULTS.md, ACHIEVEMENTS.md, FINDINGS.md and the old PCA files in `board/boyd/`.

Publishes: construction mark `1796885112-f8ad` (orange sticky on the Goal frame, beside it, no controls covered); 15 frames `1796886316-dc9c`; layout `1796886359-d44b` (18 string edits to canvas.json); mark removed `1796886400-6b79` (live version at 09:07).

| Frame / file | What changed | Height (content ≤ frame, real fonts) | Result |
|---|---|---|---|
| Goal | New "Tonight's goal" block: "try to prove Boyd's guess" · NOT PROVED · three cards (computer check to 40, classes proved, where methods stop) · Conjecture A attempt stopped; old goal relabelled "Earlier goal, 8 Dec". Frame was cut off live (content 1232 in h 920) | 1657 ≤ 1680; Goal row moved up 520 px so nothing below moves | PASS |
| Map | "Tonight" band: 6 nodes (Conj. A stopped, reduction, He pushed, degree 40, Theorem F, Smyth classes) + open/running line; centre renamed "The plan, 8–9 Dec" | 1330 fixed (absolute layout) | PASS |
| Timeline (Direction) | "Direction now" block: lead = Boyd's guess, route tonight (6 rows, file times), next steps (4 running/needs-you/nobody); 8 Dec content labelled history | 2703 ≤ 2730 | PASS |
| Strategy (Results · what we know) | "Live lead now" block with 6 outcome rows (proved in class ×3, computed, limit of a method, still open); Conjecture A box labelled "lead of 8 Dec · third attempt stopped" | 2221 ≤ 2250 | PASS |
| Lean | One line: Boyd work tonight added nothing to Lean | 1766 ≤ 1790 | PASS |
| Findings (Results table + grid + list) | Results table: Boyd section B1–B6 with novelty and checking pills; "Open" box notes the stopped Conjecture A attempt; D rows F372–F386 with surprise / proof level / closeness per `board/METRICS.md`; header counts recomputed (391 rows; 4 at PhD incl. F374; 37 graduate; 179 undergraduate) | 2760 ≤ 2870; list box ≥ 260 px | PASS |
| FINDINGS.md | Rows F372–F386 appended (S, I on the old scales) | – | PASS |
| FindingsPCA (+notes) | PCA recomputed on 399 points (PC1 23.5%, PC2 16.1%); k-means groups recomputed (sizes moved); F374 and F378 added to the named headlines (10 of 10 in the "Proved" group) | 1329 ≤ 1480; notes 1809 ≤ 1840 | PASS |
| ResultsExplained part 1 | Boyd section (plain words + history strip Smyth 1971 → ours 10 Dec); check matrix rows 11–16 | 2847 ≤ 3140 | PASS |
| ResultsExplained part 2 | Rows 11–16, each with tags, Beaten?, Checked by, History, Impact, Difficulty; closing paragraph updated | 5598 ≤ 5630 | PASS |
| ResultsExplained notes | Sources block for rows 11–16 | 2083 ≤ 2110 | PASS |
| Links-now / -team / -research / -archive | 3 new blue tiles: Boyd deck (placeholder), Dubinin deck, Lehmer video (#mahler) | 180 ≤ 230; archive 197 ≤ 230 | PASS |
| Boyd deck link | `deck/BOYD-CHECK.md` not written yet at 09:06: tile reads "Boyd deck: link coming" and opens Results explained part 2 | – | **PLACEHOLDER** |
| RESULTS.md | Boyd section B1–B6 with honest labels; Conjecture A attempt stopped | – | PASS |
| ACHIEVEMENTS.md | Rows 27–29 | – | PASS |
| Canvas | Goal row up 520; Strategy +230; Findings column +470; Rules +189; science deck tile +279; overlap check on page 1: none | – | PASS |
| Other frames | Untouched; live re-read before each publish (no one else had changed my files) | – | PASS |
| Local preview | `node board/local-dev/server.js 8795`: Goal, Map, Links, Timeline, Strategy, Findings, ResultsExplained part 2, FindingsPCA rendered; only console errors are the PCA frame's pre-render `{{hole}}` SVG attributes, as before | – | PASS |
| Live canvas looked at | Agent browsers are not signed in to claude.ai | – | NOT CHECKED |

To fill the deck tile later: `python board/boyd/build2.py HH:MM <deck url>` (reads `board/boyd/base/`), then publish only `project/Links-now|team|research|archive.dc.html` over the live version.

## Second pass (10 Dec, 09:44–09:46 Vilnius): deck link, referee, effective Theorem F

Asked by Exec - Godel. New sources: `explore/BOYD-REFEREE.md` (09:23), `explore/BOYD-F-EFFECTIVE.md` (09:07), `explore/BOYD-VERIFY.md` and `BOYD-LITERATURE.md` (09:13: m(37) = 2^{1/37}), `deck/BOYD-CHECK.md` (09:37). `explore/BOYD-RECIPROCAL.md` still absent. Live re-read first: version unchanged since my last publish (1796886400-6b79), so nobody else's edit was overwritten.

Publishes: 15 frames `1796888709-59c5`; layout `1796888732-9643` (8 string edits; overlap check: none).

| Frame / file | What changed | Height | Result |
|---|---|---|---|
| Links-now / -team / -research / -archive | Placeholder replaced: "▶ Boyd's guess: progress" → https://claude.ai/artifact/YDbPTWD1assoJs1PF3JVaJ (26 slides, voiced) | 180 ≤ 230; 197 ≤ 230 | PASS |
| Goal | Cards: minima to 37, degrees 31 and 37; gap in 37–39 repaired; Theorem F effective (two inside, degree ≥ 9 353); "AI referee found no error" | 1678 ≤ 1700 (row moved up 20 px) | PASS |
| Map | Nodes "Theorem F, effective · N(2) = 9 353 · referee: no error", "degrees 31, 37"; running line updated | 1330 | PASS |
| Timeline | Route +4 rows (09:07 effective F, 09:13 m(37), 09:23 referee, 09:37 deck); next steps: close 41 ≤ n ≤ 9 352 (nobody), reciprocal side (running) | 2789 ≤ 2820 | PASS |
| Strategy | Theorem F row effective; computed row 29–37 + referee repair; "AI referee found no wrong proof" | 2259 ≤ 2290 | PASS |
| Findings | B1–B5 now carry AI-REFEREED pills; B2 to m(37); B3 effective; D rows F387 (effective F), F388 (referee) added, F372–F383 texts/proof labels updated; 393 rows | 2800 ≤ 2870 | PASS |
| FindingsPCA (+notes) | Recomputed on 401 points | 1329 ≤ 1480; 1809 ≤ 1840 | PASS |
| ResultsExplained 1 / 2 / notes | Matrix: AI-referee box ticked for rows 11–16; part 2 rows 11–16: referee results, gap repair, m(37), effective thresholds, histories | 2847 ≤ 3140; 5775 ≤ 5800; 2102 ≤ 2130 | PASS |
| RESULTS.md, ACHIEVEMENTS.md (row 30: the deck), FINDINGS.md (F372–F388) | Same facts, honest labels: AI referee only; floating-point caveat kept; effective F not yet refereed | – | PASS |
| Local preview | Timeline rendered, no console errors | – | PASS |
| Live canvas looked at | Agent browsers are not signed in to claude.ai | – | NOT CHECKED |

Still true: Boyd's guess is not proved; no human has checked anything; nothing is in Lean.
