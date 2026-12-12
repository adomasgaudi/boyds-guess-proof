# Results frame check: Board - Update Results (9 Dec 2026, 19:31 Vilnius)

Frames: `project/Findings.dc.html` ("RESULTS · All findings") and `project/Findings-notes.dc.html` on the progress board (slug `19f537fd-…`). Published as version `1796837052-d6d1`, after construction mark `1796836959-b533`: 2 publishes in all.
**What was checked:** the published files, by sha256 against the local build and by text search against `godel-monodromy/RESULTS.md`. **Not checked:** the live screen. Agents' browsers aren't signed in to claude.ai.

| Check | Result |
|---|---|
| Published Findings.dc.html sha256 = local build (`f9fca173…`) | PASS |
| Published Findings-notes.dc.html sha256 = local build (`ee1015b7…`) | PASS |
| Construction mark removed from the published frame | PASS (0 matches) |
| Script syntax (`node --check` on the frame's script) | PASS. It also fixes the old broken quote `\'Geist Mono'\'` that made the frame show "Invalid or unexpected token" |
| div tags balanced | PASS (67/67) |
| Layout untouched (canvas.json not sent; frame stays 1200 × 2400 at x 2200, y 0) | PASS |
| Row 1 Theorem J: ours, new · Lean, same session wrote statement and proof | PASS |
| Row 2 reciprocal bound 0.3794 (Dimitrov 0.1733); about 2% above shou's unrefereed 0.3723 · proved given J, AI-refereed | PASS |
| Row 3 Theorem K ¼·log(1/κ), 0.629 at κ = 0.1, 1.170 at κ = 0.01 · web search only · proved given J, no AI referee | PASS |
| Row 4 two-length Dubinin: ours, new · AI-refereed | PASS |
| Row 5 convexity: ours, new (specialist may know) · AI-refereed | PASS |
| Row 6 He Qijun 2^{1/(2n)} = 0.3466: NOT OURS (outside style, dashed orange) · Lean, 618 lines, no sorry | PASS |
| Row 7 doubled constant: statement only · NOT PROVED IN LEAN, 44 of 76 files build | PASS |
| Row 8 Mandelbrot liar: known (Grim 1993) · Lean | PASS |
| Row 9 incompleteness: known (Kleene/Post) · proved on paper | PASS |
| Row 10 Lipschitz threshold: ours, novelty unchecked · proved on paper | PASS |
| Headline counts: 5 ours and new, 1 unchecked, 1 outside, 2 known, 1 unfinished = 10 | PASS |
| "No human mathematician has checked any of this." shown | PASS |
| Beaten: 0.2114, 0.2812, 0.329 | PASS |
| Open: Conjecture A 0.2228, Exercise 4.4(7), two failed attempts | PASS |
| Show-off list: 4 items, artifact links BQSUc6… and 4HGVJr… | PASS |
| Notes frame "What it says" rewritten from RESULTS.md, with labels explained | PASS |

Left as before: the interactive 335-row findings explorer underneath (8 Dec, 20:02 build). Its heading now says its labels are older than the results table.
