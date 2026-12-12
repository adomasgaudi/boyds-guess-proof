# Check: Bifurcation - Natural, notes on our work

Artifact "Bifurcation - Natural", https://claude.ai/artifact/Q4db2hyDJrHNgSFfJXJCyH (slug `bac3f7c5-3e99-45f3-8b74-d7f1304b04f4`). Base version `1796859334-62ac`; construction mark `1796863619-f594`; final `1796864050-9f70` (mark removed). Only `index.html` changed; the 21 tutorial videos are untouched. Source of the edit: `deck/bifurcation-notes/edit.py` (applied to the downloaded page, each replacement asserted unique), result `deck/bifurcation-notes/index.html`. Checked 2026-12-10, Vilnius.

**No human mathematician has checked any of our work.** The page says so in chart 6's callout, its "Dimitrov's proof" dialog, the chart 4 callout, and lessons 4, 7 and 8.

## 1. What was added, section by section (Standard tab, charts 1–8 and lessons 1–8)

| Section | Added | Related? |
|---|---|---|
| 1 · The curve / lesson 1 "What is a root?" | nothing | **skipped**: no connection to our work |
| 2 · All the roots / lesson 2 "The circle of size 1" | nothing | **skipped**: no connection |
| 3 · Grow, shrink or stay / lesson 3 | side callout; new last lesson step; note on tutorial step 5 | yes: M = paradox entropy (F179–F180) |
| 4 · M checked two ways / lesson 4 | side callout; new last lesson step; note on tutorial step 2 | yes: Jensen's formula drives fedja's proof that Theorem J sharpens |
| 5 · Record board / lesson 5 "One changed sign" | nothing for lesson 5 | lesson 5 **skipped** (Kronecker only, no connection) |
| 5 · Record board / lesson 6 "The hunt for the smallest M" | side callout; new last lesson step; note on the last tutorial step | yes: least chaotic paradox = Lehmer's question (F180); we say nothing of ours bounds M |
| 6 · Dimitrov's wall / lesson 7 | four toggleable walls on the chart + a k slider + legend rows; side callout; "Dimitrov's proof" dialog: proof outline with Dubinin's hedgehog bound, Theorem J, the four walls, links to the Dubinin and Theorem J decks; 2 new lesson steps (they switch the walls on); notes on tutorial steps 4 and 7 | yes |
| 7 · M as an area / lesson 8 | dashed green doubled wall + label; legend item; side callout; new last lesson step; note on tutorial step 4 | yes |
| 8 · M as a volume / lesson 8 | dashed green doubled slab + label; legend item; side callout; note on tutorial step 5 | yes |
| "Open problems" dialog | new ladder row "Doubled, Nov 2026" | yes |

Tutorial narration audio was not changed: adding a spoken step would break the audio timing (`__TUTAUD.at`), so our lines went into each step's caption note. The text lessons got new steps instead.

## 2. Claims and labels (board/METRICS.md levels)

| Claim on the page | Label shown | METRICS level | Source |
|---|---|---|---|
| Doubled wall: n·log house ≥ (log 2)/2 = 0.3466, house ≥ 2^(1/2n), green | not ours first (He Qijun + shou, Nov 2026, unrefereed); our second route on paper, AI-refereed; Lean assembly unfinished (44 of 76 files) | 4, Lean in progress | RESULTS row 7; F371; lean/ASSEMBLY.md; PREPRINTS-CHECK Verdict 2 |
| He's inequality checked in Lean, 618 lines, no sorry | not ours; our machine check | 5, not ours | RESULTS row 6; lean/HE-LEG.md |
| Reciprocal 0.3794 (Dimitrov 0.1733, shou 0.3723), orange, reciprocal polynomials only | ours, new · proved given Theorem J · AI-refereed | 4 | RESULTS row 2; KAPPA-BOUND §3 |
| Theorem K, violet, c(κ) from the certified table, at least ¼·log(1/κ); 0.629 at κ = 0.1 | ours, new · proved given J · no referee | 4 (no referee ran) | RESULTS row 3; KAPPA-BOUND §2–3, Cor. K1 |
| Conjecture A 0.2228, dotted | conjecture · superseded (below the doubled wall); two attempts failed | 2 | RESULTS "Open"; DUBININ-CHECK §1 |
| Dubinin's bound cap ≤ L·4^(−1/N), equality only for the regular star | published, not ours | cited | DUBININ-CHECK "bound" row |
| Theorem J statement, refines fedja's Jensen-formula proof | ours, new · Lean single kernel · same AI session wrote statement and proof | 5 | RESULTS row 1; lean/THEOREM-J-LEG.md |
| Paradox entropy = log M; least chaotic paradox = Lehmer's question | proved · restatement (Lind; Chervonyi–Gukov–Luong 2026) | known | FINDINGS F179, F180, F140 |
| "Doubled, about 0.35 ÷ degree" in the Open problems ladder | preprints, unrefereed | – | PREPRINTS-CHECK |

The doubling is never called ours first: every place says He Qijun + shou posted it first.

## 3. How the walls are drawn (chart 6)

- Percent beyond the circle at degree d: 100·(e^{c/d} − 1), c = 0.3466 (green, with a pale zone between Dimitrov's wall and it), 0.3794 (orange), 0.2228 (grey dotted).
- Theorem K: k pairs of roots off the circle (slider 1–4), κ = k/d, drawn at even d ≥ 2k. c = max(table value at the smallest table κ ≥ κ, ¼·log(1/κ)). This is a valid lower bound because c(κ) is non-increasing (KAPPA-BOUND §2, monotonicity).
- Defaults: green and orange on; Theorem K and Conjecture A off. Lesson 7's new steps switch green, orange and violet on.
- Consistency check (`deck/bifurcation-notes/chk.js`, Durand–Kerner on the page's own 17 "closest known" polynomials): every red dot is non-reciprocal, so the orange and violet walls do not apply to them, and every one clears the green wall (smallest n·log house 0.4218 > 0.3466). Lehmer's polynomial (reciprocal, k = 1, n = 10): 1.624 ≥ c(0.1) = 0.629.

## 4. Local preview (Edge pane, `deck/bifurcation-notes/serve.js`, launch config `bifurcation-local`)

| Check | Result |
|---|---|
| All 10 inline scripts parse | PASS |
| Console errors | only the 404s for tutorial videos, which the local server does not have |
| Chart 6 draws Dimitrov zone, Boyd line, red dots, all four new walls, legend | PASS (screenshot) |
| Chart 6 controls: 4 new toggles + K slider; moving the slider turns Theorem K on | PASS |
| "Dimitrov's proof" dialog opens with the two new sections | PASS |
| Lesson 7 steps 6–7 show the new text and switch the walls on | PASS |
| Charts 7 and 8 draw the green dashed wall, labels inside the canvas | PASS (screenshots, degree 2 and 3) |
| Dimitrov tutorial: step captions 4 and 7 show the new notes | PASS |
| Other tabs (Population) load | PASS (first page on load, no errors) |

## 5. Not checked

- The live page in a browser after publishing (local preview of the same file only).
- Light theme and phone width: the new colours use `light-dark()` like the rest of the page, but only dark was seen.
- Tutorial audio, which was not changed.
- Any of the mathematics by a human.

## 6. Fix 2026-12-10: "i don't see purple line" (chart 6)

**Cause.** Theorem K (violet) and Conjecture A (dotted) were off by default (`LC.oK:0`, `LC.oA:0`); their only switches sat in the sticky control bar, which shows chart 6's row only when chart 6 is the chart in view. Nothing was off-scale or hidden under another line.

**Change (live version 1796865385-842a, via edit_version on the live page).**
- Defaults: all four walls on (`oK:1, oA:1`), k = 1.
- New "Walls on this chart" switch row right beside chart 6 (under its subtitle): five buttons with line swatches that double as legend entries (green doubled, orange 0.3794, violet Theorem K, dotted Conjecture A, Boyd), each with its honesty label, plus a k slider 1–4 ("pairs of roots off the circle, share κ = k / degree"). They stay in sync with the bar toggles both ways.
- Violet line now solid, width 3, with dots at even degrees, so it is distinct from the orange dashed line (they meet only at degree 2 for k = 1, where c(½) = 0.379).
- Side note text: "All four are on; switch them with the buttons above"; Theorem K item says it is drawn for k = 1 at even degrees. Labels unchanged: Theorem K "ours, new · proved given J · no referee"; Conjecture A "conjecture · superseded".

**Check (local preview of the same edits, `bifurcation-k` launch config, port 8799).**
| Check | Result |
|---|---|
| Chart 6 on load draws violet Theorem K line and dotted Conjecture A, legend lists both | PASS (screenshot) |
| k slider to 2 redraws violet (starts at degree 4) and updates the bar's slider | PASS (screenshot) |
| Toggling Conjecture A in the new row updates the bar toggle | PASS |
| Console errors | none |

Not checked: the live page in a browser (only the local copy with identical edits); light theme; phone width.
