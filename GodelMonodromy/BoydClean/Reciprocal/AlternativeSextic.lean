import GodelMonodromy.BoydClean.Reciprocal.AlternativeReal

namespace BoydClean.Reciprocal
open Polynomial
open scoped ComplexConjugate
noncomputable section

private theorem adjacent_obstruction {x y t : ℝ} (hx : |x| < 2.01)
    (hy : |y| < 0.15) (ht : |t| < 2)
    (h : ∀ k : ℤ, 1 ≤ |((k : ℝ) - t) * (((k : ℝ) - x)^2 + y^2)|) : False := by
  obtain ⟨k, hk, hk', hδ⟩ : ∃ k : ℤ, -2 ≤ (k : ℝ) ∧ (k : ℝ) ≤ 1 ∧
      |x - (k : ℝ) - 1/2| ≤ 0.51 := by
    rcases le_total x (-1) with h1 | h1
    · refine ⟨-2, by norm_num, by norm_num, ?_⟩
      rw [abs_le]
      push_cast
      constructor <;> linarith [abs_lt.mp hx]
    rcases le_total x 0 with h2 | h2
    · refine ⟨-1, by norm_num, by norm_num, ?_⟩
      rw [abs_le]
      push_cast
      constructor <;> linarith
    rcases le_total x 1 with h3 | h3
    · refine ⟨0, by norm_num, by norm_num, ?_⟩
      rw [abs_le]
      push_cast
      constructor <;> linarith
    · refine ⟨1, by norm_num, by norm_num, ?_⟩
      rw [abs_le]
      push_cast
      constructor <;> linarith [abs_lt.mp hx]
  have hu : |((k : ℝ)-t)*((k : ℝ)+1-t)| ≤ 12 := by
    have hu1 : -4 ≤ (k : ℝ)-t := by linarith [abs_lt.mp ht]
    have hu2 : (k : ℝ)-t ≤ 3 := by linarith [abs_lt.mp ht]
    rw [abs_le]
    constructor <;> nlinarith [sq_nonneg ((k : ℝ)-t+1/2)]
  have hv : (((k : ℝ)-x)^2+y^2)*(((k : ℝ)+1-x)^2+y^2) ≤ 0.075 := by
    have hy' : y^2 ≤ 0.15^2 := by nlinarith [abs_lt.mp hy]
    let δ := x - (k : ℝ) - 1/2
    have hd : δ^2 ≤ 0.51^2 := by unfold δ; nlinarith [abs_le.mp hδ]
    have he : (((k : ℝ)-x)^2+y^2)*(((k : ℝ)+1-x)^2+y^2) =
        (1/4+y^2)^2 + δ^2 * (δ^2+2*y^2-1/2) := by unfold δ; ring
    rw [he]
    have hs := mul_nonpos_of_nonneg_of_nonpos (sq_nonneg δ)
      (show δ^2 + 2*y^2 - 1/2 ≤ 0 by linarith)
    linarith [pow_le_pow_left₀ (by positivity) (show 1/4+y^2 ≤ 1/4+0.15^2 by linarith) 2]
  have hlo := one_le_mul_of_one_le_of_one_le (h k) (h (k+1))
  push_cast at hlo
  rw [← abs_mul, mul_mul_mul_comm, abs_mul, abs_of_nonneg
    (show 0 ≤ (((k : ℝ)-x)^2+y^2)*(((k : ℝ)+1-x)^2+y^2) by positivity)] at hlo
  linarith [mul_le_mul hu hv (by positivity) (by norm_num)]

private theorem cubic_factor {w : ℂ} {a b c : ℤ}
    (hw : w^3 + a*w^2 + b*w + c = 0) (hy : w.im ≠ 0) (u : ℝ) :
    u^3 + a*u^2 + b*u + c = (u + 2*w.re + a)*((u-w.re)^2 + w.im^2) := by
  have hre := congrArg Complex.re hw
  have him := congrArg Complex.im hw
  simp only [pow_succ, pow_zero, one_mul, Complex.add_re, Complex.add_im,
    Complex.mul_re, Complex.mul_im, Complex.intCast_re, Complex.intCast_im,
    Complex.zero_re, Complex.zero_im] at hre him
  have he : 3*w.re^2 - w.im^2 + 2*a*w.re + b = 0 := by
    apply mul_right_cancel₀ hy
    linarith
  linear_combination hre + (u - w.re)*he

private theorem small_cubic_trace {z : ℂ} (ht : 1 < ‖z‖) (hu : ‖z‖ < 1.074)
    (hz : z.im ≠ 0) :
    |(z + z⁻¹).re| < 2.01 ∧ |(z + z⁻¹).im| < 0.15 ∧ (z + z⁻¹).im ≠ 0 := by
  have hp := zero_lt_one.trans ht
  have hn := norm_pos_iff.mp hp
  have hi : z⁻¹ = (((‖z‖ ^ 2)⁻¹ : ℝ) : ℂ) * conj z := by
    apply mul_left_cancel₀ hn
    rw [mul_inv_cancel₀ hn, mul_left_comm, Complex.mul_conj', Complex.ofReal_inv]
    push_cast
    exact (inv_mul_cancel₀ (by exact_mod_cast (pow_ne_zero 2 hp.ne') : (‖z‖ : ℂ) ^ 2 ≠ 0)).symm
  have hup : (‖z‖ ^ 2)⁻¹ < 1 := inv_lt_one_of_one_lt₀ (by nlinarith)
  have he : (z + z⁻¹).im = z.im * (1 - (‖z‖ ^ 2)⁻¹) := by
    rw [hi, Complex.add_im, Complex.mul_im, Complex.ofReal_re, Complex.ofReal_im, Complex.conj_im]
    ring
  refine ⟨(Complex.abs_re_le_norm _).trans_lt ((norm_add_le _ _).trans_lt ?_), ?_, ?_⟩
  · rw [norm_inv]
    field_simp
    nlinarith
  · rw [he, abs_mul, abs_of_pos (sub_pos.mpr hup)]
    refine (mul_le_mul_of_nonneg_right (Complex.abs_im_le_norm z)
      (sub_nonneg.mpr hup.le)).trans_lt ?_
    field_simp
    nlinarith
  · rw [he]
    exact mul_ne_zero hz (sub_pos.mpr hup).ne'

private theorem trace_eval {P : ℤ[X]} (hP : Admissible P) (hr : Reciprocal P)
    (hd : P.natDegree = 6) :
    ∃ a b c : ℤ, ∀ z : ℂ, z ≠ 0 →
      aeval z P = z^3 * ((z+z⁻¹)^3 + a*(z+z⁻¹)^2 + b*(z+z⁻¹) + c) := by
  have hp := (palindromic_even hP hr).1
  have h0 := coeff_zero_reverse P
  rw [hp, hP.monic.leadingCoeff] at h0
  have h1 := coeff_reverse P 1
  have h2 := coeff_reverse P 2
  rw [hp, hd, revAt_le (by decide : 1 ≤ 6)] at h1
  rw [hp, hd, revAt_le (by decide : 2 ≤ 6)] at h2
  change P.coeff 1 = P.coeff 5 at h1
  change P.coeff 2 = P.coeff 4 at h2
  have h6 : P.coeff 6 = 1 := hd ▸ (show P.coeff P.natDegree = 1 from hP.monic.leadingCoeff)
  refine ⟨P.coeff 5, P.coeff 4 - 3, P.coeff 3 - 2*P.coeff 5, ?_⟩
  intro z hz
  rw [aeval_eq_sum_range, hd]
  simp [Finset.sum_range_succ, h6, h1, h2, h0]
  field_simp
  ring

private theorem integral_trace_impossible {P : ℤ[X]} (hP : Admissible P)
    (hd : P.natDegree = 6) {a b c : ℤ}
    (he : ∀ z : ℂ, z ≠ 0 →
      aeval z P = z^3 * ((z+z⁻¹)^3 + a*(z+z⁻¹)^2 + b*(z+z⁻¹) + c))
    (k : ℤ) : k^3 + a*k^2 + b*k + c ≠ 0 := by
  intro hk
  obtain ⟨s, hs⟩ := IsAlgClosed.exists_pow_nat_eq ((k : ℂ)^2 - 4) two_pos
  let z := ((k : ℂ) + s)/2
  have hz : z^2 - k*z + 1 = 0 := by unfold z; linear_combination hs / 4
  have hn : z ≠ 0 := by intro h; rw [h] at hz; norm_num at hz
  have hw : z + z⁻¹ = (k : ℂ) := by field_simp; linear_combination hz
  have hp : aeval z P = 0 := by
    rw [he z hn, hw, show (k : ℂ)^3 + a*k^2 + b*k + c = 0 by exact_mod_cast hk, mul_zero]
  let q : ℚ[X] := X^2 - C (k : ℚ)*X + 1
  have hq : q.natDegree = 2 := by
    have hl : (C (k : ℚ) * X).natDegree < (X^2 : ℚ[X]).natDegree := by
      exact lt_of_le_of_lt (natDegree_mul_le) (by simp)
    have hsub := natDegree_sub_eq_left_of_natDegree_lt hl
    rw [natDegree_X_pow] at hsub
    exact (natDegree_add_eq_left_of_natDegree_lt (by rw [hsub, natDegree_one]; decide)).trans hsub
  have hv : aeval z q = 0 := by simpa [q] using hz
  have hl := natDegree_le_of_dvd (minpoly.dvd ℚ z hv)
    (show q ≠ 0 by intro h; simp [h] at hq)
  rw [← hP.map_rat_eq_minpoly hp, hP.monic.natDegree_map, hd, hq] at hl
  omega

private theorem real_trace_in_range {P : ℤ[X]} (hP : Admissible P)
    (hnr : ∀ z ∈ rts P, z.im ≠ 0) {a b c : ℤ}
    (he : ∀ z : ℂ, z ≠ 0 →
      aeval z P = z^3 * ((z+z⁻¹)^3 + a*(z+z⁻¹)^2 + b*(z+z⁻¹) + c))
    {t : ℝ} (ht : t^3 + a*t^2 + b*t + c = 0) : |t| < 2 := by
  by_contra! h
  let u := (t + Real.sqrt (t^2 - 4))/2
  have hs : u^2 - t*u + 1 = 0 := by
    have h0 : 0 ≤ t^2 - 4 := by nlinarith [sq_abs t]
    unfold u
    linear_combination Real.sq_sqrt h0 / 4
  have hn : u ≠ 0 := by intro h; rw [h] at hs; norm_num at hs
  have hw : u + u⁻¹ = t := by field_simp; linear_combination hs
  have hp : aeval (u : ℂ) P = 0 := by
    rw [he _ (by exact_mod_cast hn), ← Complex.ofReal_inv, ← Complex.ofReal_add, hw,
      show (t : ℂ)^3 + a*t^2 + b*t + c = 0 by exact_mod_cast ht, mul_zero]
  exact hnr _ ((mem_rts_iff hP.monic).mpr hp) (Complex.ofReal_im u)

theorem boyd_reciprocal_sextic {P : ℤ[X]} (hP : Admissible P) (hr : Reciprocal P)
    (hd : P.natDegree = 6) : BoydIneq plastic P := by
  by_cases hnr : ∀ z ∈ rts P, z.im ≠ 0
  swap
  · push Not at hnr
    obtain ⟨z, hz, hz'⟩ := hnr
    exact boyd_real_root_le_twelve hP hr (by omega) hz hz'
  rw [boydIneq_iff_house hP, hd]
  by_contra! h
  have hh : house P < 1.074 := by
    by_contra! hn
    have := pow_le_pow_left₀ (by norm_num : (0 : ℝ) ≤ 1.074) hn 6
    linarith [plastic_rpow_three_halves_lt]
  obtain ⟨z, hz, hl⟩ : ∃ z ∈ rts P, 1 < ‖z‖ := by
    obtain ⟨z, hz, hn⟩ := exists_root_off_circle hP
    rcases lt_or_gt_of_ne hn with hlt | hgt
    · exact ⟨z⁻¹, inv_mem_rts hP hr hz, by rw [norm_inv]; exact
        (one_lt_inv₀ (norm_pos_iff.mpr (root_ne_zero hP.coeff0 hz))).mpr hlt⟩
    · exact ⟨z, hz, hgt⟩
  obtain ⟨a, b, c, he⟩ := trace_eval hP hr hd
  have hn := root_ne_zero hP.coeff0 hz
  have hz0 := (mem_rts_iff hP.monic).mp hz
  rw [he z hn] at hz0
  have hw := (mul_eq_zero.mp hz0).resolve_left (pow_ne_zero _ hn)
  obtain ⟨hx, hy, hy'⟩ := small_cubic_trace hl ((norm_le_house hz).trans_lt hh) (hnr z hz)
  let t := -(2*(z+z⁻¹).re + (a : ℝ))
  have hf (u : ℝ) : u^3 + a*u^2 + b*u + c =
      (u-t)*((u-(z+z⁻¹).re)^2 + (z+z⁻¹).im^2) := by
    rw [cubic_factor hw hy']
    unfold t
    ring
  have ht := real_trace_in_range hP hnr he (t := t) (by rw [hf, sub_self, zero_mul])
  apply adjacent_obstruction hx hy ht
  intro k
  rw [← hf]
  exact_mod_cast Int.one_le_abs (integral_trace_impossible hP hd he k)

theorem boyd_reciprocal_le_seven {P : ℤ[X]} (hP : Admissible P) (hr : Reciprocal P)
    (hd : P.natDegree ≤ 7) : BoydIneq plastic P := by
  obtain ⟨m, hm⟩ := (palindromic_even hP hr).2
  rcases (show P.natDegree ≤ 5 ∨ P.natDegree = 6 by omega) with h | h
  · exact boyd_reciprocal_low_degree hP hr h
  · exact boyd_reciprocal_sextic hP hr h

end
end BoydClean.Reciprocal

#print axioms BoydClean.Reciprocal.boyd_reciprocal_le_seven