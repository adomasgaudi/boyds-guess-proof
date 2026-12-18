import GodelMonodromy.BoydClean.Reciprocal.ConformalKoebe
import GodelMonodromy.BoydClean.Reciprocal.HalisteSlit

namespace BoydClean.Reciprocal
open Filter Metric
open scoped Topology
noncomputable section

namespace Koebe

variable {w : ℂ}

theorem scale_ge_one (w : ℂ) : 1 ≤ singleCapacity w :=
  one_le_pow₀ (Real.one_le_cosh _)

private theorem q_factor (hw : w ≠ 0) (x : ℝ) :
    (1 + x) ^ 2 - 4 * singleCapacity w * x = (1 - ‖w‖ * x) * (1 - x / ‖w‖) := by
  rw [singleCapacity_eq hw]
  have := norm_pos_iff.mpr hw
  field_simp
  ring

private theorem q_real (D x : ℝ) :
    Q D x = (((1 + x) ^ 2 - 4 * D * x : ℝ) : ℂ) := by
  unfold Q
  push_cast
  rfl

theorem q_slit (hw : 1 < ‖w‖) {z : ℂ} (hz : z ∈ singleDomain w) :
    Q (singleCapacity w) (rot w z) ∈ Complex.slitPlane := by
  have hw0 := zero_lt_one.trans hw
  have hw' := norm_pos_iff.mp hw0
  let u := rot w z
  have hu : ‖u‖ < 1 := by
    rw [show u = rot w z from rfl, norm_rot hw']
    simpa using hz.1
  have hr := (Complex.re_le_norm u).trans_lt hu
  by_cases him : u.im = 0
  · have he : u = (u.re : ℂ) := by apply Complex.ext <;> simp [him]
    have hlt : ‖w‖ * u.re < 1 := by
      by_contra! h
      apply hz.2
      refine ⟨u.re / ‖w‖, ⟨?_, (div_le_one hw0).mpr (hr.trans hw).le⟩, ?_⟩
      · rw [← one_div, div_le_div_iff₀ (by positivity) hw0]
        nlinarith [mul_le_mul_of_nonneg_left h hw0.le]
      · change ((u.re / ‖w‖ : ℝ) : ℂ) * w = z
        rw [Complex.ofReal_div, ← he]
        unfold u rot
        have hne : (‖w‖ : ℂ) ≠ 0 := by exact_mod_cast hw0.ne'
        field_simp
    change Q _ u ∈ _
    rw [he, q_real, Complex.ofReal_mem_slitPlane, q_factor hw']
    exact mul_pos (sub_pos.mpr hlt) (sub_pos.mpr ((div_lt_one hw0).mpr (hr.trans hw)))
  · apply Or.inr
    change (Q (singleCapacity w) u).im ≠ 0
    have hc := scale_ge_one w
    have he : (Q (singleCapacity w) u).im = u.im * (2 * (1 + u.re) - 4 * singleCapacity w) := by
      simp [Q, sq]
      <;> ring
    rw [he]
    exact mul_ne_zero him (by linarith)

theorem majorant_slit (hw : 1 < ‖w‖) {z : ℂ} (hz : z ∈ radial w) (hz' : ‖z‖ < 1) :
    majorant (singleCapacity w) (rot w z) = ‖z‖ := by
  have hw0 := zero_lt_one.trans hw
  have hw' := norm_pos_iff.mp hw0
  obtain ⟨t, ⟨ht, _⟩, rfl⟩ := hz
  have ht0 : 0 ≤ t := (by positivity : 0 ≤ (‖w‖ ^ 2)⁻¹).trans ht
  have he : rot w ((t : ℂ) * w) = ((t * ‖w‖ : ℝ) : ℂ) := by
    rw [rot, mul_div_cancel_right₀ _ hw', Complex.ofReal_mul]
  have hn : ‖(t : ℂ) * w‖ = t * ‖w‖ := by simp [abs_of_nonneg ht0]
  rw [hn] at hz'
  have hmin : 1 ≤ t * ‖w‖ ^ 2 := by
    rw [← one_div, div_le_iff₀ (by positivity)] at ht
    exact ht
  have hq : (1 + t * ‖w‖) ^ 2 - 4 * singleCapacity w * (t * ‖w‖) ≤ 0 := by
    rw [q_factor hw']
    exact mul_nonpos_of_nonpos_of_nonneg (by nlinarith)
      (sub_nonneg.mpr ((div_le_one hw0).mpr (hz'.trans hw).le))
  have hm : middle (singleCapacity w) (rot w ((t : ℂ) * w)) =
      4 * singleCapacity w * (t * ‖w‖) := by
    rw [middle, he, q_real, ← Complex.ofReal_one, ← Complex.ofReal_add, Complex.norm_real,
      Complex.norm_real, Real.norm_eq_abs, Real.norm_eq_abs, sq_abs, abs_of_nonpos hq]
    ring
  have hd := zero_lt_one.trans_le (scale_ge_one w)
  rw [majorant, hm, norm_rot hw', hn, sub_self, Real.sqrt_zero, add_zero]
  field_simp

end Koebe

open Koebe

theorem singleBarrier_exists {w : ℂ} (hw : 1 < ‖w‖) : Nonempty (SingleBarrier w) := by
  have hw' := norm_pos_iff.mp (zero_lt_one.trans hw)
  have hc := scale_ge_one w
  have hd := zero_lt_one.trans_le hc
  have hb (z : ℂ) (hz : z ∈ singleDomain w) : ‖test (singleCapacity w) (rot w z)‖ ≤ 1 :=
    test_bound hc (by rw [norm_rot hw']; simpa using hz.1) (q_slit hw hz)
  refine ⟨⟨fun z => test (singleCapacity w) (rot w z), ?_, ?_, hb, ?_⟩⟩
  · intro z hz
    apply DifferentiableAt.differentiableWithinAt
    have hq := q_slit hw hz
    have hdiff : DifferentiableAt ℂ (fun y => Q (singleCapacity w) (rot w y)) z := by
      unfold Q rot
      fun_prop
    have hlog := hdiff.clog hq
    have hrot : DifferentiableAt ℂ (rot w) z := by unfold rot; fun_prop
    unfold test root
    fun_prop (disch := assumption)
  · simpa [rot] using test_zero hd
  · intro x hx b hxb
    by_cases h : ‖x‖ < 1
    · have hrad : x ∈ radial w := by
        by_contra he
        exact hx.2 (by rw [(isOpen_singleDomain w).interior_eq]; exact ⟨by simpa using h, he⟩)
      have hcont : Continuous (fun z => majorant (singleCapacity w) (rot w z)) :=
        (majorant_continuous _).comp (by unfold rot; fun_prop)
      have he := (majorant_slit hw hrad h).trans_lt hxb
      filter_upwards [self_mem_nhdsWithin,
        (hcont.continuousAt.eventually (gt_mem_nhds he)).filter_mono nhdsWithin_le_nhds] with z hz hz'
      exact (test_majorant hd (q_slit hw hz)).trans_lt hz'
    · filter_upwards [self_mem_nhdsWithin] with z hz
      exact (hb z hz).trans_lt ((le_of_not_gt h).trans_lt hxb)

end
end BoydClean.Reciprocal

#print axioms BoydClean.Reciprocal.singleBarrier_exists
