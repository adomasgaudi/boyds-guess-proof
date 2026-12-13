Status (13 Dec 2026, about 06:00): STRICT, builds. `Schur/ContractiveStep.lean` (197 lines; formerly `Explore/RoucheJensen.lean`) and `Basic/MahlerRadius.lean` (64 lines). No comments, no `sorry`; axioms [propext, Classical.choice, Quot.sound]. AI-only, unrefereed. Author: ROUCHE.

# ContractiveStep: a |γ| < 1 Schur–Cohn step removes exactly one inside root (Rouché by Jensen)

## Statement

`insideCount_schurCohnStep_add_one_of_sq_lt_one`: if u ≠ 0, deg u ≥ 1, u has no root on the unit circle and γ² < 1, then

  insideCount(step u) + 1 = insideCount u.

`counts_schurCohnStep_of_sq_lt_one` adds three facts:
- step u ≠ 0;
- step u has no root on the circle;
- the outside count is unchanged.

## The paper paragraph

Mathlib has no Rouché theorem and no argument principle, so the count is made by Jensen's formula and a homotopy instead.

1. **Counting with two circles** (`Basic/MahlerRadius`). For a complex polynomial p, the Mahler measure of p(r·) is |lead p|·∏_a max(r, |a|) (`mahlerMeasure_onRadius`). If no root lies in r₁ ≤ |z| ≤ r₂, the two log-Mahler measures differ by `countInDisc p r₁`·log(r₂/r₁) (`logMahlerMeasure_onRadius_eq`). So the number of roots inside a circle is a difference of two circle averages of log|p|, divided by log(r₂/r₁).
2. **A thin annulus** (`exists_annulus_dominated`). On |z| = 1 we have |u*| = |u| ≠ 0 and |γ| < 1. So by compactness of the circle, |γ u*| < |u| on a closed annulus r₁ ≤ |z| ≤ r₂ around it.
3. **The homotopy** w_t = u − tγu*, 0 ≤ t ≤ 1 (`schurHomotopy`). No w_t vanishes on that annulus. Both Mahler measures of w_t are averages of a continuous, nowhere-zero integrand, so they are continuous in t. Hence the count, which is their difference divided by log(r₂/r₁), is a continuous natural number on [0, 1], and therefore constant (`countInDisc_schurHomotopy_zero_eq_one`).
4. **Assembly.** At t = 0 the polynomial is u. At t = 1 it is u − γu* = z·step(u), whose extra root z = 0 gives the "+1".

This is Rouché's theorem in its homotopy form, with Jensen's formula as the counting device. It needs neither a branch of log nor a contour integral.

## Why this proof matters beyond the step

The same function, t ↦ log M(p(e^t·)), is the Ronkin function of `Basic/Ronkin` (`explain/Explore.Ronkin.md`, strict section in Statement-Basic.md). The count is its slope. So "the number of inside roots cannot change while no root crosses the annulus" is the statement that an integer slope of a convex function cannot jump while no kink moves through the interval.

## One notion of count

`countInDisc (p : ℂ[X]) (r : ℝ)` (Basic/MahlerRadius) is the only count by disc.
- `insideCount u` (defined in Schur/RootCount symmetrically with `outsideCount` and `countInAnnulus`) equals `countInDisc (u.map (algebraMap ℝ ℂ)) 1` by `rfl` (`insideCount_eq_countInDisc`).
- The radius-ρ count of a real u is written `countInDisc (u.map (algebraMap ℝ ℂ)) ρ`.
- Dilation has one meaning in two vocabularies: `onRadius` on ℂ[X], `dilate` on ℝ[X], bridged by `map_dilate`.

The continuity lemma is named for its specific hypothesis: `continuous_logMahlerMeasure_onRadius_schurHomotopy`.

## The converse Schur–Cohn theorem: two routes, both kept

The strict converse (`rootsInDisc_of_abs_schurCohnParam_lt`) is now proved as the all-inside corollary of inertia, and so rests on this file's analytic step. The elementary induction is kept as a second proof (`rootsInDisc_of_abs_schurCohnParam_lt_by_induction`, Schur/SchurCohnElementary). The inertia route explains the converse as one corner of a signature count; the elementary route shows that this corner alone needs only algebra.
