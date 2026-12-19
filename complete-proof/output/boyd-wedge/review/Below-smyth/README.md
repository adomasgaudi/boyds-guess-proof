# Smyth's Mahler-measure bound

[`BelowSmyth.smyth_mahler_mathlib`](Smyth.lean) gives `θ ≤ M(P)` for a monic irreducible integer polynomial with nonzero constant coefficient and `P.reverse ≠ ±P`. The bound includes nonunits. The nonzero constant hypothesis excludes `P = X`, which has Mahler measure one.

```lean
theorem BelowSmyth.smyth_mahler_mathlib {P : ℤ[X]}
    (hm : P.Monic) (hi : Irreducible P)
    (h0 : P.coeff 0 ≠ 0) (hn : ¬ BoydClean.Reciprocal P) :
    BelowSmyth.theta ≤ (P.map (algebraMap ℤ ℂ)).mahlerMeasure

theorem BelowSmyth.smythMahler {P : ℤ[X]}
    (hP : BoydClean.Admissible P) (hn : ¬ BoydClean.Reciprocal P) :
    BoydClean.plastic ≤ Real.exp (BoydClean.logMahler P)
```

`BelowSmyth.mahler` is the modulus of the leading coefficient times the product of `max 1 ‖z‖` over the complex roots with multiplicity. `mahler_eq_mathlib` identifies this with Mathlib's Mahler measure. `mahler_eq_exp_logMahler` identifies it with the exponential of the project's logarithmic measure for monic polynomials. `theta_unique` proves that exactly one real `t > 1` satisfies `t ^ 3 = t + 1`. Its witness is `BoydClean.plastic`, constructed by the intermediate value theorem on `[1, 2]`. [Mathlib root-product theorem](../../../../godel-monodromy/lean/.lake/packages/mathlib/Mathlib/Analysis/Polynomial/MahlerMeasure.lean) · [Plastic number](../../../../godel-monodromy/lean/GodelMonodromy/BoydClean/Basic/Theta.lean)

## Proof

For a nonunit constant, Vieta gives `2 ≤ |P(0)| = ∏ |z| ≤ M(P)`. In the unit case a circle root would be shared by `P` and `P.reverse`, forcing reciprocity by irreducibility. The signed Blaschke products `h` and `g` use the interior roots and the reciprocals of the exterior roots, respectively. Their common constant is `c = 1/M(P)`. The normalized quotient `F = P(0)P/P.reverse` has integer coefficients since the denominator has constant one. The formal identity is `h = Fg` after casting the coefficients of `F` to the reals. [Integer quotient](../../../../godel-monodromy/lean/GodelMonodromy/BoydClean/Arith/LogSeries.lean) · [Blaschke factorization](../../../../godel-monodromy/lean/GodelMonodromy/BoydClean/Reduction/SchurTriple.lean)

Write `k` for the first positive index with `F_k ≠ 0`. Coefficient comparison gives `h_k − g_k = F_k c`. Each coefficient has absolute value at most `1 − c²` by Schur contraction, so `c ≤ 2(1 − c²)`. This yields `M(P) ≥ (1 + √17)/4`. For the sharp bound, the formal proof handles `c < 3/4` directly. For `c ≥ 3/4`, integrality and the same coefficient bound force `|F_k| = 1`. Swapping the products replaces `F` by its reciprocal and lets the proof use `F_k = 1`. [Schur contraction](../../../../godel-monodromy/lean/GodelMonodromy/BoydClean/Schur/Contraction.lean) · [Smyth 1971, §§2–3](https://www.researchgate.net/publication/247044379_On_the_Product_of_the_Conjugates_outside_the_unit_circle_of_an_Algebraic_Integer)

- If every coefficient strictly between `k` and `2k` vanishes, compare the coefficients at `2k`. Let `y = h_k` when `F_(2k) ≥ 1` and `y = −g_k` when `F_(2k) ≤ 0`. In either case `y ≥ y₀ = c² + c − 1 ≥ 0`. Combining the two second-order Schur inequalities shows that `(1+c)(c³+c²−1) + (y−y₀)((1−c)²+2(y+y₀)) ≤ 0`. This is `smyth_regular`.
- If the next nonzero coefficient occurs at `ℓ < 2k`, comparison at `ℓ` gives `|F_ℓ|c ≤ 3(1−c²)` and forces `|F_ℓ| = 1`. For `x = F_ℓ g_(ℓ−k)`, contraction at `0, ℓ−k, k, ℓ` gives `5c²/4 + (x+cγ)² + ((c−x+cγ)/2+cβ)² ≤ 2+γ²+β²` for all real `γ, β`. After optimizing in `β`, the inequality says a quadratic in `γ` is everywhere nonpositive. If `c³+c² > 1`, its discriminant is positive and the quadratic takes a positive value. This is `smyth_irregular`.

The two cases prove `inverse_mahler_cubic`. Multiplication by `M(P)³` gives `M(P) + 1 ≤ M(P)³`, which implies the claimed bound by the cubic comparison for the plastic number. [Lean coefficient cases](../../../../godel-monodromy/lean/GodelMonodromy/BoydClean/Rows/Smyth/Core.lean) · [Real inequalities](../../../../godel-monodromy/lean/GodelMonodromy/BoydClean/Rows/Smyth/Inequalities.lean) · [Smyth 1971, §§4–5](https://doi.org/10.1112/blms/3.2.169) · [Smyth's survey, §5.1](https://webhomes.maths.ed.ac.uk/~chris/papers/Smyth240707.pdf)

## Reproduce

From Desktop/coding, use the project's pinned toolchain and shared compiler guard through the stage script.

```powershell
python output/boyd-wedge/review/Below-smyth/stage.py --build
python output/boyd-wedge/review/Below-smyth/stage.py --interface
```

Both guarded checks passed on Lean 4.36.0. The second checked the exact `BoydClean.Below.SmythMahler` interface against the integration build's `INTERFACES.olean`. The checks reused existing project and Mathlib objects and found only `propext`, `Classical.choice`, and `Quot.sound`. The [verification log](verification.log) records the exact statements and their transitive axioms.
