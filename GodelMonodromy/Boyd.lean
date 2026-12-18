import GodelMonodromy.BoydClean.Reciprocal.Row
import GodelMonodromy.BoydClean.LargeDegree.Row
import GodelMonodromy.BoydClean.KFour.Small
import GodelMonodromy.BoydClean.KFive.Unified.Rows

set_option autoImplicit false
namespace BoydClean
open Polynomial

theorem boydExtended {P : ℤ[X]} (hm : P.Monic) (hi : Irreducible P) (h0 : P.coeff 0 ≠ 0)
    (hnc : ∀ n : ℕ, P ≠ cyclotomic n ℤ) {θ : ℝ} (hθ : θ ^ 3 = θ + 1)
    (range : (Reciprocal P ∨ ¬ IsUnit (P.coeff 0) ∨ P.natDegree ≤ 3 * kIn P ∨
      31 * kIn P ≤ P.natDegree ∨ kIn P ≤ 3) ∨
      (kIn P = 4 ∧ (P.natDegree ≤ 31 ∨ 60 ≤ P.natDegree)) ∨
      (kIn P = 5 ∧ 75 ≤ P.natDegree)) :
    θ ^ ((3 : ℝ) / 2) ≤ house P ^ P.natDegree := by
  have hp : Admissible P := ⟨hm, hi, h0, hnc⟩
  rw [eq_plastic hθ, ← boydIneq_iff_house hp]
  by_cases hr : Reciprocal P
  · exact Reciprocal.reciprocal P hp hr
  by_cases hu : IsUnit (P.coeff 0)
  swap
  · exact row_nonunit hp hu
  have h : NonReciprocalUnit P := ⟨hp, hu, hr⟩
  by_cases hs : P.natDegree ≤ 3 * kIn P
  · exact row_many_inside h hs
  by_cases hd : 31 * kIn P ≤ P.natDegree
  · exact row_large_degree hp hr hd
  simp only [hr, hu, hs, hd, not_true_eq_false, false_or] at range
  by_cases h3 : firstIndex P ≤ 3
  · exact Fifteen.index_le_three h h3
  have hj := (index_bound h).1
  by_cases hl : P.natDegree ≤ 31
  · exact boyd_index_four_small h (by omega) (by omega) hl
  exact Fifteen.row hp hr (by omega) (by omega)

end BoydClean

#print axioms BoydClean.boydExtended
