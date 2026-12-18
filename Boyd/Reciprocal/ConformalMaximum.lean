import Boyd.Reciprocal.ConformalFekete
import Mathlib.Analysis.SpecificLimits.Normed

/-! Exterior maximum principle for Chebyshev capacity. No assumption on
simple connectivity: poles of the test quotient lie only over K. -/
namespace BoydClean.Reciprocal
open Polynomial Filter Finset
noncomputable section

theorem capacityLE_finite {K : Set ℂ} (h : K.Finite) {s : ℝ} (hs : 0 ≤ s) :
    CapacityLE K s := by
  intro t ht
  classical
  let q := ∏ z ∈ h.toFinset, (X - C z)
  have hq : q.Monic := monic_prod_X_sub_C _ _
  refine ⟨X * q, monic_X.mul hq, by rw [natDegree_X_mul hq.ne_zero]; omega, ?_⟩
  intro z hz
  have he : q.eval z = 0 := by
    unfold q
    rw [eval_prod]
    exact prod_eq_zero (h.mem_toFinset.mpr hz) (by simp)
  rw [eval_mul, he, mul_zero, norm_zero]
  exact pow_pos (hs.trans_lt ht) _

theorem select_power {m : ℕ} (hm : 0 < m) {δ s t : ℝ}
    (hδ : 0 < δ) (hs : 0 ≤ s) (ht : s < t) :
    ∃ k : ℕ, 2 ≤ m * k ∧ ((m * k : ℕ) : ℝ) * s ^ (m * k) < δ * t ^ (m * k - 1) := by
  have ht0 := hs.trans_lt ht
  have hm0 : 0 < (m : ℝ) := by exact_mod_cast hm
  have hρ := pow_lt_one₀ (div_nonneg hs ht0.le) ((div_lt_one ht0).mpr ht) hm.ne'
  have hlim := tendsto_self_mul_const_pow_of_lt_one (by positivity) hρ
  obtain ⟨k, hk, h⟩ := ((eventually_ge_atTop (2 : ℕ)).and
    (hlim.eventually (gt_mem_nhds (show (0 : ℝ) < δ / (m * t) by positivity)))).exists
  change (k : ℝ) * ((s / t) ^ m) ^ k < δ / (m * t) at h
  have hn : 2 ≤ m * k := hk.trans (Nat.le_mul_of_pos_left _ hm)
  refine ⟨k, hn, ?_⟩
  rw [← pow_mul, div_pow, ← mul_div_assoc, div_lt_div_iff₀ (by positivity) (by positivity)] at h
  apply lt_of_mul_lt_mul_right _ ht0.le
  rw [mul_assoc δ, ← pow_succ, Nat.sub_add_cancel (by omega), Nat.cast_mul]
  linarith

end
end BoydClean.Reciprocal
