import Boyd.Reciprocal.Row
import Boyd.LargeDegree.Row
import Boyd.Rows.Smyth.Row

set_option autoImplicit false

namespace BoydClean
open Polynomial

theorem boydAngles {P : ℤ[X]} (hm : P.Monic) (hi : Irreducible P) (h0 : P.coeff 0 ≠ 0)
    (hnc : ∀ n : ℕ, P ≠ cyclotomic n ℤ) {θ : ℝ} (hθ : θ ^ 3 = θ + 1)
    (range : P.natDegree < 3 * kIn P ∨ 31 * kIn P < P.natDegree) :
    θ ^ ((3 : ℝ) / 2) ≤ house P ^ P.natDegree := by
  have hp : Admissible P := ⟨hm, hi, h0, hnc⟩
  rw [eq_plastic hθ, ← boydIneq_iff_house hp]
  by_cases hr : Reciprocal P
  · exact Reciprocal.reciprocal P hp hr
  rcases range with hsmall | hlarge
  · by_cases hu : IsUnit (P.coeff 0)
    · exact row_many_inside ⟨hp, hu, hr⟩ hsmall.le
    · exact row_nonunit hp hu
  · exact row_large_degree hp hr hlarge.le

end BoydClean

#print axioms BoydClean.boydAngles
