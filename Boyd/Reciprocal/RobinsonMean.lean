import Mathlib.Analysis.Complex.MeanValue
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Periodic
import Mathlib.MeasureTheory.Integral.DominatedConvergence

namespace BoydClean.Reciprocal

open Metric Set Filter MeasureTheory Real
open scoped Topology
noncomputable section

/-- Only boundary values on the open arc enter the lower bound. On the rest
of the circle use positivity before passing to the radial limit. -/
theorem disk_mean_arc_le {F : ℂ → ℂ} (hf : DifferentiableOn ℂ F (ball 0 1))
    (h : ∀ z ∈ ball (0:ℂ) 1, (F z).re ∈ Set.Icc (0:ℝ) 1)
    {a b : ℝ} (hab : a ≤ b) (hlen : b-a ≤ 2*π)
    (hl : ∀ t ∈ Set.Ioo a b, Tendsto
      (fun r : ℝ => (F ((r : ℂ) * Complex.exp (t*Complex.I))).re) (𝓝[<] 1) (𝓝 1)) :
    (b-a)/(2*π) ≤ (F 0).re := by
  let G := fun r t : ℝ => (F (circleMap 0 r t)).re
  have hr : ∀ᶠ r : ℝ in 𝓝[<] 1, r ∈ Ioo 0 1 :=
    (eventually_gt_nhds zero_lt_one |>.filter_mono nhdsWithin_le_nhds).and self_mem_nhdsWithin
  have hm {r : ℝ} (hr : r ∈ Ioo 0 1) (t : ℝ) : circleMap 0 r t ∈ ball (0 : ℂ) 1 := by
    rw [mem_ball, dist_zero_right, norm_circleMap_zero, abs_of_pos hr.1]
    exact hr.2
  have hc {r : ℝ} (hr : r ∈ Ioo 0 1) : Continuous (fun t => F (circleMap 0 r t)) := by
    apply continuous_iff_continuousAt.mpr
    intro t
    exact (hf.continuousOn.continuousAt (isOpen_ball.mem_nhds (hm hr t))).comp
      (by fun_prop : ContinuousAt (circleMap 0 r) t)
  have hg {r : ℝ} (hr : r ∈ Ioo 0 1) : Continuous (G r) :=
    Complex.continuous_re.comp (hc hr)
  have hlim : Tendsto (fun r => ∫ t in a..b, G r t) (𝓝[<] 1) (𝓝 (b-a)) := by
    have H : Tendsto (fun r => ∫ t in a..b, G r t) (𝓝[<] 1)
        (𝓝 (∫ _t in a..b, (1 : ℝ))) := by
      refine intervalIntegral.tendsto_integral_filter_of_dominated_convergence (fun _ => 1)
        (hr.mono fun r hr => (hg hr).aestronglyMeasurable) ?_ intervalIntegrable_const ?_
      · filter_upwards [hr] with r hr
        exact Eventually.of_forall fun t _ => by
          have ht := h _ (hm hr t)
          rw [Real.norm_eq_abs, abs_of_nonneg (show 0 ≤ G r t from ht.1)]
          exact ht.2
      · filter_upwards [show ∀ᵐ t : ℝ ∂volume, t ≠ b from ae_iff.mpr (by simp)] with t ht
        rw [uIoc_of_le hab]
        intro hmem
        simpa only [G, circleMap, zero_add] using hl t ⟨hmem.1, lt_of_le_of_ne hmem.2 ht⟩
    simpa using H
  rw [div_le_iff₀ (by positivity), mul_comm]
  apply le_of_tendsto hlim
  filter_upwards [hr] with r hr
  have hp : Function.Periodic (G r) (2 * π) := fun t => by
    unfold G
    rw [periodic_circleMap]
  have hu : (∫ t in a..b, G r t) ≤ ∫ t in a..a+2*π, G r t :=
    intervalIntegral.integral_mono_interval le_rfl hab (by linarith)
      (Eventually.of_forall fun t => (h _ (hm hr t)).1) ((hg hr).intervalIntegrable _ _)
  rw [hp.intervalIntegral_add_eq a 0, zero_add] at hu
  have hav : circleAverage F 0 r = F 0 :=
    (hf.diffContOnCl_ball (by rw [abs_of_pos hr.1]; exact closedBall_subset_ball hr.2)).circleAverage
  have re := congrArg Complex.re hav
  rw [circleAverage_def, Complex.real_smul, Complex.mul_re, Complex.ofReal_re,
    Complex.ofReal_im, zero_mul, sub_zero] at re
  have he : (∫ t in (0:ℝ)..2*π, G r t) = (∫ t in (0:ℝ)..2*π, F (circleMap 0 r t)).re :=
    Complex.reCLM.intervalIntegral_comp_comm ((hc hr).intervalIntegrable _ _)
  rw [← he] at re
  rw [← re, ← mul_assoc, mul_inv_cancel₀ (by positivity), one_mul]
  exact hu

#print axioms disk_mean_arc_le
end
end BoydClean.Reciprocal
