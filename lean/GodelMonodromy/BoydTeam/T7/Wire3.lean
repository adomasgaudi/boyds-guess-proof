/-
T7 (Lean team, AI-written, 12 Dec 2026, unrefereed).  From `RemBound3` to the `hbb` field of
`BoydF345Chain.Mode.bb` (m = 3).

`hbb_of_rem3`: if the remainder bound holds on an x-cell [x1, x2] with the cell's I-box [lo_n, hi_n] (n = 1, 2)
and threshold T, then at every configuration in that cell whose Schur data (γ1, γ2 shared by c_in and c_out,
γ3 = γm for c_in, γm' for c_out) satisfy the bounds, the code's B&B alternative holds:
      sig · I_3 − 2·3·sinh x < T    or    |S_3| < 3.
The second alternative comes from the cap 4 sinh x (1 − γ1²) < 1 and the product form of Lemma S0
(`BoydF345A.S0Index.lemma_S0`, first component).  The shape of `hI` is the one of `BoydAssembly.ReductionData.hI`
for m = 3, with centre C = C3(sinh x, cosh x, γ1, γ2, ·).
-/
import GodelMonodromy.BoydTeam.T7.Rem3
import GodelMonodromy.BoydF345A.S0Index

namespace BoydTeam.T7.Rem3

open BoydF345.SchurAlgebra3 (C1 C2 C3)
open Finset

theorem prod_Ico_1_3 (γ : ℕ → ℝ) : ∏ j ∈ Ico 1 3, (1 - γ j ^ 2) = (1 - γ 1 ^ 2) * (1 - γ 2 ^ 2) := by
  rw [show Ico 1 3 = {1, 2} by decide]; simp

/-- **hbb_of_rem3.**  The B&B result of one cell gives `Mode.bb`'s alternative at m = 3. -/
theorem hbb_of_rem3 {sig : ℤ} {x1 x2 lo1 hi1 lo2 hi2 T : ℚ} (hrem : RemBound3 sig x1 x2 lo1 hi1 lo2 hi2 T)
    {x Sm Im γm : ℝ} (γ : ℕ → ℝ) (hx1 : (x1 : ℝ) ≤ x) (hx2 : x ≤ (x2 : ℝ)) (hx0 : 0 ≤ x)
    (hγ : ∀ j, |γ j| ≤ 1) (hγm : |γm| ≤ 1)
    (hl1 : (lo1 : ℝ) ≤ C1 (Real.sinh x) (Real.cosh x) (γ 1) (γ 2) γm + 2 * 1 * Real.sinh x * γ 1)
    (hh1 : C1 (Real.sinh x) (Real.cosh x) (γ 1) (γ 2) γm + 2 * 1 * Real.sinh x * γ 1 ≤ (hi1 : ℝ))
    (hl2 : (lo2 : ℝ) ≤ C2 (Real.sinh x) (Real.cosh x) (γ 1) (γ 2) γm
      + 2 * 2 * Real.sinh x * (1 - γ 1 ^ 2) * γ 2)
    (hh2 : C2 (Real.sinh x) (Real.cosh x) (γ 1) (γ 2) γm
      + 2 * 2 * Real.sinh x * (1 - γ 1 ^ 2) * γ 2 ≤ (hi2 : ℝ))
    (hI : Im = C3 (Real.sinh x) (Real.cosh x) (γ 1) (γ 2) γm
      + 2 * ((3 : ℕ) : ℝ) * Real.sinh x * (∏ j ∈ Ico 1 3, (1 - γ j ^ 2)) * γm)
    (hS0 : |Sm| ≤ 4 * ((3 : ℕ) : ℝ) * Real.sinh x * (∏ j ∈ Ico 1 3, (1 - γ j ^ 2))) :
    (sig : ℝ) * Im - 2 * ((3 : ℕ) : ℝ) * Real.sinh x < (T : ℝ) ∨ |Sm| < ((3 : ℕ) : ℝ) := by
  rw [prod_Ico_1_3] at hI hS0
  rcases hrem x (γ 1) (γ 2) γm hx1 hx2 (hγ 1) (hγ 2) hγm hl1 hh1 hl2 hh2 with h | h
  · left
    have e : (sig : ℝ) * Im - 2 * ((3 : ℕ) : ℝ) * Real.sinh x
        = (sig : ℝ) * (C3 (Real.sinh x) (Real.cosh x) (γ 1) (γ 2) γm
          + 2 * 3 * Real.sinh x * (1 - γ 1 ^ 2) * (1 - γ 2 ^ 2) * γm) - 2 * 3 * Real.sinh x := by
      rw [hI]; push_cast; ring
    rw [e]; exact h
  · right
    have a2 := one_sub_sq_nonneg' (hγ 2)
    have a2' : 1 - γ 2 ^ 2 ≤ 1 := by nlinarith [sq_nonneg (γ 2)]
    have a1 := one_sub_sq_nonneg' (hγ 1)
    have hsh : 0 ≤ Real.sinh x := Real.sinh_nonneg_iff.mpr hx0
    have hA : 0 ≤ 4 * Real.sinh x * (1 - γ 1 ^ 2) := by positivity
    have : 4 * ((3 : ℕ) : ℝ) * Real.sinh x * ((1 - γ 1 ^ 2) * (1 - γ 2 ^ 2))
        = 3 * ((4 * Real.sinh x * (1 - γ 1 ^ 2)) * (1 - γ 2 ^ 2)) := by push_cast; ring
    rw [this] at hS0
    have h3 : (4 * Real.sinh x * (1 - γ 1 ^ 2)) * (1 - γ 2 ^ 2) ≤ 4 * Real.sinh x * (1 - γ 1 ^ 2) := by
      have := mul_le_mul_of_nonneg_left a2' hA; linarith
    push_cast; linarith

end BoydTeam.T7.Rem3

#print axioms BoydTeam.T7.Rem3.check3T_sound
#print axioms BoydTeam.T7.Rem3.hbb_of_rem3
#print axioms BoydTeam.T7.ub_sound
