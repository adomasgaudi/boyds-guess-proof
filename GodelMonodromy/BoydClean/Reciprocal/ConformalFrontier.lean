import GodelMonodromy.BoydClean.Reciprocal.AlternativeLabels
import GodelMonodromy.BoydClean.Reciprocal.HalisteSlit
import Mathlib.Topology.Algebra.Module.Cardinality
import Mathlib.Analysis.SpecialFunctions.Complex.Log

namespace BoydClean.Reciprocal
open Polynomial Set Metric
noncomputable section

variable {P : ℤ[X]}

theorem slit_frontier {x : ℂ} (hx : x ∈ frontier (slitDomain P)) :
    ‖x‖ ≤ 1 ∧ (‖x‖ = 1 ∨ x ∈ radialCuts P) ∧ x ≠ 0 := by
  have hn : x ∉ slitDomain P := by simpa [(isOpen_slitDomain P).interior_eq] using hx.2
  have hu : x ∈ closedBall (0 : ℂ) 1 :=
    closure_minimal (s := slitDomain P) (fun _ hz => ball_subset_closedBall hz.1) isClosed_closedBall hx.1
  have hh : ‖x‖ ≤ 1 := by simpa using hu
  refine ⟨hh, ?_, fun h => hn (h.symm ▸ zero_mem_slitDomain P)⟩
  rcases hh.eq_or_lt with he | h
  · exact Or.inl he
  · exact Or.inr (by by_contra ht; exact hn ⟨by simpa using h, ht⟩)

theorem maximal_ray {t : ℝ} (ht : ∃ w ∈ needleTips P, OnRay w t) :
    ∃ w ∈ needleTips P, OnRay w t ∧ ∀ x ∈ frontier (slitDomain P), OnRay x t → x ∈ radial w := by
  classical
  let s := (needleTips P).toFinset.filter (fun w => OnRay w t)
  obtain ⟨a, ha, hat⟩ := ht
  have hs : s.Nonempty := ⟨a, Finset.mem_filter.mpr ⟨Multiset.mem_toFinset.mpr ha, hat⟩⟩
  obtain ⟨w, hw, hmax⟩ := s.exists_max_image (fun w => ‖w‖) hs
  obtain ⟨hw', hwt⟩ := Finset.mem_filter.mp hw
  have hwP := Multiset.mem_toFinset.mp hw'
  have hw1 := norm_needleTip hwP
  have hw0 := zero_lt_one.trans hw1
  refine ⟨w, hwP, hwt, ?_⟩
  intro x hx hxt
  obtain ⟨hxu, hxr, hx0⟩ := slit_frontier hx
  have hlo : 1 ≤ ‖x‖ * ‖w‖ := by
    rcases hxr with he | hr
    · simpa [he] using hw1.le
    obtain ⟨y, hy, b, ⟨hb, _⟩, hby⟩ := mem_iUnion₂.mp hr
    change (b : ℂ) * y = x at hby
    have hy0 := zero_lt_one.trans (norm_needleTip hy)
    have hb0 : 0 < b := (by positivity : 0 < (‖y‖ ^ 2)⁻¹).trans_le hb
    have hxnorm : ‖x‖ = b * ‖y‖ := by
      rw [← hby, norm_mul, Complex.norm_real, Real.norm_eq_abs, abs_of_pos hb0]
    have hyt : OnRay y t := by
      apply mul_left_cancel₀ (Complex.ofReal_ne_zero.mpr hb0.ne')
      unfold OnRay at hxt
      rw [hby, hxt, hxnorm, Complex.ofReal_mul, mul_assoc]
    have hle : ‖y‖ ≤ ‖w‖ := hmax y (Finset.mem_filter.mpr ⟨Multiset.mem_toFinset.mpr hy, hyt⟩)
    rw [← one_div, div_le_iff₀ (by positivity)] at hb
    exact le_trans (by rw [hxnorm]; nlinarith : 1 ≤ ‖x‖ * ‖y‖)
      (mul_le_mul_of_nonneg_left hle (norm_nonneg _))
  refine ⟨‖x‖ / ‖w‖, ⟨?_, (div_le_one hw0).mpr (hxu.trans hw1.le)⟩, ?_⟩
  · rw [← one_div, div_le_div_iff₀ (by positivity) hw0]
    nlinarith [mul_le_mul_of_nonneg_right hlo hw0.le]
  · change ((‖x‖ / ‖w‖ : ℝ) : ℂ) * w = x
    unfold OnRay at hwt hxt
    calc
      _ = ((‖x‖ / ‖w‖ : ℝ) : ℂ) * (‖w‖ * Complex.exp (((2 * Real.pi * t : ℝ) : ℂ) * Complex.I)) :=
        congrArg _ hwt
      _ = x := by rw [← mul_assoc, ← Complex.ofReal_mul, div_mul_cancel₀ _ hw0.ne']; exact hxt.symm

theorem regular_dense (P : ℤ[X]) : Dense {t : ℝ | ∀ w ∈ needleTips P, ¬ OnRay w t} := by
  let v := fun t : ℝ => ((2 * Real.pi * t : ℝ) : ℂ) * Complex.I
  have hi : Function.Injective v := by
    intro x y he
    exact mul_left_cancel₀ (by positivity : 2 * Real.pi ≠ 0)
      (Complex.ofReal_injective (mul_right_cancel₀ Complex.I_ne_zero he))
  let s := (fun w : ℂ => w / ‖w‖) '' {w | w ∈ needleTips P}
  have hs : s.Countable := (Multiset.finite_toSet _).countable.image _
  apply ((hs.preimage_cexp.preimage hi).dense_compl ℝ).mono
  intro t ht w hw hr
  have hw0 := zero_lt_one.trans (norm_needleTip hw)
  apply ht
  refine ⟨w, hw, ?_⟩
  change w / (‖w‖ : ℂ) = Complex.exp (v t)
  rw [div_eq_iff (Complex.ofReal_ne_zero.mpr hw0.ne'), mul_comm]
  exact hr

end
end BoydClean.Reciprocal

#print axioms BoydClean.Reciprocal.maximal_ray
#print axioms BoydClean.Reciprocal.regular_dense
