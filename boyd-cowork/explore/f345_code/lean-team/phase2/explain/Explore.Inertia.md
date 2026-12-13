Status (13 Dec 2026, about 06:00): **PROVED and PROMOTED to STRICT.** The inertia theorem is unconditional. It now lives in the strict Schur chapter (`Schur/RootCount`, `Schur/ContractiveStep`, `Schur/Inertia`, `Schur/CountedConfinement`). `Explore/Inertia.lean` (102 lines) keeps only:
- the exploratory statement `InertiaStatement`, proved from the strict theorem in `CrossCheck/Inertia`;
- the Lean refutation of the naive count;
- the factorisation remark.

No `sorry`, no comments; axioms [propext, Classical.choice, Quot.sound]. AI-only, unrefereed. This file replaces the earlier revisions, which carried three different statuses.

# Inertia: the Schur–Cohn chain counts the roots inside and outside

## The theorem (strict `inertia`, Schur/Inertia.lean)

Let u be a real polynomial of degree n with no root on the unit circle. Run the Schur–Cohn chain u_0 = u, u_{j+1} = (u_j − γ_j·u_j*)/z with γ_j = u_j(0)/lead(u_j), and write `chainParam u j` for γ_j. Assume no γ_j² = 1. Then

  **#roots inside = #{ j < n : ∏_{i≤j}(1 − γ_i²) > 0 },   #roots outside = #{ j < n : ∏_{i≤j}(1 − γ_i²) < 0 }**

(`chainInside`, `chainOutside`). This is the classical Schur–Cohn–Jury count (Marden, *Geometry of polynomials*, §42–43, recalled).

**Why the signs work.** Each step removes one root from the current "inside" set.
- If |γ| < 1, then insideCount(step u) + 1 = insideCount u and the outside count is unchanged (`insideCount_schurCohnStep_add_one_of_sq_lt_one`, `counts_schurCohnStep_of_sq_lt_one`). This is Rouché's statement, proved by a Jensen-formula homotopy: see `explain/Schur.ContractiveStep.md`.
- If |γ| > 1, then step(u) = −γ·step(u*) (`schurCohnStep_eq_C_mul_step_reverse`), and γ(u*) = 1/γ(u) (`schurCohnParam_reverse`). So a |γ| > 1 step is a |γ| < 1 step on the reversed polynomial. Reversal swaps inside and outside (`complexRoots_reverse`, `insideCount_reverse`, `outsideCount_reverse`), so the counts swap and then one root is removed (`counts_schurCohnStep_of_one_lt_sq`).

A root removed at step j was an original inside root exactly when an even number of swaps happened up to and including step j, i.e. when ∏_{i≤j}(1 − γ_i²) > 0. The degree drop is derived from the counts, not assumed.

## Corollaries (all strict, all proved)

| corollary | Lean name | file |
|---|---|---|
| all roots inside ⟸ all \|γ_j\| < 1 (the converse Schur–Cohn theorem, now the all-positive corner of inertia) | `rootsInDisc_of_abs_schurCohnParam_lt` | Schur/SchurCohnConverse |
| circle roots cannot survive a chain with all \|γ_j\| < 1 (independent of inertia: a direct induction, used as an input of the converse) | `noRootOnCircle_of_abs_schurCohnParam_lt` | Schur/SchurCohnElementary |
| the same converse by a purely algebraic induction (second route, kept on purpose) | `rootsInDisc_of_abs_schurCohnParam_lt_by_induction` | Schur/SchurCohnElementary |
| all roots inside ⟺ all n partial products positive | `rootsInDisc_iff_chainInside_eq` | Schur/SchurCohnConverse |
| index bound: m leading parameters with γ² < 1 force m ≤ #inside | `le_insideCount_of_sq_lt_one` | Schur/Inertia |
| counted confinement: #{\|z\| < ρ} from the chain of u(ρz); annulus counts; two annuli | `countInDisc_eq_chainInside`, `countInAnnulus_add_chainInside`, `roots_in_two_annuli` | Schur/CountedConfinement |
| confinement predicate ⟺ count = degree | `rootsInAnnulus_iff_countInAnnulus`, `confined_iff_counted` | Schur/CountedConfinement |

## What stays in Explore/Inertia.lean

- **The naive count is FALSE, now in Lean.** `NaiveOutsideCount` is the statement "#roots outside = #{j : γ_j² > 1}", and `not_naiveOutsideCount` refutes it with u = (z − 2)(z − 3) (`twoThree`):
  - γ_0 = 6, since u − 6u* = −35z² + 25z;
  - so step(u) = −35z + 25 (`schurCohnStep_twoThree`), and γ_1 = −5/7;
  - #{γ_j² > 1} = 1, but both roots are outside (`outsideCount_twoThree`).

  What #{|γ_j| > 1} counts is the number of sign changes of the partial products, not the outside roots.
- **Counting by certified factorisation** (`insideCount_eq_of_factor`). If u = p·q, p passes the disc test, q(0) ≠ 0 and q* passes the disc test, then #inside = deg p, without any analytic input. It is useful only where an exact factorisation is available.

## Relation to the series-side theorems (corrected wording)

The strict index bound of R2 concerns the Schur parameters of the power series c_in and c_out, not this polynomial chain. The series↔polynomial bridge (`schurParam_blaschke`: the Schur parameters of the Blaschke product of u equal the Schur–Cohn parameters of u) is strict since Schur round 1, **but only for u with all roots in the disc, i.e. signature (n, 0). The bridge is missing for a general root signature.** So inertia gives an independent polynomial-side index bound (`le_insideCount_of_sq_lt_one`). It is connected to R2's series theorem only in the (n, 0) case.

## What it explains and predicts

- **One algorithm, one invariant.** The signature (k, d − k) is the pair (chainInside, chainOutside) of one algorithm. A swap step is a reflection of the whole medium (z ↦ 1/z̄).
- **Counted confinement** turns "exactly r roots in this annulus" into finite chain computations. This is the input of the m = 3 staircase for k = 4 (`Explore/SplitConfinement`, `explain/Explore.SplitConfinement.md`).
- **What it does not do.** It gives no new inequality for Boyd's problem; it unifies the counting tools.
