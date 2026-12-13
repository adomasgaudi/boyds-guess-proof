import Mathlib.Algebra.Order.BigOperators.Group.Multiset
import Mathlib.Algebra.BigOperators.Ring.Multiset
import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith

namespace BoydClean

theorem weak_duality {α : Type*} (R : Multiset α) (potential bound statistic : α → ℝ) {w : ℝ}
    (hw : 0 < w) (hroot : ∀ β ∈ R, potential β ≤ bound β - w * statistic β)
    (henergy : 0 ≤ (R.map potential).sum) :
    w * (R.map statistic).sum ≤ (R.map bound).sum := by
  have h := Multiset.sum_map_le_sum_map _ _ hroot
  rw [Multiset.sum_map_sub, Multiset.sum_map_mul_left] at h
  linarith

end BoydClean
