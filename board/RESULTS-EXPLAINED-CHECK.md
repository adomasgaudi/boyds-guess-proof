# Check: Board - Results Explained (9 Dec 2026, 19:35 Vilnius)

Frames `project/ResultsExplained.dc.html` (1200 × 4150, x 3960, y 0, page 1) and `project/ResultsExplained-notes.dc.html` (440 × 1300, x 5200, y 0), right of Findings + Findings-notes. Built by `board/explain/build.js`. Published version `1796837609-95b3` (placeholder was `1796837371-dac8`). Two publishes.

Checked: local render in the Browser pane (http://localhost:8795/explain/out/…, screenshots at 1200 px), published files by sha256. **Not checked: the live canvas screen.**

| # | Result | Impact | Difficulty | Novelty label = RESULTS.md | Checking label = RESULTS.md | Pass |
|---|---|---|---|---|---|---|
| 1 | Theorem J | 2 specialists | 2 solid | ours · new | Lean-checked | PASS |
| 2 | Reciprocal bound 0.3794 | 2 specialists | 2 solid | ours · new | proved given J · AI-refereed | PASS |
| 3 | Theorem K | 2 specialists | 2 solid | ours · new | proved given J | PASS |
| 4 | Two-length Dubinin | 1 nobody | 1 routine | ours · new | AI-refereed | PASS |
| 5 | Hedgehog log capacity convex | 1 nobody | 1 routine | ours · new | AI-refereed | PASS |
| 6 | He Qijun's inequality | 2 specialists | 3 hard | not ours · outside | Lean-checked | PASS |
| 7 | Doubled constant | 3 the field (hatched: if finished) | 3 hard (hatched) | statement only | not proved in Lean | PASS |
| 8 | Mandelbrot liar | 1 nobody | 1 routine | known · restatement | Lean-checked | PASS |
| 9 | No scheme escapes incompleteness | 1 nobody | 1 routine | known · restatement | proved on paper | PASS |
| 10 | Sharp Lipschitz threshold | 1 nobody | 2 solid | ours · novelty unchecked | proved on paper | PASS |

| Other check | Result |
|---|---|
| "No human mathematician has checked any of this" shown | PASS (red banner at top) |
| Numbers match RESULTS.md (0.1733, 0.3466, 0.3723, 0.3794, 0.629, 1.170, 618 lines, 44 of 76) | PASS |
| Lehmer roots computed (8 on circle, 1.17628, 0.85014); x⁸ − 2 radius 1.09051 | PASS |
| Content fits frame: measured 4021 px local at 1185 px width; frame 4150 | PASS (local fonts) |
| Notes fit: measured 1231 px at 440 px; frame 1300 | PASS |
| No overlap with any page-1 frame or sticky (script over canvas.json) | PASS |
| Timeline labels do not overlap (screenshot) | PASS after one fix |
| sha256 live = local: ResultsExplained 31a2a27d…, notes 39047c38…, canvas a2e3d2fa… | PASS |
| Construction placeholder removed (replaced by the real frame) | PASS |

## Update 19:37 Vilnius: beaten, history, verification levels (requested via the executive)

The frame is now two parts, because the extra content (about 5,900 px) would have reached the Rules frame at y 5471. Part 1 `ResultsExplained.dc.html` (x 3960, 1200 × 2700) holds the question, the progress chart and the checking matrix. Part 2 `ResultsExplained-part2.dc.html` (x 5200, 1200 × 3700) holds the 10 cards. The notes moved to x 6440 (440 × 1760). Published version `1796837820-5643` (3rd publish of this task: the addition came after the planned 2).

| # | Beaten? (frame) | Source | Verification (frame) | Source | Pass |
|---|---|---|---|---|---|
| 1 | not beaten | RESULTS.md, PREPRINTS-CHECK | Lean, single kernel: comparator no-sandbox PASS 22:06, 1,705 s; 3 standard axioms; --paranoid not run; freezer = prover | THEOREM-J-LEG.md rows 3–5, RUNLOG row 20 | PASS |
| 2 | not beaten; above shou 0.3723 (v2, 12 Nov 2026) | PREPRINTS-CHECK §1 | no Lean; paper + AI referee + recomputed certificates | RESULTS.md | PASS |
| 3 | not beaten (web only) | RESULTS.md | no Lean; paper + numerics | RESULTS.md | PASS |
| 4 | not beaten | RESULTS.md | no Lean; AI-refereed | RESULTS.md | PASS |
| 5 | not beaten (may be known) | RESULTS.md | no Lean; AI-refereed | RESULTS.md | PASS |
| 6 | not ours; beats Smyth 0.2812 (1971), Dubickas 0.3096 | PREPRINTS-CHECK table | Lean, single kernel: comparator no-sandbox PASS (16 names, 8 min 32 s); --paranoid not run | HE-LEG.md lines 115, 129 | PASS |
| 7 | matches 0.3466 (He + shou), does not beat | PREPRINTS-CHECK | statement only; 44/76 ported files build | ASSEMBLY.md, RUNLOG row 21 | PASS |
| 8 | known (Grim 1993) | RESULTS.md | Lean, single kernel: comparator PASS 42 s + negative control rejected; lake check PASS 48 min 55 s; --paranoid result never recorded | RUNLOG rows 10–13 | PASS |
| 9 | known | RESULTS.md | no Lean, paper | RESULTS.md | PASS |
| 10 | unknown (novelty unchecked) | RESULTS.md | no Lean, paper | RESULTS.md | PASS |

| Other check | Result |
|---|---|
| History chart: values 0.1733, 0.2114, 0.2812, 0.3466, 0.2812 (Smyth), 0.3096, 0.329, 0.3723, 0.37807, 0.3794; Boyd 0.4218; ceiling 0.693 | PASS, all from PREPRINTS-CHECK / KAPPA-BOUND / RESULTS |
| "No result has a multi-kernel check or a human reader" stated plainly | PASS |
| No new checks run | PASS |
| Heights: part 1 measured 2598 → 2700; part 2 3593 → 3700; notes 1676 → 1760 | PASS (local fonts) |
| No canvas overlap (script) | PASS |
| sha256 live = local: part1 3f86ec82…, part2 abc7f965…, notes 3f8b27c9…, canvas 3e0316e5… | PASS |
| Chart labels legible over grid lines (white halo), bottom labels not overlapping (screenshot) | PASS |

## Update 19:39 Vilnius: machine vs expert (user correction via the executive)
"human read" replaced by "expert review" (a specialist checks the maths and that the Lean statement says what we claim). The matrix now has three column groups: by argument (paper proof, AI referee), by machine, which checks that the proof is valid (Lean statement, one kernel, several kernels), and by an expert, which checks that the result says what we claim (expert review). The text says these are different kinds of check, not one ladder. Theorem J caveat reworded to "an expert must check". Published version `1796837950-909d`, frame files only; canvas.json was not sent, because another session had published in between (`1796837877-e66a`). Our files were unchanged by that publish (sha256 checked first). Part 1 measured 2669 px; frame 2700. PASS. sha256 live = local: part1 befa49d8…, part2 aa8fdfd9…, notes 5f537561…

## Update 19:42 Vilnius: the video's five Lean checks (user correction via the executive)
Source of the five checks: `insights/VIDEO-vthcxnTMSe4.md` (video "The Riemann Proof Is "Verified". The Verifier Was Fooled in July.", YouTube vthcxnTMSe4): Q1 the assumptions, Q2 the words, Q3 the question, Q4 the run, Q5 the checker. They replace the three machine columns. Named in the frame and in the notes. No new checks were run.

| # | Q1 assumptions | Q2 words | Q3 question | Q4 run | Q5 checker | Evidence |
|---|---|---|---|---|---|---|
| 1 Theorem J | done | partial | partial (frozen by prover; AI referee independent) | partial (logged, no clean clone) | not done | THEOREM-J-LEG 3–5; STATEMENT-REFEREE; RUNLOG 20 |
| 6 He | done | partial | done (freezer ≠ prover; AI referee faithful) | partial | not done (--paranoid not run) | HE-LEG 115–129; RUNLOG 28; STATEMENT-REFEREE |
| 7 Doubled | n/a | partial | done (freezer ≠ prover; AI referee faithful) | n/a | n/a | RUNLOG 28; STATEMENT-REFEREE |
| 8 Liar | done | not done | rule not met (written after proof by prover) | partial (+ negative control) | not done (--paranoid no result) | RUNLOG 10–15, 27 |
| others | no Lean | – | – | – | – | RESULTS.md |

Q2 partial means an AI referee read definitions back, but no notation or macro_rules scan was recorded (LEDGER P4 pending). Q5: the lean4#14576 fix status in v4.36.0 is unknown (LEDGER T7). Part 1 measured 3037 px → frame 3140; notes 1927 → 2000. No overlap. Published `1796838112-b408` (one retry after a 409 caused by another session's Rules/Strategy-notes publish; their files untouched). sha256 live = local: part1 af888fbe…, part2 d5ec290d…, notes 84b892c1…, canvas 0fee8367…. PASS.
