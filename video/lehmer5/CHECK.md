# Check: "Lehmer's question" version 5 (iteration 2 of the push to channel level)

12 Dec 2026. Video: `video/lehmer5/lehmer-v5.mp4`. Built from `video/lehmer3` (v3) through `video/lehmer4` (v4, iteration 1). Claims carried over: `../lehmer3/CHECK.md` (N1–N8) and `../LEHMER-CHECK.md`. **No human mathematician has checked this video or the project's own results.**

## Iterations (independent reviewer, fresh agent each time, rubric in `deck/video-quality/rubric.json`)

| Version | Mean of 20 | Main changes |
|---|---|---|
| v3 | 3.20 | root-cloud remake of v2 |
| v4 | 3.55 | prediction prompts, the tempting wrong answer (xⁿ − 2), E10 / pretzel-knot chapter, project detour moved to the end card |
| v5 | see the quality map | held 3.5 s prediction beats with choices on screen; the hook's literal question answered in scene 6 and replaced by Lehmer's sharper one; the wall corrected and drawn on the Dobrowolski chart; scene 8 split, with a two-mirror demonstration |

## Corrections made after review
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
| V8 | s11 | For one stretching direction, Dimitrov's house^d ≥ 2^(1/4) gives a per-tick guarantee 2^(1/(4d)), which sinks to 1 | Proved from Dimitrov 2019 | PASS |
