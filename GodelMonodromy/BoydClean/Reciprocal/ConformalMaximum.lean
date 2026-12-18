import GodelMonodromy.BoydClean.Reciprocal.ConformalFekete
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

/-- U is a bounded neighborhood of zero in the inverse coordinate z = 1/(x-c).
The normalized analytic test f has a boundary estimate of order m. -/
theorem capacityLE_of_exterior_test {K U : Set ℂ} {c : ℂ} {δ s : ℝ} {m : ℕ}
    (hc : IsCompact K) (hU : Bornology.IsBounded U) (ho : IsOpen U) (h0 : 0 ∈ U)
    (hδ : 0 < δ)
    (hsep : ∀ z ∈ closure U, z ≠ 0 → ∀ y ∈ K, δ ≤ ‖c + z⁻¹ - y‖)
    (hm : 0 < m) (hs : 0 ≤ s) {f : ℂ → ℂ}
    (hf : DifferentiableOn ℂ f (closure U)) (hf0 : f 0 = 1)
    (hbound : ∀ z ∈ frontier U, ‖f z‖ ≤ (s * ‖z‖) ^ m) : CapacityLE K s := by
  by_cases hi : K.Finite
  · exact capacityLE_finite hi hs
  intro t ht
  by_contra hbad
  push Not at hbad
  have ht0 := hs.trans_lt ht
  obtain ⟨k, hn, hk⟩ := select_power hm hδ hs ht
  let n := m * k
  obtain ⟨v, hv, hdist⟩ := fekete_bound hc hi ht0 hbad hn
  let q (z : ℂ) := ∏ i, (1 + z * (c - v i))
  have hq : Differentiable ℂ q := by unfold q; fun_prop
  have hfactor (z : ℂ) (hz : z ≠ 0) (i : Fin n) :
      1 + z * (c - v i) = z * (c + z⁻¹ - v i) := by field_simp; ring
  have hne (z : ℂ) (hz : z ∈ closure U) : q z ≠ 0 := by
    by_cases hz0 : z = 0
    · simp [q, hz0]
    apply prod_ne_zero_iff.mpr
    intro i _
    rw [hfactor z hz0 i]
    exact mul_ne_zero hz0 (norm_pos_iff.mp (hδ.trans_le (hsep z hz hz0 _ (hv i))))
  let F (z : ℂ) := f z ^ k / q z
  have hF : DifferentiableOn ℂ F (closure U) :=
    (hf.pow k).div hq.differentiableOn hne
  let B := n * s ^ n / (δ * t ^ (n - 1))
  have hB : B < 1 := (div_lt_one (by positivity)).mpr hk
  suffices hh : ‖F 0‖ ≤ B by
    have hu : F 0 = 1 := by simp [F, hf0, q]
    rw [hu, norm_one] at hh
    exact hB.not_ge hh
  refine Complex.norm_le_of_forall_mem_frontier_norm_le hU hF.diffContOnCl ?_ (subset_closure h0)
  intro z hz
  have hz0 : z ≠ 0 := by
    intro he
    exact hz.2 (he.symm ▸ (show (0 : ℂ) ∈ interior U by rw [ho.interior_eq]; exact h0))
  have hh := hdist (c + z⁻¹) δ hδ (hsep z hz.1 hz0)
  have he : ‖q z‖ = ‖z‖ ^ n * ∏ i, ‖c + z⁻¹ - v i‖ := by
    simp only [n, q, norm_prod, norm_pow, hfactor z hz0, norm_mul, prod_mul_distrib, prod_const,
      card_univ, Fintype.card_fin]
  unfold F B
  rw [norm_div, norm_pow, div_le_div_iff₀ (norm_pos_iff.mpr (hne z hz.1)) (by positivity), he]
  calc
    _ ≤ ((s * ‖z‖) ^ m) ^ k * ((n : ℝ) * ∏ i, ‖c + z⁻¹ - v i‖) :=
      mul_le_mul (pow_le_pow_left₀ (norm_nonneg _) (hbound z hz) k) hh
        (by positivity) (by positivity)
    _ = _ := by rw [← pow_mul, mul_pow]; unfold n; ring

end
end BoydClean.Reciprocal

#print axioms BoydClean.Reciprocal.capacityLE_of_exterior_test
