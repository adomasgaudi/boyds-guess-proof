import GodelMonodromy.BoydClean.Reciprocal.AlternativeSector
import GodelMonodromy.BoydClean.Reciprocal.Robinson
import GodelMonodromy.BoydClean.Reciprocal.Needle

namespace BoydClean.Reciprocal
open Polynomial
open scoped ComplexConjugate
noncomputable section

private theorem trace_im_zero {a b : ℤ} {w : ℂ}
    (hw : w ^ 2 + a * w + b = 0) (hy : |w.im| < 1 / 2) : w.im = 0 := by
  by_contra hn
  have hre := congrArg Complex.re hw
  have him := congrArg Complex.im hw
  simp only [sq, Complex.add_re, Complex.add_im, Complex.mul_re, Complex.mul_im,
    Complex.intCast_re, Complex.intCast_im, Complex.zero_re, Complex.zero_im] at hre him
  have he : 2 * w.re + a = 0 := by
    apply mul_right_cancel₀ hn
    linarith
  have hdisc : ((4 * b - a ^ 2 : ℤ) : ℝ) = 4 * w.im ^ 2 := by
    push_cast
    nlinarith [congrArg (fun x : ℝ => x ^ 2) he]
  have hpos : (0 : ℤ) < 4 * b - a ^ 2 := by
    exact_mod_cast (show (0 : ℝ) < ((4 * b - a ^ 2 : ℤ) : ℝ) by
      rw [hdisc]
      positivity)
  have hlo : (1 : ℝ) ≤ ((4 * b - a ^ 2 : ℤ) : ℝ) := by
    exact_mod_cast (show 1 ≤ 4 * b - a ^ 2 by omega)
  nlinarith [abs_lt.mp hy]

private theorem trace_near_endpoint {z : ℂ} (ht : 1 < ‖z‖) (hu : ‖z‖ < 9/8)
    {a b : ℤ} (hw : (z + z⁻¹) ^ 2 + a * (z + z⁻¹) + b = 0) :
    ∃ x : ℝ, x ^ 2 + a * x + b = 0 ∧ (|x - 2| < 1/32 ∨ |x + 2| < 1/32) := by
  have hp := zero_lt_one.trans ht
  have hn := norm_pos_iff.mp hp
  have hi : z⁻¹ = (((‖z‖ ^ 2)⁻¹ : ℝ) : ℂ) * conj z := by
    apply mul_left_cancel₀ hn
    rw [mul_inv_cancel₀ hn, mul_left_comm, Complex.mul_conj', Complex.ofReal_inv]
    push_cast
    exact (inv_mul_cancel₀ (by exact_mod_cast (pow_ne_zero 2 hp.ne') : (‖z‖ : ℂ) ^ 2 ≠ 0)).symm
  have hlo : 3/4 < (‖z‖ ^ 2)⁻¹ := by
    field_simp
    nlinarith
  have hup : (‖z‖ ^ 2)⁻¹ < 1 := inv_lt_one_of_one_lt₀ (by nlinarith)
  have he : (z + z⁻¹).im = z.im * (1 - (‖z‖ ^ 2)⁻¹) := by
    rw [hi, Complex.add_im, Complex.mul_im, Complex.ofReal_re, Complex.ofReal_im, Complex.conj_im]
    ring
  have hy : |(z + z⁻¹).im| < 1/2 := by
    rw [he, abs_mul, abs_of_pos (sub_pos.mpr hup)]
    nlinarith [Complex.abs_im_le_norm z, abs_nonneg z.im]
  have hz := trace_im_zero hw hy
  have hz' : z.im = 0 :=
    (mul_eq_zero.mp (he.symm.trans hz)).resolve_right (sub_pos.mpr hup).ne'
  refine ⟨(z + z⁻¹).re, ?_, ?_⟩
  · have h := congrArg Complex.re hw
    simp only [sq, Complex.add_re, Complex.mul_re, Complex.intCast_re,
      Complex.intCast_im, Complex.zero_re, hz] at h
    rw [Complex.add_re]
    linarith
  · have hsq : z.re ^ 2 = ‖z‖ ^ 2 := by rw [Complex.sq_norm, Complex.normSq_apply, hz']; ring
    have hsmall : |‖z‖ + (‖z‖ ^ 2)⁻¹ * ‖z‖ - 2| < 1/32 := by
      rw [abs_lt]
      constructor <;> field_simp <;> nlinarith [sq_nonneg (‖z‖ - 1)]
    rw [hi, Complex.add_re, Complex.mul_re, Complex.ofReal_re, Complex.ofReal_im,
      zero_mul, sub_zero, Complex.conj_re]
    rcases sq_eq_sq_iff_eq_or_eq_neg.mp hsq with h | h
    · exact Or.inl (by rw [h]; exact hsmall)
    · right
      rw [h]
      rw [abs_lt] at hsmall ⊢
      constructor <;> linarith

private theorem endpoint_zero {a b : ℤ} {x : ℝ} (ha : |(a : ℝ)| ≤ 5)
    (hx : x ^ 2 + a * x + b = 0) (hd : |x - 2| < 1/32) : 4 + 2*a + b = 0 := by
  have he : ((4 + 2*a + b : ℤ) : ℝ) = (2-x)*(2+x+a) := by push_cast; linarith
  by_contra hn
  have hl : (1 : ℝ) ≤ |((4 + 2*a + b : ℤ) : ℝ)| := by exact_mod_cast Int.one_le_abs hn
  rw [he, abs_mul, abs_sub_comm] at hl
  have hu : |2+x+a| < 10 := by
    rw [abs_lt]
    constructor <;> linarith [abs_le.mp ha, abs_lt.mp hd]
  nlinarith [abs_nonneg (x-2)]

private theorem quartic_trace_coeff {P : ℤ[X]} (hP : Admissible P)
    (hd : P.natDegree = 4) (hh : house P < 9/8) : |(P.coeff 3 : ℝ)| ≤ 5 := by
  have hs : (P.map (algebraMap ℤ ℂ)).Splits := IsAlgClosed.splits _
  have he := hs.nextCoeff_eq_neg_sum_roots_of_monic (hP.monic.map _)
  rw [nextCoeff_of_natDegree_pos (by rw [hP.monic.natDegree_map]; exact hP.natDegree_pos),
    hP.monic.natDegree_map, hd, coeff_map] at he
  change (P.coeff 3 : ℂ) = -(rts P).sum at he
  rw [← Complex.norm_intCast, he, norm_neg]
  refine (norm_multiset_sum_le _).trans ?_
  have h := Multiset.sum_le_card_nsmul ((rts P).map (fun z => ‖z‖)) (house P) (by
    intro x hx
    obtain ⟨z, hz, rfl⟩ := Multiset.mem_map.mp hx
    exact norm_le_house hz)
  rw [Multiset.card_map, card_rts hP.monic, hd, nsmul_eq_mul] at h
  norm_num at h
  linarith

theorem boyd_reciprocal_quartic {P : ℤ[X]} (hP : Admissible P) (hr : Reciprocal P)
    (hd : P.natDegree = 4) : BoydIneq plastic P := by
  rw [boydIneq_iff_house hP, hd]
  by_contra! h
  have hh : house P < 9/8 := by
    by_contra! hn
    have := pow_le_pow_left₀ (by norm_num : (0 : ℝ) ≤ 9/8) hn 4
    linarith [plastic_rpow_three_halves_lt]
  let a := P.coeff 3
  let b := P.coeff 2 - 2
  have hp := (palindromic_even hP hr).1
  have h0 := coeff_zero_reverse P
  rw [hp, hP.monic.leadingCoeff] at h0
  have h1 := coeff_reverse P 1
  rw [hp, hd, revAt_le (by decide : 1 ≤ 4)] at h1
  change P.coeff 1 = a at h1
  have h4 : P.coeff 4 = 1 := hd ▸ (show P.coeff P.natDegree = 1 from hP.monic.leadingCoeff)
  have he (z : ℂ) : aeval z P = z ^ 4 + a * z ^ 3 + (b + 2 : ℂ) * z ^ 2 + a * z + 1 := by
    rw [aeval_eq_sum_range, hd]
    simp [Finset.sum_range_succ, h4, h1, h0, b, a]
    ring
  obtain ⟨z, hz, hl⟩ : ∃ z ∈ rts P, 1 < ‖z‖ := by
    obtain ⟨z, hz, hn⟩ := exists_root_off_circle hP
    rcases lt_or_gt_of_ne hn with hlt | hgt
    · exact ⟨z⁻¹, inv_mem_rts hP hr hz, by rw [norm_inv]; exact
        (one_lt_inv₀ (norm_pos_iff.mpr (root_ne_zero hP.coeff0 hz))).mpr hlt⟩
    · exact ⟨z, hz, hgt⟩
  have hn := root_ne_zero hP.coeff0 hz
  have hz0 := (mem_rts_iff hP.monic).mp hz
  rw [he] at hz0
  have hw : (z + z⁻¹)^2 + (a : ℂ)*(z+z⁻¹) + b = 0 := by
    field_simp
    linear_combination hz0
  obtain ⟨x, hx, hx'⟩ := trace_near_endpoint hl ((norm_le_house hz).trans_lt hh) hw
  have ha : |(a : ℝ)| ≤ 5 := quartic_trace_coeff hP hd hh
  rcases hx' with ht | ht
  · have hf := endpoint_zero ha hx ht
    have hfc : (4 : ℂ) + 2*a + b = 0 := by exact_mod_cast hf
    apply hP.root_pow_ne_one (α := 1) _ (n := 1) one_pos (by simp)
    rw [he]
    linear_combination hfc
  · have ha' : |((-a : ℤ) : ℝ)| ≤ 5 := by simpa using ha
    have hf := endpoint_zero (b := b) (x := -x) ha' (by push_cast; linarith)
      (by rw [abs_lt] at ht ⊢; constructor <;> linarith)
    have hfc : (4 : ℂ) + 2*(-(a : ℂ)) + b = 0 := by exact_mod_cast hf
    apply hP.root_pow_ne_one (α := -1) _ (n := 2) two_pos (by norm_num)
    rw [he]
    linear_combination hfc

theorem boyd_reciprocal_low_degree {P : ℤ[X]} (hP : Admissible P) (hr : Reciprocal P)
    (hd : P.natDegree ≤ 5) : BoydIneq plastic P := by
  obtain ⟨m, hm⟩ := (palindromic_even hP hr).2
  have hp := hP.natDegree_pos
  rcases (show P.natDegree = 2 ∨ P.natDegree = 4 by omega) with h | h
  · exact boyd_reciprocal_quadratic hP hr h
  · exact boyd_reciprocal_quartic hP hr h

theorem boyd_expand {θ : ℝ} {Q : ℤ[X]} (hQ : Q.Monic) (hb : BoydIneq θ Q)
    {m : ℕ} (hm : 0 < m) : BoydIneq θ (expand ℤ m Q) := by
  obtain ⟨z, hz, he⟩ := hb
  obtain ⟨w, hw⟩ := IsAlgClosed.exists_pow_nat_eq z hm
  refine ⟨w, ?_, ?_⟩
  · rw [mem_rts_iff (hQ.expand hm), expand_aeval, hw]
    exact (mem_rts_iff hQ).mp hz
  · rw [natDegree_expand, Nat.mul_comm, pow_mul, ← norm_pow, hw]
    exact he

theorem boyd_reciprocal_low_degree_expand {Q : ℤ[X]} (hQ : Admissible Q)
    (hr : Reciprocal Q) (hd : Q.natDegree ≤ 5) {m : ℕ} (hm : 0 < m) :
    BoydIneq plastic (expand ℤ m Q) :=
  boyd_expand hQ.monic (boyd_reciprocal_low_degree hQ hr hd) hm

end

end BoydClean.Reciprocal

#print axioms BoydClean.Reciprocal.boyd_reciprocal_quartic
#print axioms BoydClean.Reciprocal.boyd_reciprocal_low_degree
#print axioms BoydClean.Reciprocal.boyd_reciprocal_low_degree_expand