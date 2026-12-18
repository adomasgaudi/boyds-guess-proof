import GodelMonodromy.BoydClean.Reciprocal.Row
import GodelMonodromy.BoydClean.LargeDegree.Row
import GodelMonodromy.BoydClean.KFour.RowSmall
import GodelMonodromy.BoydClean.KFour.Tail

set_option autoImplicit false
namespace BoydClean
open Polynomial

/-- The original ranges together with the four- and five-root bounds. -/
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
  rcases range with k | ⟨k, d | d⟩ | ⟨k, d⟩
  · exact boyd_index_le_three h ((index_bound h).1.trans k)
  · exact boyd_k_four_small hp hr k (by omega) d
  · exact boyd_k_four_tail hp hr k d (by omega)
  · exact boyd_k_five_large hp hr k d

/-- Compatibility with the original statement. -/
theorem boyd {P : ℤ[X]} (hm : P.Monic) (hi : Irreducible P) (h0 : P.coeff 0 ≠ 0)
    (hnc : ∀ n : ℕ, P ≠ cyclotomic n ℤ) {θ : ℝ} (hθ : θ ^ 3 = θ + 1)
    (range : Reciprocal P ∨ ¬ IsUnit (P.coeff 0) ∨ P.natDegree ≤ 3 * kIn P ∨
      31 * kIn P ≤ P.natDegree ∨ kIn P ≤ 3) :
    θ ^ ((3 : ℝ) / 2) ≤ house P ^ P.natDegree :=
  boydExtended hm hi h0 hnc hθ (.inl range)

#print axioms boydExtended
#print axioms boyd

end BoydClean
