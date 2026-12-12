# Check: "Lehmer's question: how slowly can a whole-number rule grow?" (version 2)

10 Dec 2026. Video: `video/lehmer/lehmer.mp4` (1920×1080, 25 fps, 9:45, H.264 + AAC). In the artifact "Number theory explainers" (https://claude.ai/artifact/NWgYBunz1J1PHQBQPccDua) as the fourth playlist video, right after the tau video (`#tau`); its own link is `#mahler` (the id `lehmer` was already taken by the Ramanujan-tau Lehmer video). Files there: `mahler.mp4`, `mahler.jpg`.

Version 2 replaces version 1 (7:58, formula-led; kept locally as `lehmer-v1.mp4`, `narration-v1.json`, `lehmer-v1.html`) after the user's style correction: plain words, history, pictures and physical motion instead of formulas, etymology only for jargon (cyclotomic, plastic, entropy), slow, one idea per scene.

**No human mathematician has checked this video or the project's own results in it.**

## How it was made
- Style: "System - style - Maths Video" board tokens and cadence (question card, history cards, slow build, recap, open ending), with the user's corrections above. Polynomials are shown as **rules in time** (each value a whole-number combination of earlier ones), roots as **motions per tick** (distance = stretch, angle = turn), the Mahler measure as the **total outward stretch per tick**, shown on Arnold's map of the square.
- Narration: `video/lehmer/narration.json` → `tts.mjs`, Kokoro af_heart, speed 0.9, line gap 0.7 s, scene gap 1.8 s. 55 lines, 1430 words, 0 digits spoken. Nothing was played aloud.
- Picture: `video/lehmer/lehmer.html`, stateless canvas; roots (Durand–Kerner), sequences and the square map computed in the page. `render.mjs seg k 8` ×8 in headless Chrome (muted), `render.mjs mux`.
- Silent checks: full decode OK; mean −19.5 dB, peak −0.2 dB; all 55 speech onsets within 0.050 s of the timeline; artifact page (local copy of the live index.html, muted headless Chrome): `#mahler` loads mahler.mp4 (585.3 s), plays, chapter 5 jumps to 141.5 s, 4 cards, 13 chapters, no script errors; construction mark removed.
- Computed (`video/lehmer/build/facts.json`): Lehmer measure 1.1762808183; 8 roots with |z| = 1; traces of Lehmer's rule 10, −1, 1, 2, 1, 4, 4, 6, 1, 2, 6, 10, 4, 12, 8, 7, 17, … 129 (n = 30); e^0.3794 = 1.4614; e^0.3723 = 1.4511; e^0.629 = 1.8757; 2^(1/4) = 1.1892.

## Claims

Kind: **Cited** · **Computed** · **Proved** (a line of algebra) · **Ours** (level per `board/METRICS.md`: §3 proof level, §2 closeness).

| # | Scene | Claim | Kind | Source | Status |
|---|---|---|---|---|---|
| 1 | s01, s07 | Lehmer's rule produces a quantity that wobbles and slowly grows (plotted: power sums of its roots, integers) | Computed | facts.json | PASS |
| 2 | s01 | Asked by D. H. Lehmer in 1933, still open | Cited | Lehmer, Ann. of Math. 34 (1933) 461–479; Smyth survey arXiv math/0701397 | standard |
| 3 | s02 | next = 3·this − previous gives 1, 2, 5, 13, 34, 89, 233, 610; ratios 2.5, 2.6, 2.6154, 2.6176, 2.618 → 2.618… = root of x² − 3x + 1 | Computed | – | PASS |
| 4 | s03 | Wessel (surveyor, 1799) and Argand (bookkeeper, 1806) drew complex numbers as points | Cited | standard history of complex numbers | from memory |
| 5 | s03 | A root as a motion per tick: distance = stretch, angle = turn; outside spirals out, inside in, on the circle only turns | Proved (powers of a complex number) | – | PASS |
| 6 | s04 | Map (x, y) ↦ (2x + y, x + y) mod 1 stretches by 2.618 and squeezes by 0.382 each tick, area kept | Proved (eigenvalues of [[2,1],[1,1]], determinant 1) | – | PASS |
| 7 | s04 | Arnold made it famous; Arnold & Avez, Ergodic Problems of Classical Mechanics, 1968 | Cited | the book (French 1967, English 1968) | from memory |
| 8 | s04 | Mahler measure = product of outward stretch factors (for monic rules; leading coefficient otherwise multiplies) | Cited (definition) | Smyth survey §1 | standard; the leading-coefficient case is not shown (non-monic polynomials have measure ≥ 2) |
| 9 | s04 | Lehmer used it first (1933); named after Kurt Mahler, who studied it from 1960 | Cited | Lehmer 1933; Mahler 1960, 1962 | standard; dates from memory |
| 10 | s05 | Kronecker 1857: whole-number rule, nothing stretches ⇒ every motion an exact clock (roots of unity) | Cited | Kronecker, J. reine angew. Math. 53 (1857) | standard (needs nonzero constant term: the rule really looks back) |
| 11 | s05 | cyclotomic = Greek kyklos (circle) + tomē (cutting) | Cited (etymology) | standard | PASS |
| 12 | s05 | Gauss 1796: regular 17-gon by ruler and compass, which the Greeks never could | Cited | Disquisitiones Arithmeticae (1801), diary 1796 | standard |
| 13 | s06 | Lehmer (1905–1991) built prime-hunting sieves: bicycle chains, then a photo-electric sieve (1932) | Cited | history of the Lehmer sieves | from memory; dates of the chain sieve not shown |
| 14 | s06 | Lehmer's numbers ∏(αⁿ − 1) ("how far each motion is from its start, multiplied") are integers and grow like Mahler measureⁿ (no root on the circle); small measure → he hoped for more primes | Cited | Lehmer 1933; Smyth survey | standard; wording simplified |
| 15 | s07 | Weights 1 1 0 −1 −1 −1 −1 −1 0 1 1; 8 roots on the circle, one outside (1.17628…), its reciprocal inside; found by hand | Computed + cited | facts.json; Lehmer 1933 | PASS |
| 16 | s07 | Smallest known Mahler measure above 1; smallest known Salem number; Salem (1898–1963) | Cited | Smyth survey; Mossinghoff's tables | standard; dates from memory |
| 17 | s08 | Conjecture: a smallest stretch above none exists; most expect 1.17628… | Cited | Smyth survey | standard |
| 18 | s08 | No rule with up to 54 directions (degree ≤ 54) stretches less | Cited | Mossinghoff, Rhin & Wu, Exp. Math. 17 (2008); web search 10 Dec 2026 | PASS (abstract-level) |
| 19 | s08 | Family xⁿ − 2: n directions each × 2^(1/n), total × 2 | Proved | – | PASS |
| 20 | s09 | Paired (reciprocal) rules: every stretch has a partner squeezing by the same factor | Proved | – | PASS |
| 21 | s09 | Frictionless (Hamiltonian) linear motions: position–momentum area kept, stretch factors in reciprocal pairs (Lyapunov, Poincaré) | Cited | symplectic eigenvalue theorem (Lyapunov–Poincaré) | standard |
| 22 | s09 | Smyth 1971: every unpaired rule stretches at least 1.3247… (plastic number) | Cited | Smyth, Bull. London Math. Soc. 3 (1971) 169–175 | standard (for P(0) ≠ 0, not ±1) |
| 23 | s09 | Plastic number = growth rate of "next = two back + three back" (Padovan 1, 1, 1, 2, 2, 3, 4, 5, 7, 9, 12, 16, 21, 28, 37, 49, 65, 86) | Computed | root of x³ − x − 1 | PASS |
| 24 | s09 | Named "plastic" by Dom Hans van der Laan (architect, Benedictine monk) in 1928; Greek plastikos, able to be shaped | Cited | standard | from memory |
| 25 | s10 | Dobrowolski 1979 shape; Voutier 1996 explicit 1 + ¼(log log d / log d)³ (plotted) | Cited + computed | Acta Arith. 34 (1979); Acta Arith. 74 (1996); web search 10 Dec 2026 | PASS (secondary sources) |
| 26 | s11 | House = stretch of the fastest direction; Schinzel–Zassenhaus 1965 guess, stated as "over d ticks it grows by at least a fixed factor" (house^d ≥ c > 1) | Cited | Michigan Math. J. 12 (1965) | PASS (equivalent form) |
| 27 | s11 | Dimitrov 2019: that factor ≥ 2^(1/4) = 1.189; hedgehog from roots, squares, fourth powers; capacity too small ⇒ Pólya ⇒ roots of unity | Cited | Dimitrov, arXiv 2019; `explore/DIMITROV-CONSTANT-CHECK.md` | standard |
| 28 | s11 | The wall: for one stretching direction (Salem), Lehmer wants ≥ 1.176 per tick (1.176^d over d ticks), Dimitrov gives 1.189 over all d ticks; the gap grows with d | Proved (from 27) + our framing | `explore/KAPPA-BOUND.md` Verdict 2 | PASS; "wall" is this video's word |
| 29 | s12 | Liar sentences on a circle revised by a whole-number rule = toral maps; entropy = log Mahler measure; Lehmer ⇔ no arbitrarily calm chaotic paradox | Ours, restatement · Proved on paper · Same theorem known (Lind; Chervonyi–Gukov–Luong 2026) | FINDINGS F179, F180, F140; `explore/EXPLORE-1.md` §3 | labelled known |
| 30 | s12 | entropy: Clausius 1865, Greek for transformation | Cited (etymology) | standard | PASS |
| 31 | s12 | Lehmer's rule as 10 sentences; identity checked in Lean | Ours · Lean single kernel (identity) | F213, F214, F224 | as recorded |
| 32 | s12 | Paired rules: fastest direction over d ticks ≥ 1.461-fold (= e^0.3794); Dimitrov 1.189; shou 1.451 | Ours · Proved on paper given Theorem J, AI-refereed only (Theorem J: Lean single kernel) · Close prior work | RESULTS rows 1–2; KAPPA-BOUND §3 | as recorded |
| 33 | s12 | Theorem K: a tenth of directions stretching ⇒ ≥ 1.876-fold (= e^0.629); Salem case adds nothing | Ours · Proved on paper given J, no AI referee · Nothing found (web only) | RESULTS row 3; KAPPA-BOUND; F308 | as recorded |
| 34 | s12 | Every rule ≥ 1.414-fold (√2), double Dimitrov's exponent; He + shou first; ours a second route; Lean assembly unfinished; our Lean check of He's half passes | Ours (second route) · Proved on paper, AI-refereed · Same theorem known | RESULTS rows 6–7; PREPRINTS-CHECK | labelled "not ours first" |
| 35 | s12, end | Not progress on Lehmer's conjecture; no human mathematician has checked our work | – | RESULTS.md | stated on screen and in voice |
| 36 | s13 | Recap and the open question | Cited | rows above | PASS |

From memory, not re-read for this video: rows 4, 7, 9, 13, 16 (dates), 24. Textbook facts are summarised in Smyth's survey (arXiv math/0701397).
