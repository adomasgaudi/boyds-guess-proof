# SOURCES: where every statement in the video comes from

Video: `video/spacetime/spacetime-hedgehog.mp4`. Made 2026-12-08 (Vilnius time). Every spoken line, with its label and source, is in `SCRIPT.md`; every on-screen number is recomputed by `check-numbers.mjs` (results in `CHECK.md`).

## Project files used (all read on 2026-12-08)

| Topic | File, location |
|---|---|
| Dimitrov's chain: √(P₂P₄) ∈ ℤ[[1/x]] from P₄ ≡ P₂ mod 4; hedgehog cut set with 2n spikes; Bertrandias' criterion, threshold cap < 1; Dubinin's bound L·4^(−1/N), equality for the regular star; R < 2^(1/(4n)); segment capacity L/4 | `explore/DIMITROV-CONSTANT.md` Verdict 1, §1 table; checked in `explore/DIMITROV-CONSTANT-CHECK.md` Verdict (1) |
| The lossy step; Conjecture A; alternating star ↦ segment [−bⁿ, aⁿ] under z ↦ zⁿ; t² + t < 4; c = 0.2228; ceiling for odd n | `explore/DIMITROV-CONSTANT.md` Verdict 1, §2; `explore/DIMITROV-CONSTANT-CHECK.md` Verdict (2), (3); `post/POST-DRAFT-2.md` ("The one lossy step", ceiling sentence) |
| Numerics: exact solver, n = 1…6, six length ratios, all orders n ≤ 4, sampled n = 5, 6, worst ratio 1 + 6.7·10⁻¹³ | `explore/DIMITROV-CONSTANT-CHECK.md` Verdict (2) |
| Scatter of best capacity / formula (n = 2, 3; alternating vs clustered) | `post/dimitrov-figure.facts.json` `points` (read at render time) |
| Lehmer's polynomial, house 1.17628, 8 conjugates on the circle, cap(K) = 1.049 | `post/dimitrov-figure.facts.json`; house and circle count recomputed in `check-numbers.mjs` |
| 1965 conjecture settled by Dimitrov in 2019 (arXiv 1912.12545; Annals) | `explore/TARGETS-1.md` L26 |
| Schinzel–Zassenhaus 1965 | `explore/KAPPA-BOUND.md` L125 (cited there from Voutier 1996) |
| Vesselin Dimitrov (first name) | `explore/NOVELTY-QUICK.md` L11, `explore/PRIOR-ART-2.md` L62 |
| Kronecker 1857 | `explore/EXPLORE-1.md` L64, `explore/KAPPA-BOUND.md` L25 |
| Capacity = transfinite diameter | `explore/TWO-LENGTH-PROOF.md` L42 |
| Dubinin 2014 book, Exercise 4.4(7), pp. 120–121: the four-spike case as an unanswered question, in a stronger (disc) form; unread pages | `explore/DUBININ-SOURCES-2.md` Verdict 1, 4 |
| Two November 2026 preprints (He, Zenodo 24225091; shou, Zenodo 24143384), unrefereed, together (log 2)/2 = 0.3466; determinant inequality (He, non-reciprocal) and 2-adic Hankel divisibility plus capacity in the trace plane (shou, reciprocal); no step shared with the hedgehog route | `explore/PREPRINTS-CHECK.md` Verdict 1–2, §1, §4 |
| Neither a proof nor a counterexample of the exercise is known | `explore/DUBININ-SOURCES-2.md` Verdict 1, 4; `explore/DUBININ-EXERCISE-FABLE.md` Verdict |

## Standard facts used without a project file

- Logarithmic capacity of a disc of radius r is r; the far-field description (Green's function = log|z| − log cap + o(1)). Textbook potential theory (e.g. Ransford, *Potential Theory in the Complex Plane*); not re-read for this video.
- x^n − 2 has house 2^(1/n) ≈ 1 + (log 2)/n: arithmetic, checked in `check-numbers.mjs`.

## Computed for this video

- `roots.mjs`: all roots of zᵈ + c₁zᵈ⁻¹ + … + c_d with cᵢ ∈ {−1, 0, 1}, d ≤ 10, constant term non-zero (59,048 polynomials, 560,966 roots; 38 runs did not reach the 10⁻¹² stopping test, all from polynomials with repeated roots, plotted anyway). Polynomials with constant term 0 are skipped: their roots are 0 plus roots already plotted.
- `scene.html` `equilibrium()`: a collocation solver for the charge distribution on a union of segments, used only to draw equipotential lines and the "same far field" disc. Self-test (`node render.mjs selftest`): segment of length 2 → 0.5019 (exact 0.5), regular 6-star → 0.7944 (exact 0.7937), alternating 3-star b = 0.62 → 0.6772 (exact 0.6765). It is an illustration, accurate to about 0.4 %; no claim rests on it.

## Not used

No outside web source was read for this video. No channel names, logos, music or likenesses. On the user's instruction the video states only mathematics: the project's own claimed results (Theorem J), its people, tools and costs are not mentioned.
