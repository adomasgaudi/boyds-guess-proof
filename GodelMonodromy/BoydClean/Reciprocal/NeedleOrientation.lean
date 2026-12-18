import GodelMonodromy.BoydClean.Reciprocal.NeedleRadialOrder

namespace BoydClean.Reciprocal.PolarMap
open Set Metric Filter
open scoped ComplexConjugate Topology
noncomputable section

variable {U : Set ℂ} {f : ℂ → ℂ} (m : PolarMap U f) {z : ℂ}
include m

theorem dslope_ne (hz : z ∈ U) : dslope f 0 z ≠ 0 := by
  by_cases h : z = 0
  · simpa [h] using m.ne
  rw [dslope_of_ne _ h, slope_def_field, m.fixed, sub_zero, sub_zero]
  exact div_ne_zero (m.nonzero hz h) h

theorem dslope_conj (hz : z ∈ U) : dslope f 0 (conj z) = conj (dslope f 0 z) := by
  by_cases h : z = 0
  · rw [h, map_zero, dslope_same, m.positive, Complex.conj_ofReal]
  simp [dslope_of_ne, h, slope_def_field, m.fixed, m.reflection z hz]

theorem dslope_cont : ContinuousOn (dslope f 0) U :=
  ((Complex.differentiableOn_dslope (m.isOpen.mem_nhds m.zero)).mpr m.diff).continuousOn

theorem ray_cont (hz : z ∈ U) :
    ContinuousOn (fun t : ℝ => dslope f 0 (t * z)) (Icc 0 1) :=
  m.dslope_cont.comp (by fun_prop) (fun _ ht => m.scale_mem hz ht)

theorem real_positive (hz : z ∈ U) (hi : z.im = 0) : 0 < (dslope f 0 z).re := by
  have hc := Complex.continuous_re.comp_continuousOn (m.ray_cont hz)
  have he : 0 < (dslope f 0 0).re := by
    rw [dslope_same, m.positive, Complex.ofReal_re]
    exact norm_pos_iff.mpr m.ne
  by_contra! h
  obtain ⟨t, ht, hzero⟩ := intermediate_value_Icc' zero_le_one hc
    (show (0 : ℝ) ∈ _ from ⟨by simpa using h, by simpa using he.le⟩)
  have hm := m.scale_mem hz ht
  apply m.dslope_ne hm
  have hh := m.dslope_conj hm
  rw [map_mul, Complex.conj_ofReal, Complex.conj_eq_iff_im.mpr hi] at hh
  exact Complex.ext hzero (Complex.conj_eq_iff_im.mp hh.symm)

theorem im_preserved (hz : z ∈ U) (hi : z.im ≠ 0) :
    0 < (f z).im * z.im := by
  let g (t : ℝ) := (z * dslope f 0 (t * z)).im * z.im
  have hc : ContinuousOn g (Icc 0 1) :=
    (Complex.continuous_im.comp_continuousOn (continuousOn_const.mul (m.ray_cont hz))).mul
      continuousOn_const
  have h0 : 0 < g 0 := by
    unfold g
    rw [Complex.ofReal_zero, zero_mul, dslope_same, m.positive, Complex.mul_im,
      Complex.ofReal_re, Complex.ofReal_im, mul_zero, zero_add]
    rw [mul_right_comm]
    exact mul_pos (mul_self_pos.mpr hi) (norm_pos_iff.mpr m.ne)
  have h1 : g 1 = (f z).im * z.im := by
    have hu : z * dslope f 0 z = f z := by simpa [m.fixed] using sub_smul_dslope f 0 z
    simp only [g, Complex.ofReal_one, one_mul, hu]
  rw [← h1]
  by_contra! hh
  obtain ⟨t, ht, he⟩ := intermediate_value_Icc' zero_le_one hc ⟨hh, h0.le⟩
  have ht0 : t ≠ 0 := fun h => h0.ne' (h ▸ he)
  have hm := m.scale_mem hz ht
  have hmul : f (t * z) = (t : ℂ) * (z * dslope f 0 (t * z)) := by
    rw [← mul_assoc]
    simpa [m.fixed] using (sub_smul_dslope f 0 ((t : ℂ) * z)).symm
  have hreal : (f (t * z)).im = 0 := by
    rw [hmul, Complex.mul_im, Complex.ofReal_re, Complex.ofReal_im, zero_mul, add_zero, (mul_eq_zero.mp he).resolve_right hi, mul_zero]
  have hc' := m.bij.injOn (m.symmetric _ hm) hm
    ((m.reflection _ hm).trans (Complex.conj_eq_iff_im.mpr hreal))
  have hz' := Complex.conj_eq_iff_im.mp hc'
  rw [Complex.mul_im, Complex.ofReal_re, Complex.ofReal_im, zero_mul, add_zero] at hz'
  exact mul_ne_zero ht0 hi hz'

theorem dslope_slitPlane (hz : z ∈ U) : dslope f 0 z ∈ Complex.slitPlane := by
  rw [Complex.mem_slitPlane_iff]
  by_cases hi : z.im = 0
  · exact .inl (m.real_positive hz hi)
  by_cases h : (dslope f 0 z).im = 0
  · left
    have hu : z * dslope f 0 z = f z := by simpa [m.fixed] using sub_smul_dslope f 0 z
    have hp := m.im_preserved hz hi
    rw [← hu, Complex.mul_im, h, mul_zero, zero_add, mul_right_comm] at hp
    exact pos_of_mul_pos_right hp (mul_self_nonneg _)
  · exact .inr h

end
end BoydClean.Reciprocal.PolarMap
#print axioms BoydClean.Reciprocal.PolarMap.dslope_slitPlane