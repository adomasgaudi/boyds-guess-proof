import GodelMonodromy.BoydClean.Reciprocal.Row
import GodelMonodromy.BoydClean.Rows.Smyth.Row
import GodelMonodromy.BoydClean.LargeDegree.Row
import GodelMonodromy.BoydClean.KThree.Row

set_option autoImplicit false
namespace BoydClean
open Polynomial

/-- Boyd's house bound in the indicated ranges, counting interior roots with multiplicity. -/
theorem boyd {P : ℤ[X]} (hm : P.Monic) (hi : Irreducible P) (h0 : P.coeff 0 ≠ 0)
    (hnc : ∀ n : ℕ, P ≠ cyclotomic n ℤ) {θ : ℝ} (hθ : θ ^ 3 = θ + 1)
    (range : Reciprocal P ∨ ¬ IsUnit (P.coeff 0) ∨ P.natDegree ≤ 3 * kIn P ∨
      31 * kIn P ≤ P.natDegree ∨ kIn P ≤ 3) :
    θ ^ ((3 : ℝ) / 2) ≤ house P ^ P.natDegree := by
  have hp : Admissible P := ⟨hm, hi, h0, hnc⟩
  rw [eq_plastic hθ, ← boydIneq_iff_house hp]
  by_cases hr : Reciprocal P
  · exact Reciprocal.reciprocal P hp hr
  by_cases hu : IsUnit (P.coeff 0)
  swap
  · exact row_nonunit hp hu
  have h : NonReciprocalUnit P := ⟨hp, hu, hr⟩
  rcases range with r | u | s | d | k
  · contradiction
  · contradiction
  · exact row_many_inside h s
  · exact row_large_degree hp hr d
  · exact boyd_index_le_three h ((index_bound h).1.trans k)

#print axioms boyd

end BoydClean
