import GodelMonodromy.BoydClean.Reciprocal.ConformalSingle

namespace BoydClean.Reciprocal.SlitAngle
open Koebe Real Filter Metric
open scoped Topology
noncomputable section

/-- Koebe coordinate sending the slit into the negative real ray and
the disk center to 1. -/
def square (w z : ℂ) : ℂ :=
  1 - (4 * (singleCapacity w : ℂ)) * (rot w z / (1 + rot w z)^2)

theorem square_zero (w : ℂ) : square w 0 = 1 := by simp [square, rot]

theorem interior_ne {w z : ℂ} (hw : 1 < ‖w‖) (hz : z ∈ singleDomain w) :
    1 + rot w z ≠ 0 := by
  have hn : ‖rot w z‖ < 1 := by
    rw [norm_rot (norm_pos_iff.mp (zero_lt_one.trans hw))]
    simpa using hz.1
  intro he
  rw [eq_neg_of_add_eq_zero_right he, norm_neg, norm_one] at hn
  exact lt_irrefl _ hn

theorem square_diff {w z : ℂ} (hw : 1 < ‖w‖) (hz : z ∈ singleDomain w) :
    DifferentiableAt ℂ (square w) z := by
  have h := pow_ne_zero 2 (interior_ne hw hz)
  have he := norm_pos_iff.mp (zero_lt_one.trans hw)
  unfold square
  unfold rot at *
  fun_prop

theorem square_slitPlane {w z : ℂ} (hw : 1 < ‖w‖) (hz : z ∈ singleDomain w) :
    square w z ∈ Complex.slitPlane := by
  let u := rot w z
  have hu : ‖u‖ < 1 := by
    rw [show u = rot w z from rfl, norm_rot (norm_pos_iff.mp (zero_lt_one.trans hw))]
    simpa using hz.1
  have hn : 1 + u ≠ 0 := interior_ne hw hz
  have hd := zero_lt_one.trans_le (scale_ge_one w)
  change 1 - (4 * (singleCapacity w : ℂ)) * (u / (1 + u)^2) ∈ _
  by_cases hi : u.im = 0
  · have hq : Q (singleCapacity w) u ∈ Complex.slitPlane := q_slit hw hz
    have hu' : u = (u.re : ℂ) := by apply Complex.ext <;> simp [hi]
    have he : 1 - (4 * (singleCapacity w : ℂ)) * (u / (1 + u)^2) =
        Q (singleCapacity w) u / (1 + u)^2 := by unfold Q; field_simp
    rw [he]
    have hreal : (Q (singleCapacity w) u).im = 0 := by simp [Q, sq, hi]
    have hpos := hq.resolve_right (not_not.mpr hreal)
    have hr0 := (abs_lt.mp ((Complex.abs_re_le_norm u).trans_lt hu)).1
    have hr : 0 < (1 + u.re)^2 := pow_pos (by linarith : 0 < 1 + u.re) 2
    left
    rw [show (1 + u)^2 = (((1 + u.re)^2 : ℝ) : ℂ) by push_cast; rw [← hu'],
      Complex.div_ofReal_re]
    exact div_pos hpos hr
  · right
    have hh : (u / (1 + u)^2).im =
        u.im * (1 - ‖u‖^2) / Complex.normSq ((1 + u)^2) := by
      rw [Complex.div_im, ← sub_div, ← Complex.normSq_eq_norm_sq]
      congr 1
      simp only [sq, Complex.normSq_apply, Complex.add_im, Complex.add_re, Complex.one_im,
        Complex.one_re, Complex.mul_re, Complex.mul_im]
      ring
    have hne := div_ne_zero (mul_ne_zero hi (sub_ne_zero.mpr
      (pow_lt_one₀ (norm_nonneg _) hu (by decide : (2 : ℕ) ≠ 0)).ne'))
      (Complex.normSq_pos.mpr (pow_ne_zero 2 hn)).ne'
    rw [Complex.sub_im, Complex.one_im, zero_sub, Complex.mul_im, hh]
    simp only [Complex.mul_im, Complex.mul_re, Complex.ofReal_re, Complex.ofReal_im, Complex.re_ofNat,
      Complex.im_ofNat, zero_mul, mul_zero, sub_zero, add_zero, zero_add, neg_ne_zero]
    exact mul_ne_zero (mul_ne_zero (by norm_num : (4 : ℝ) ≠ 0) hd.ne') hne

theorem square_on_radial {w z : ℂ} (hw : 1 < ‖w‖) (hz : z ∈ radial w) :
    ContinuousAt (square w) z ∧ ∃ x : ℝ, square w z = x ∧
      1 - singleCapacity w ≤ x ∧ x ≤ 0 := by
  obtain ⟨t, ⟨ht, ht'⟩, rfl⟩ := hz
  have hw0 := zero_lt_one.trans hw
  have hw' := norm_pos_iff.mp hw0
  let u := t * ‖w‖
  have hu : 0 < u := mul_pos ((by positivity : 0 < (‖w‖ ^ 2)⁻¹).trans_le ht) hw0
  have he : rot w ((t : ℂ) * w) = (u : ℂ) := by
    rw [rot, mul_div_cancel_right₀ _ hw', Complex.ofReal_mul]
  have hp : 0 < (1 + u)^2 := by positivity
  have hd := zero_lt_one.trans_le (scale_ge_one w)
  have hne : (1 + rot w ((t : ℂ) * w)) ^ 2 ≠ 0 := by
    rw [he, ← Complex.ofReal_one, ← Complex.ofReal_add, ← Complex.ofReal_pow]
    exact Complex.ofReal_ne_zero.mpr hp.ne'
  refine ⟨?_, 1 - 4 * singleCapacity w * (u / (1 + u)^2), ?_, ?_, ?_⟩
  · unfold square rot at *
    fun_prop
  · unfold square
    rw [he]
    push_cast
    rfl
  · rw [← mul_div_assoc, sub_le_sub_iff_left, div_le_iff₀ hp]
    nlinarith [mul_nonneg hd.le (sq_nonneg (1-u))]
  · rw [← mul_div_assoc, sub_nonpos, le_div_iff₀ hp, singleCapacity_eq hw']
    have ht0 : 1 ≤ t * ‖w‖ ^ 2 := by
      rw [← one_div, div_le_iff₀ (by positivity)] at ht
      exact ht
    have hh := mul_nonneg (sub_nonneg.mpr ht0) (sub_nonneg.mpr ht')
    unfold u
    field_simp
    nlinarith

#print axioms square_slitPlane
#print axioms square_on_radial
end
end BoydClean.Reciprocal.SlitAngle
