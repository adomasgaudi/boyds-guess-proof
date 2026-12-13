import GodelMonodromy.BoydClean.Certificate.CertSums

namespace BoydClean

open Polynomial Complex

noncomputable section

theorem logMahler_lt_of_log_house {P : ℤ[X]} (hP : Admissible P) {L0 : ℝ}
    (hL : (P.natDegree : ℝ) * Real.log (house P) < L0) : logMahler P < L0 := by
  have h1 := one_le_house hP
  have hx := logMahler_le_mul_log_house hP
  have hk0 : (0 : ℝ) ≤ kIn P := Nat.cast_nonneg _
  nlinarith [mul_nonneg hk0 (Real.log_nonneg h1)]

theorem log_house_lt_div {P : ℤ[X]} (hP : Admissible P) {L0 : ℝ}
    (hL : (P.natDegree : ℝ) * Real.log (house P) < L0) :
    Real.log (house P) < L0 / P.natDegree := by
  have hd : (0 : ℝ) < P.natDegree := by exact_mod_cast hP.natDegree_pos
  rw [lt_div_iff₀ hd, mul_comm]
  exact hL

theorem neg_log_norm_le_logMahler {P : ℤ[X]} (hm : P.Monic) (hu : IsUnit (P.coeff 0))
    (hc : NoCircleRoot P) {β : ℂ} (hβ : β ∈ insideRoots P) : -Real.log ‖β‖ ≤ logMahler P := by
  have h0 : P.coeff 0 ≠ 0 := fun h => not_isUnit_zero (h ▸ hu)
  rw [← sum_neg_log_norm_insideRoots hm hu hc]
  apply Multiset.single_le_sum
  · intro y hy
    obtain ⟨β', hβ', rfl⟩ := Multiset.mem_map.mp hy
    have hb' := Multiset.mem_filter.mp hβ'
    have := Real.log_neg (norm_pos_iff.mpr (root_ne_zero h0 hb'.1)) hb'.2
    linarith
  · exact Multiset.mem_map_of_mem _ hβ

theorem InnerRadii.innerRadius_le_norm {P : ℤ[X]} (hm : P.Monic) (hu : IsUnit (P.coeff 0))
    (hc : NoCircleRoot P) {L0 : ℝ} {C : CertData} (hr : InnerRadii L0 C) (hx : logMahler P < L0)
    {β : ℂ} (hβ : β ∈ insideRoots P) : C.innerRadius ≤ ‖β‖ := by
  have h0 : P.coeff 0 ≠ 0 := fun h => not_isUnit_zero (h ▸ hu)
  have hbpos : 0 < ‖β‖ := norm_pos_iff.mpr (root_ne_zero h0 (Multiset.mem_of_mem_filter hβ))
  have hle := neg_log_norm_le_logMahler hm hu hc hβ
  calc C.innerRadius ≤ Real.exp (-L0) := hr.innerRadius_le
    _ ≤ Real.exp (Real.log ‖β‖) := Real.exp_le_exp.mpr (by linarith)
    _ = ‖β‖ := Real.exp_log hbpos

end

end BoydClean
