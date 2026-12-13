# Statement and Basic (R2; paper draft, AI-only)

## Statement.lean — the objects of the theorem

Let P be an integer polynomial and let rts P be its complex roots, counted with multiplicity. `BoydIneq θ P` says that some root β has |β|^d ≥ θ^{3/2}, d = deg P; this is house(P)^d ≥ θ^{3/2} written without the word "house". In `BoydIneq` the number θ is a parameter (so that the definition is literally the working one); it is pinned down in the same file by the target statement `MainTheoremStatement`, which uses `plastic`, the real root of θ³ = θ + 1 (defined in Basic/Theta by the intermediate value theorem; `eq_plastic` shows every real solution equals it). Every row theorem takes the hypothesis θ³ = θ + 1; `boydIneq_iff_plastic` (Statement) turns any such conclusion into `BoydIneq plastic P`.

The class of polynomials considered (`Admissible`) is: monic, irreducible over ℤ, P(0) ≠ 0, and not a cyclotomic polynomial. `Reciprocal P` means P* = ±P, where P* (`P.reverse`) is z^d P(1/z).

Two numbers describe how the roots sit relative to the unit circle:
- k = `kIn P` is the number of roots strictly **inside** the circle (`insideRoots`). Warning for readers of BOYD-REDUCTION.md: that file counts roots outside.
- x = `logMahler P` is Σ log|β| over the roots strictly outside (`outsideRoots`). For every monic P this is log M(P), the logarithmic Mahler measure. (The unit condition |P(0)| = 1 is needed elsewhere: it makes the inside roots multiply to e^{−x}, see `prod_norm_insideRoots`.)

`ProvedRow P` lists the rows of the case split (reciprocal, non-unit, d ≤ 31, d ≤ 3k, k = 1, 2, 3, k = 4 with d ≥ 44, k = 5 with d ≥ 75). `MainTheoremStatement` is the TARGET: every admissible P in a proved row satisfies `BoydIneq plastic P`. It is only a definition (a Prop); it is not proved anywhere yet. It becomes a theorem in R5's assembly (MainTheorem), conditional on the trusted program inputs; the individual rows (Rows/*) are proved separately, the certificate rows are R5's. The definitions are the working ones verbatim; CrossCheck/R2 proves `BoydIneq`, `Reciprocal`, `kIn`, `logMahler`, `ProvedRow` are rfl-equal to BoydAssembly's.

Two hypothesis bundles name the standing assumptions: `NonReciprocalUnit P` (admissible, P(0) = ±1, not reciprocal) and, in Basic/Roots, `CircleFreeUnit P` (monic, P(0) = ±1, no root on the circle, `NoCircleRoot`). The first implies the second (`NonReciprocalUnit.toCircleFreeUnit`, Basic/UnitCircle).

## Basic/Theta.lean — the constant θ

`plastic` exists (intermediate value theorem on [1, 2]) and is the only real solution (`eq_plastic`). From θ³ = θ + 1 alone: 1 < θ < 3, and θ^{3/2} < 2 (because (θ^{3/2})² = θ³ = θ + 1 < 4). The last fact is the whole non-unit row (Rows/NonUnit): if |P(0)| ≥ 2 then house^d ≥ |P(0)| ≥ 2 > θ^{3/2}. The program constant L0 = 0.4218070 and the check exp(2 L0) > p2³ belong to the certificate rows (R5).

## Basic/Roots.lean — counting and sizing the roots

For monic P the root multiset has d elements and P = ∏(X − β) over ℂ (`map_complex_eq_prod`). Vieta gives |P(0)| = ∏|β| (`abs_coeff_zero_eq_prod`), so |P(0)| ≤ house^d (`abs_coeff_zero_le_house_pow`). Since P(0) is a non-zero integer, every admissible P has house ≥ 1 (`one_le_house`), and house > 1 when no root lies on the circle (`one_lt_house`).

The roots are closed under complex conjugation (`rts_conj`), and so is every set of roots defined by a condition on |β| (`filter_norm_conj`). This is what makes the inside and outside polynomials real (Basic/RealRootPoly).

`house P` (Basic/Roots) is the largest root modulus, defined as a supremum. Every root satisfies |β| ≤ house P (`norm_le_house`), some root attains it (`exists_root_norm_eq_house`), and `boydIneq_iff_house` rewrites Boyd's inequality as θ^{3/2} ≤ house(P)^d. The whole clean tree states its lemmas with `house P`; the pattern "a root β₀ with ∀ β, |β| ≤ |β₀|" survives only in the cross-checks, where the working statements use it (`house_eq_norm` converts).

If no root lies on the circle, the roots split as inside + outside (`rts_eq_inside_add_outside`), there are d − k outside roots, and for a unit the product of the moduli of the inside roots is 1/M = e^{−x} (`prod_norm_insideRoots`): the inside roots carry exactly the reciprocal of the Mahler measure. Finally x ≤ (d − k) log house (each outside root contributes at most log house; `logMahler_le_mul_log_house`). Positivity x > 0 for a non-reciprocal unit is a consequence of Lemma S0 (`logMahler_pos`, Reduction/LemmaS0: sinh x ≥ 1/4).

## Basic/UnitCircle.lean — no root on the circle

If P is admissible and not reciprocal, no root has |β| = 1 (`noCircleRoot_of_not_reciprocal`). Proof: on the circle P*(β) = β^d · conj(P(β)) (`aeval_reverse_of_norm_eq_one`, Basic/ComplexEval), so a root on the circle is a common root of P and P*. Over ℚ, P is irreducible (Gauss), so P divides P*; equal degrees give P* = c·P, and comparing constant terms (P*(0) = 1 since P is monic) gives c·P(0) = 1, so c = P(0) = ±1, i.e. P is reciprocal. This replaces the working hypothesis `NoUnimodularRoot`; no Kronecker theorem is needed.

## Basic/RealRootPoly.lean — real polynomials from conjugation-closed root sets

For a multiset s of complex numbers, `rootPoly s` = ∏_{ρ∈s}(X − ρ). If s is closed under conjugation, its coefficients are real, and `realRootPoly s` (the polynomial of their real parts) is a monic real polynomial whose complexification is exactly ∏(X − ρ). Its degree is |s|, its constant term has modulus ∏|ρ|, and its complex zeros are the elements of s. This is a definition, not a choice: the real parts are computed coefficient by coefficient (`realPart`).

## Basic/MahlerRadius.lean and Basic/Ronkin.lean (ROUCHE, promoted 13 Dec) — counting roots by circle averages

- **MahlerRadius.**
  - `countInDisc p r` is the number of roots of a complex polynomial in |z| < r. It is the project's single disc-count notion.
  - `onRadius p r` = p(r·), and M(p(r·)) = |lead|·∏ max(r, |a|) (`mahlerMeasure_onRadius`).
  - With no root between r₁ and r₂: log M(p(r₂·)) = log M(p(r₁·)) + countInDisc p r₁·log(r₂/r₁) (`logMahlerMeasure_onRadius_eq`).
- **Ronkin.** `ronkin P t` = log M(P(e^t·z)) = Σ_β log max(e^t, |β|) (`ronkin_eq_sum`). For admissible P (`ronkin_value_slope_kink`):
  - it is convex;
  - it is piecewise linear with integer slopes: the slope is the number of roots below e^t (`ronkin_sub`);
  - its value at 0 is x = logMahler P;
  - its slope just left of 0 is k = kIn P;
  - beyond log house its slope is d.

  Convexity then gives the phase-triangle edge x ≤ (d − k)·log house (`logMahler_le_mul_log_house_by_convexity`). That is the same statement as `logMahler_le_mul_log_house` above, proved here by "chord slope ≥ left slope"; `CrossCheck/Inertia` states both routes with the identical statement. Paper paragraph and figure: `explain/Explore.Ronkin.md`.

