import GodelMonodromy.BoydF345A.Sch5Defs
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp

/-!
# T3: the Schur-remainder bound statements for m = 4, 5 (AI-only, unrefereed, 12 Dec 2026)

Agreed with T7 (T7.md, 23:25): T3 owns these statements; T7 proves them from a kernel-checked box tree
(`check4T_sound : … → BoydTeam.T3.RemBound4 …`).  Same shape and argument order as T7's `RemBound3`.

A real Schur function `c = e^{-x} exp(Σ I_n z^n/n)` has parameters `γ_j ∈ [-1, 1]` and (BOYD-F345 (2.2);
Lean: `BoydTeam.T3.schur_I_formula`), with `S = sinh x`, `K = cosh x`,
  `I_n = C_n(S, K, γ1, .., γ(n-1)) + 2 n S Π_{j<n} (1 - γj²) γn`,
`C_n = BoydF345A.SchurAlgebra5.C_n` (centres of `schur_poly.py`; the last arguments are unused, we pass
`γ1 γ2 γ3 γ4 0`).  `RemBound4 sig x1 x2 lo1 hi1 lo2 hi2 lo3 hi3 T` says: whenever `x ∈ [x1, x2]` and
`I_n ∈ [lo_n, hi_n]` for `n < 4`,
      `sig · I_4 − 2·4·sinh x < T`   or   `4 sinh x (1 − γ1²)(1 − γ2²) < 1`   (the cap rule, product over j ≤ m − 2).
This is the claim of `schur_rig3.prove_box(4, sig, x1, x2, Ilo, Ihi, T, sub=True, cap=True)`.  Same for m = 5.
-/

namespace BoydTeam.T3

open BoydF345A.SchurAlgebra5 (C1 C2 C3 C4 C5)

/-- `I_n` as an affine function of `γ_n` (with `S = sinh x`, `K = cosh x`). -/
noncomputable def In1 (x γ1 : ℝ) : ℝ :=
  C1 (Real.sinh x) (Real.cosh x) γ1 0 0 0 0 + 2 * 1 * Real.sinh x * γ1
noncomputable def In2 (x γ1 γ2 : ℝ) : ℝ :=
  C2 (Real.sinh x) (Real.cosh x) γ1 γ2 0 0 0 + 2 * 2 * Real.sinh x * (1 - γ1 ^ 2) * γ2
noncomputable def In3 (x γ1 γ2 γ3 : ℝ) : ℝ :=
  C3 (Real.sinh x) (Real.cosh x) γ1 γ2 γ3 0 0 + 2 * 3 * Real.sinh x * (1 - γ1 ^ 2) * (1 - γ2 ^ 2) * γ3
noncomputable def In4 (x γ1 γ2 γ3 γ4 : ℝ) : ℝ :=
  C4 (Real.sinh x) (Real.cosh x) γ1 γ2 γ3 γ4 0
    + 2 * 4 * Real.sinh x * (1 - γ1 ^ 2) * (1 - γ2 ^ 2) * (1 - γ3 ^ 2) * γ4
noncomputable def In5 (x γ1 γ2 γ3 γ4 γ5 : ℝ) : ℝ :=
  C5 (Real.sinh x) (Real.cosh x) γ1 γ2 γ3 γ4 0
    + 2 * 5 * Real.sinh x * (1 - γ1 ^ 2) * (1 - γ2 ^ 2) * (1 - γ3 ^ 2) * (1 - γ4 ^ 2) * γ5

/-- **Schur remainder bound, m = 4** (claim of `prove_box(4, …, sub=True, cap=True)`). -/
def RemBound4 (sig : ℤ) (x1 x2 lo1 hi1 lo2 hi2 lo3 hi3 T : ℚ) : Prop :=
  ∀ x γ1 γ2 γ3 γ4 : ℝ, (x1 : ℝ) ≤ x → x ≤ (x2 : ℝ) → |γ1| ≤ 1 → |γ2| ≤ 1 → |γ3| ≤ 1 → |γ4| ≤ 1 →
    (lo1 : ℝ) ≤ In1 x γ1 → In1 x γ1 ≤ (hi1 : ℝ) →
    (lo2 : ℝ) ≤ In2 x γ1 γ2 → In2 x γ1 γ2 ≤ (hi2 : ℝ) →
    (lo3 : ℝ) ≤ In3 x γ1 γ2 γ3 → In3 x γ1 γ2 γ3 ≤ (hi3 : ℝ) →
    (sig : ℝ) * In4 x γ1 γ2 γ3 γ4 - 2 * 4 * Real.sinh x < (T : ℝ)
      ∨ 4 * Real.sinh x * (1 - γ1 ^ 2) * (1 - γ2 ^ 2) < 1

/-- **Schur remainder bound, m = 5** (claim of `prove_box(5, …, sub=True, cap=True)`). -/
def RemBound5 (sig : ℤ) (x1 x2 lo1 hi1 lo2 hi2 lo3 hi3 lo4 hi4 T : ℚ) : Prop :=
  ∀ x γ1 γ2 γ3 γ4 γ5 : ℝ, (x1 : ℝ) ≤ x → x ≤ (x2 : ℝ) → |γ1| ≤ 1 → |γ2| ≤ 1 → |γ3| ≤ 1 → |γ4| ≤ 1 →
    |γ5| ≤ 1 →
    (lo1 : ℝ) ≤ In1 x γ1 → In1 x γ1 ≤ (hi1 : ℝ) →
    (lo2 : ℝ) ≤ In2 x γ1 γ2 → In2 x γ1 γ2 ≤ (hi2 : ℝ) →
    (lo3 : ℝ) ≤ In3 x γ1 γ2 γ3 → In3 x γ1 γ2 γ3 ≤ (hi3 : ℝ) →
    (lo4 : ℝ) ≤ In4 x γ1 γ2 γ3 γ4 → In4 x γ1 γ2 γ3 γ4 ≤ (hi4 : ℝ) →
    (sig : ℝ) * In5 x γ1 γ2 γ3 γ4 γ5 - 2 * 5 * Real.sinh x < (T : ℝ)
      ∨ 4 * Real.sinh x * (1 - γ1 ^ 2) * (1 - γ2 ^ 2) * (1 - γ3 ^ 2) < 1

end BoydTeam.T3
