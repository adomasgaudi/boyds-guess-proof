# Check: "Lehmer's question" version 10 (scenes 9–11 cut, finale unspoiled) of the push to channel level)

12 Dec 2026. Video: `video/lehmer10/lehmer-v10.mp4`. Built from `video/lehmer3` (v3) through `video/lehmer4`–`lehmer6` (v4–v6). Claims carried over: `../lehmer3/CHECK.md` (N1–N8) and `../LEHMER-CHECK.md`. **No human mathematician has checked this video or the project's own results.**

## Iterations (independent reviewer, fresh agent each time, rubric in `deck/video-quality/rubric.json`)

| Version | Mean of 20 | Main changes |
|---|---|---|
| v3 | 3.20 | root-cloud remake of v2 |
| v4 | 3.55 | prediction prompts, the tempting wrong answer (xⁿ − 2), E10 / pretzel-knot chapter, project detour moved to the end card |
| v5 | 3.65 | held 3.5 s prediction beats with choices on screen; the hook's literal question answered in scene 6 and replaced by Lehmer's sharper one; the wall corrected and drawn on the Dobrowolski chart; scene 8 split, with a two-mirror demonstration |
| v6 | 3.65 | payoff corrected (see below); hook guess repaired; hedgehog described correctly and split from Pólya, with the roots shown snapping to clocks; Lehmer's own slow numbers shown; pretzel knot drawn; McMullen on its own beat |
| v7 | 3.60 | holds 4.5–5 s; Lehmer's numbers defined; charts on a log scale above 1; 700 real polynomials fly from the cloud onto the measure line; closing line ties back to the opening guess; no caption below 30 px |
| v8 | 3.65 | the tempting answer fails on real data (smallest measure per degree in the cloud: 1.618, 1.325 ×5, 1.281 ×2, 1.176 ×3); closing line said once; scene 8 chaos line cut; the wall in two beats; degree ≤ 54 marked as checked on the Dobrowolski chart |
| v9 | 3.75 | the user kept the synthetic voice and cut scenes 9–11 to one scene with two proved results (Smyth, read on the scene 6 chart; Dobrowolski, with the computer-checked lengths); Schinzel–Zassenhaus, Dimitrov, the hedgehog, Pólya and the wall removed; 8:51 |
| v10 | see the quality map | the dark band is no longer spoiled: scene 6 ends on the xⁿ − 2 break, the scene 9 chart stops at length 9; Dobrowolski called the best general guarantee (it is not specific to paired rules; curve uses Voutier's explicit constant); "over ninety years"; cloud definition on screen; 8:25 |

## Corrections made after review
- v7 framed xⁿ − 2 as breaking the general guess that measures shrink toward 1, which is the open question itself. v8 says only what is known: this family stays at 2, and the smallest measure per degree in the cloud stalls at 1.176 (nothing lower up to degree 54).
- v6 said Lehmer 'hunted by hand, with no computer'; v7: 'without an electronic computer' (he used desk calculators and mechanical sieves). v6's 'its numbers' was undefined; v7 defines Lehmer's numbers before quoting them. Pólya step stated for any rule that really stretches.
- v5's payoff said one rule inside the band would answer Lehmer. It would only beat his record (the strong form); Lehmer's question is whether any floor above 1 exists, which fails only if measures creep down to 1. v6 says both cases.
- v5 said Dimitrov drew spikes to every root, square and fourth power. The hedgehog's spikes go from 0 to the squares and the fourth powers of the conjugates (`video/spacetime` STORYBOARD, scene 3). Fixed.
- 'A root is how much a rule stretches' → 'its biggest root'. 'Physics had this pairing first' → 'Physics has the same pairing'.
- v4 said "Lehmer needs that growth every single tick" without the qualifier, and its chart compared the largest root's growth with 1.176 per tick. That is wrong in general: Lehmer bounds the product of all outward roots, not the largest root (xⁿ − 2: each root ×2^(1/n), total 2). v5 restores "for a rule with only one stretching direction, like Lehmer's own" (Salem case: measure = house), as v2 and v3 had it.
- v4's hook ("how close can roots get to the circle, without landing on it? … nobody knows") was overstated: arbitrarily close is easy. v5 asks it as the viewer's guess, answers it in scene 6 ("as close as you like"), and says nobody can answer *Lehmer's sharper version*.
- "twists of two, three and seven" → "minus two, three and seven"; McMullen's result attached to the mirror group, not to the knot.

## New claims

| # | Scene | Claim | Kind | Status |
|---|---|---|---|---|
| V1 | s08 | The Coxeter element of the T(2,3,7) (E10) diagram has characteristic polynomial x¹⁰ + x⁹ − x⁷ − x⁶ − x⁵ − x⁴ − x³ + x + 1 | Computed (`coxeter-check.mjs`; also in the page, `facts.json` `coxMatchesLehmer: true`) | PASS |
| V2 | s08 | Iterating it, the growth per step tends to 1.17628 (1.17657 at step 40) | Computed | PASS |
| V3 | s08 | Two reflections compose to a rotation by twice the angle between the mirrors | Proved | PASS |
| V4 | s08 | McMullen: among Coxeter systems whose Coxeter element has spectral radius > 1, the smallest is Lehmer's number, attained by E10 | Cited: C. McMullen, Coxeter groups, Salem numbers and the Hilbert metric, Publ. IHÉS 95 (2002) | from memory |
| V5 | s08 | Lehmer's polynomial is the Alexander polynomial of the (−2, 3, 7) pretzel knot | Cited: E. Hironaka, The Lehmer polynomial and pretzel links, Canad. Math. Bull. 44 (2001) | from memory |
| V6 | s04, s08 | For a linear map of the torus, entropy = log of the Mahler measure | Cited: Yuzvinskii; Lind | standard |
| V7 | s12 | No integer polynomial of degree ≤ 54 has measure in (1, 1.17628) | Cited: Mossinghoff, Rhin & Wu, Exp. Math. 17 (2008) 451–458 (minimal measure for every even degree ≤ 54; odd degree is non-reciprocal, Smyth). Checked against the abstract and MathWorld, 12 Dec 2026 | PASS (abstract-level) |
| V9 | s07 | Lehmer's numbers |∏(αᵢⁿ − 1)| for his polynomial, n = 1…20: 1 1 1 9 1 1 1 9 1 1 1 81 1 169 841 9 1 1 1369 9; for x² − 3x + 1 the 20th is 228,826,125 | Computed (BigInt determinant, scratch check; recomputed in the page) | PASS |
| V10 | s12 | 700 polynomials drawn with a seeded generator from the cloud's family; roots and measures computed in the page | Computed | PASS |
| V11 | s06 | Smallest Mahler measure above 1 per degree among {−1,0,1} polynomials (degree 2–12): 1.618, 1.3247 (3–7), 1.2806 (8–9), 1.17628 (10–12) | Computed (`build/measures.json` minByDeg) | PASS |
| V12 | s09 | The smallest measures at degrees 3–7 equal the plastic number (Smyth's floor for unpaired rules); degrees 8–9 (1.2806) and 10–12 (1.17628) lie below it, so those polynomials are paired | Computed (minByDeg) + Smyth 1971 | PASS |
| V8 | s11 | For one stretching direction, Dimitrov's house^d ≥ 2^(1/4) gives a per-tick guarantee 2^(1/(4d)), which sinks to 1 | Proved from Dimitrov 2019 | PASS |
