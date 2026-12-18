import GodelMonodromy.BoydClean.Reciprocal.HalisteMeasure
import GodelMonodromy.BoydClean.Reciprocal.NeedleRay

namespace BoydClean.Reciprocal
open Polynomial Filter Metric Set Real Function
open scoped Topology
noncomputable section

/-- Harmonic measure comparison in turns, so an interval of a full
revolution has length one. -/
theorem slit_turn_bound {P : ℤ[X]} {f : ℂ → ℂ} (hf : DifferentiableOn ℂ f (slitDomain P))
    (hb : BijOn f (slitDomain P) (ball 0 1)) (h0 : f 0 = 0) (hd : deriv f 0 ≠ 0)
    {w : ℂ} (hw : w ∈ needleTips P) {a b : ℝ} (hab : a ≤ b) (hlen : b-a ≤ 1)
    (h : ∀ t ∈ Set.Ioo a b, ∀ V : Set ℂ, IsOpen V → radial w ⊆ V →
      ∀ᶠ r : ℝ in 𝓝[<] 1, Function.invFunOn f (slitDomain P) ((r : ℂ) * rayPoint t) ∈ V) :
    b - a ≤ singleMeasure w := by
  have hp := Real.two_pi_pos
  have he : b - a = (2 * π * b - 2 * π * a) / (2 * π) := by
    rw [← mul_sub, mul_div_cancel_left₀ _ hp.ne']
  rw [he]
  refine slit_interval_bound hf hb h0 hd hw (mul_le_mul_of_nonneg_left hab hp.le)
    (by rw [← mul_sub]; exact mul_le_of_le_one_right hp.le hlen) ?_
  intro t ht V ho hv
  have hmem : t / (2 * π) ∈ Ioo a b := by
    exact ⟨(lt_div_iff₀ hp).mpr (by rw [mul_comm]; exact ht.1),
      (div_lt_iff₀ hp).mpr (by rw [mul_comm]; exact ht.2)⟩
  simpa only [rayPoint, mul_div_cancel₀ _ hp.ne'] using h _ hmem V ho hv

#print axioms slit_turn_bound
end
end BoydClean.Reciprocal
