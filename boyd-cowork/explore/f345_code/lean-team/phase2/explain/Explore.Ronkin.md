Status (13 Dec 2026, about 06:00): PROMOTED to STRICT as `Basic/Ronkin.lean` (177 lines; namespace BoydClean; builds; no comments, no `sorry`; axioms [propext, Classical.choice, Quot.sound]). `Explore/Ronkin.lean` is removed. AI-only, unrefereed. Author: ROUCHE. Source idea: CURIOSITY.md §R9.2.

# Explore/Ronkin: the bounded quantity and the row index are the value and the slope of one convex function

## The function

For a monic integer polynomial P, define

  N_P(t) = log M(P(e^t z)) = the average of log|P| over the circle |z| = e^t

(`ronkin P t`, built from Mathlib's `logMahlerMeasure` and `onRadius` of `Basic/MahlerRadius`). This is the one-variable Ronkin function of P. By the root formula for the Mahler measure (`ronkin_eq_sum`):

  N_P(t) = Σ_β log max(e^t, |β|),

which equals Σ_β max(t, log|β|) for β ≠ 0 (`rootTerm_eq_max`).

## The theorem (`ronkin_value_slope_kink`)

For an admissible P (monic, irreducible, P(0) ≠ 0, not cyclotomic):
1. **N_P is convex on ℝ** (`convexOn_ronkin`). Each root contributes t ↦ max(t, log|β|), a maximum of two affine functions; a sum of convex functions is convex.
2. **The value at 0 is the Mahler measure: N_P(0) = x = log M(P)** (`ronkin_zero`).
3. **The slope just left of 0 is the number of inside roots.** There is ε > 0 with N_P(t) = x + k·t on [−ε, 0], where k = `kIn P` (`exists_ronkin_eq_left_of_zero`). This needs NO hypothesis on roots on the unit circle: a circle root contributes max(t, 0) = 0 for t ≤ 0. So the statement is slightly stronger than requested.
4. **Beyond the last kink the slope is d**: N_P(t) = d·t for t ≥ log house(P) (`ronkin_of_log_house_le`).

**Piecewise linearity with integer slopes** (`ronkin_sub`). If no root modulus lies strictly between e^{t₁} and e^{t₂}, then

  N_P(t₂) − N_P(t₁) = #{β : |β| ≤ e^{t₁}}·(t₂ − t₁).

So N_P is affine on every interval free of root moduli, with slope the number of roots of modulus below e^t. The kinks are exactly at the log-moduli of the roots.

## The phase-triangle inequality from convexity (`logMahler_le_mul_log_house_by_convexity`)

  x ≤ (d − k)·log house(P), whenever house(P) ≥ 1.

Proof, in one line of convexity: the chord slope of N_P on [0, L], L = log house, is (d·L − x)/L. It is at least the slope just left of 0, which is k (`ConvexOn.slope_mono_adjacent`). If L = 0, then N_P(0) = d·0 gives x = 0.

**Cross-check.** `CrossCheck/Inertia` states the inequality twice with the identical explicit statement: `phaseTriangle_by_convexity` (this route) and `phaseTriangle_by_outside_roots` (the clean `Basic/Roots.logMahler_le_mul_log_house`, which sums over the outside roots). The earlier proof-irrelevance `rfl` device is gone.

## The paper paragraph

Everything the proof bounds and everything it is organised by can be read off one convex, piecewise-linear function, the Ronkin function N_P(t) = log M(P(e^t z)):
- its **value** at t = 0 is x = log M(P), the bounded quantity;
- its **slope** just left of 0 is k, the row index of the proof;
- its **last kink** is log house(P), the quantity in Boyd's inequality: house^d ≥ θ^{3/2} says that the last kink is at least L_B/d;
- beyond the last kink its slope is d, the degree.

Convexity alone then gives the house edge of the phase triangle, x ≤ (d − k)·log house. Smyth's edge x ≥ log θ is a statement about the value N_P(0) alone. The Jensen proof of inertia (RoucheJensen) is the same picture under deformation: the slope between two radii is an integer, and it cannot jump while no kink crosses the annulus. In tropical language the kinks form the amoeba of P (here, the set of log-moduli), and the slope on a complementary interval is the order of that component (Forsberg–Passare–Tsikh).

## What it does not do

- N_P sees only the root moduli. Reciprocity, and all the arithmetic (f ∈ ℤ⟦z⟧), are invisible to it. This is the clean "analysis vs arithmetic" split (CURIOSITY R9.2).
- The left slope is stated as an affine identity on [−ε, 0], not as a derivative. A `HasDerivWithinAt` form would be a short corollary if anyone needs it.
