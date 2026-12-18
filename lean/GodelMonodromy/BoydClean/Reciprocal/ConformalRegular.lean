import GodelMonodromy.BoydClean.Reciprocal.NeedleRay
import GodelMonodromy.BoydClean.Reciprocal.HalisteSlit

namespace BoydClean.Reciprocal
open Polynomial Set Metric
variable {P : ℤ[X]} {t : ℝ}

theorem regular_ray_not_cut (ht : ∀ w ∈ needleTips P, ¬ OnRay w t)
    {r : ℝ} (hr : 0 < r) : (r : ℂ) * rayPoint t ∉ radialCuts P := by
  intro hc
  obtain ⟨w, hw, b, ⟨hb, _⟩, he⟩ := mem_iUnion₂.mp hc
  change (b : ℂ) * w = r * rayPoint t at he
  have hw0 := zero_lt_one.trans (norm_needleTip hw)
  have hb0 : 0 < b := (by positivity : 0 < (‖w‖ ^ 2)⁻¹).trans_le hb
  have hn := congrArg norm he
  simp only [norm_mul, Complex.norm_real, Real.norm_eq_abs, abs_of_pos hb0, abs_of_pos hr,
    rayPoint_norm, mul_one] at hn
  apply ht w hw
  change w = (‖w‖ : ℂ) * rayPoint t
  apply mul_left_cancel₀ (Complex.ofReal_ne_zero.mpr hb0.ne')
  rw [← mul_assoc, ← Complex.ofReal_mul, hn, he]

theorem regular_ray_ball (ht : ∀ w ∈ needleTips P, ¬ OnRay w t) :
    ∃ r : ℝ, 0 < r ∧ ball (rayPoint t) r ∩ ball 0 1 ⊆ slitDomain P := by
  have hn : rayPoint t ∉ radialCuts P := by simpa using regular_ray_not_cut ht zero_lt_one
  obtain ⟨r, hr, h⟩ := Metric.isOpen_iff.mp (radialCuts_compact P).isClosed.isOpen_compl _ hn
  exact ⟨r, hr, fun _ hz => ⟨hz.2, h hz.1⟩⟩

theorem regular_ray_mem (ht : ∀ w ∈ needleTips P, ¬ OnRay w t)
    {r : ℝ} (hr : r ∈ Set.Ioo 0 1) : (r : ℂ) * rayPoint t ∈ slitDomain P :=
  ⟨by simpa [mem_ball, rayPoint_norm, abs_of_pos hr.1] using hr.2, regular_ray_not_cut ht hr.1⟩

end BoydClean.Reciprocal

#print axioms BoydClean.Reciprocal.regular_ray_mem
#print axioms BoydClean.Reciprocal.regular_ray_ball
