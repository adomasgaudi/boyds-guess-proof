import Boyd.Wedge.Basics
import Boyd.Wedge.Interfaces

open AnalyticTools CertCheck

namespace BoydClean.Below

open Finset Polynomial
open scoped ComplexConjugate

noncomputable section

theorem one_sub_mul_conj_ne {P : ℤ[X]} (hP : NonReciprocalUnit P) {a b : ℂ} (ha : a ∈ rts P)
    (hb : b ∈ rts P) : 1 - a * conj b ≠ 0 := fun he => by
  have hb' : conj b ∈ rts P := rts_conj (P := P) ▸ Multiset.mem_map_of_mem _ hb
  have ha0 := root_ne_zero hP.unit.ne_zero ha
  have hq : aeval (conj b) P.reverse = 0 := by
    rw [eq_inv_of_mul_eq_one_right (sub_eq_zero.mp he).symm,
      aeval_reverse_eq_pow_mul_aeval_inv P (inv_ne_zero ha0), inv_inv, (mem_aroots.mp ha).2, mul_zero]
  exact hP.notReciprocal (reciprocal_of_common_root hP.admissible (mem_aroots.mp hb').2 hq)

private theorem hasSum_multiset {s : Multiset ℂ} {f : ℕ → ℂ → ℝ} {g : ℂ → ℝ}
    (h : ∀ a ∈ s, HasSum (f · a) (g a)) : HasSum (fun n => (s.map (f n)).sum) (s.map g).sum := by
  induction s using Multiset.induction_on with
  | empty => simpa using hasSum_zero
  | cons a s ih => simpa using (h a (s.mem_cons_self a)).add (ih fun b hb => h b (s.mem_cons_of_mem hb))

private theorem pair_series {L D : ℕ} (h : ℝ) (hL : 0 < L) (hD : 0 < D) {w : ℂ} (hw : ‖w‖ < 1) :
    HasSum (fun n : ℕ => spectralWeight L h ((n : ℝ) / D) * (w ^ n).re / n)
      (-Real.log ‖1 - w‖ - h / (2 * D) * (fejer (L * D) w - 1)) := by
  have hT := Complex.hasSum_re (Complex.hasSum_taylorSeries_neg_log hw)
  simp only [Complex.neg_re, Complex.log_re, ← Complex.ofReal_natCast, Complex.div_ofReal_re] at hT
  have hD' : (0 : ℝ) < D := by exact_mod_cast hD
  have hL' : (0 : ℝ) < L := by exact_mod_cast hL
  have hF : HasSum (fun n : ℕ => h * ((n : ℝ) / D) * max 0 (1 - (n : ℝ) / D / L) * (w ^ n).re / n)
      (h / (2 * D) * (fejer (L * D) w - 1)) := by
    have e : h / (2 * D) * (fejer (L * D) w - 1) = ∑ n ∈ Ico 1 (L * D),
        h * ((n : ℝ) / D) * max 0 (1 - (n : ℝ) / D / L) * (w ^ n).re / n := by
      rw [fejer, add_sub_cancel_left, mul_sum, mul_sum]
      refine sum_congr rfl fun n hn => ?_
      have hn' := mem_Ico.mp hn
      have h0 : (0 : ℝ) < n := by exact_mod_cast hn'.1
      have h1 : (n : ℝ) < L * D := by exact_mod_cast hn'.2
      rw [max_eq_right (by rw [div_div, sub_nonneg, div_le_one (by positivity)]; linarith)]
      push_cast
      field_simp
    rw [e]
    refine hasSum_sum_of_ne_finset_zero fun n hn => ?_
    rcases Nat.eq_zero_or_pos n with rfl | hn0
    · simp
    · have h1 : (L * D : ℝ) ≤ n := by
        exact_mod_cast not_lt.mp fun h => hn (mem_Ico.mpr ⟨hn0, h⟩)
      rw [max_eq_left (by rw [div_div, sub_nonpos, le_div_iff₀ (by positivity)]; linarith)]
      simp
  convert hT.sub hF using 1
  funext n
  simp only [spectralWeight]
  ring

private theorem re_sum_map (s : Multiset ℂ) (f : ℂ → ℂ) :
    (s.map f).sum.re = (s.map fun a => (f a).re).sum := by
  induction s using Multiset.induction_on <;> simp_all

private theorem sum_pairs_re (s : Multiset ℂ) (n : ℕ) :
    (s.map fun a => (s.map fun b => ((a * conj b) ^ n).re).sum).sum = ‖(s.map (· ^ n)).sum‖ ^ 2 := by
  rw [← Complex.normSq_eq_norm_sq, ← Complex.ofReal_re (Complex.normSq _), ← Complex.mul_conj,
    map_multiset_sum, Multiset.map_map, ← Multiset.sum_map_mul_right, re_sum_map]
  refine congrArg Multiset.sum (Multiset.map_congr rfl fun a _ => ?_)
  rw [Function.comp_def, ← Multiset.sum_map_mul_left, re_sum_map]
  simp [mul_pow]

private theorem log_resultant {P : ℤ[X]} (hP : NonReciprocalUnit P) :
    Real.log |(P.resultant P.reverse : ℝ)| =
      pairSum (rts P) (rts P) fun a b => Real.log ‖1 - a * conj b‖ := by
  have hev (a : ℂ) : (P.reverse.map (algebraMap ℤ ℂ)).eval a = ((rts P).map fun b => 1 - a * b).prod := by
    rw [← reverse_map_of_injective _ (algebraMap ℤ ℂ).injective_int, map_complex_eq_prod hP.monic,
      reverse_prod_X_sub_C, eval_multiset_prod, Multiset.map_map]
    simp only [Function.comp_def, eval_sub, eval_one, eval_mul, eval_C, eval_X, mul_comm]
  have hne {a b} (ha : a ∈ rts P) (hb : b ∈ rts P) : 1 - a * b ≠ 0 := by
    have := one_sub_mul_conj_ne hP ha (rts_conj (P := P) ▸ Multiset.mem_map_of_mem _ hb)
    rwa [Complex.conj_conj] at this
  rw [← sum_log_norm_eval_eq_log_abs_resultant hP.monic fun a ha => by
    rw [hev]; exact Multiset.prod_ne_zero fun h => by
      obtain ⟨b, hb, e⟩ := Multiset.mem_map.mp h; exact hne ha hb e]
  refine congrArg Multiset.sum (Multiset.map_congr rfl fun a ha => ?_)
  rw [hev, Multiset.norm_prod, Real.log_multiset_prod fun x hx => by
    obtain ⟨y, hy, rfl⟩ := Multiset.mem_map.mp hx
    obtain ⟨b, hb, rfl⟩ := Multiset.mem_map.mp hy
    exact norm_ne_zero_iff.mpr (hne ha hb)]
  conv_rhs => rw [← rts_conj (P := P)]
  simp [Multiset.map_map, Function.comp_def]

theorem energy_identity {P : ℤ[X]} {L : ℕ} (h : ℝ) (hP : NonReciprocalUnit P) (hR : SmallHouse P)
    (hL : 0 < L) :
    HasSum (weightedTerm P L h) (2 * C + h / 2 - pairSum (rts P) (rts P) (pairCost P L h) / d P -
      Real.log |(P.resultant P.reverse : ℝ)| / d P) := by
  have hd := d_pos hP
  have hρ := one_lt_rho hP
  have hρ0 : 0 < rho P := by linarith
  have hw {a b} (ha : a ∈ rts P) (hb : b ∈ rts P) : ‖a * conj b / (rho P : ℂ) ^ 4‖ < 1 := by
    rw [norm_div, norm_mul, Complex.norm_conj, norm_pow, Complex.norm_real,
      Real.norm_of_nonneg hρ0.le, div_lt_one (by positivity)]
    nlinarith [mul_le_mul (hR a ha) (hR b hb) (norm_nonneg _) hρ0.le, one_lt_pow₀ hρ two_ne_zero]
  have H := (hasSum_multiset fun a ha => hasSum_multiset fun b hb =>
    pair_series h hL hP.admissible.natDegree_pos (hw ha hb)).div_const (d P)
  have hreal (n : ℕ) : ‖((rts P).map (· ^ n)).sum‖ ^ 2 = Nine.trace P n ^ 2 := by
    have he : conj ((rts P).map (· ^ n)).sum = ((rts P).map (· ^ n)).sum := by
      conv_rhs => rw [← rts_conj (P := P)]
      simp [map_multiset_sum, Multiset.map_map, Function.comp_def]
    have hi := congrArg Complex.im he
    rw [Complex.conj_im] at hi
    have him : (((rts P).map fun a => a ^ n).sum).im = 0 := by linarith
    rw [Complex.sq_norm, Complex.normSq_apply, Nine.trace, him]
    ring
  convert H using 1
  · funext n
    have e (a b : ℂ) : spectralWeight L h ((n : ℝ) / P.natDegree) *
        ((a * conj b / (rho P : ℂ) ^ 4) ^ n).re / n =
        spectralWeight L h ((n : ℝ) / d P) / n / rho P ^ (4 * n) * ((a * conj b) ^ n).re := by
      rw [div_pow, ← pow_mul, ← Complex.ofReal_pow, Complex.div_ofReal_re]
      ring
    simp only [e]
    simp only [Multiset.sum_map_mul_left, sum_pairs_re, hreal, weightedTerm, energyTerm]
    rw [rho, ← Real.exp_nat_mul, show -4 * C * ((n : ℝ) / d P) = -((4 * n : ℕ) * (C / d P)) by
      push_cast; ring, Real.exp_neg]
    field_simp
    try ring
  · have e (a b : ℂ) (ha : a ∈ rts P) (hb : b ∈ rts P) :
        -Real.log ‖1 - a * conj b / (rho P : ℂ) ^ 4‖ - h / (2 * P.natDegree) *
          (fejer (L * P.natDegree) (a * conj b / (rho P : ℂ) ^ 4) - 1) =
        2 * C / d P + h / (2 * d P) - pairCost P L h a b - Real.log ‖1 - a * conj b‖ := by
      have h1 : ‖1 - a * conj b / (rho P : ℂ) ^ 4‖ ≠ 0 :=
        norm_ne_zero_iff.mpr (sub_ne_zero.mpr fun he => by simpa [← he] using hw ha hb)
      have h2 : ‖1 - a * conj b‖ ≠ 0 := norm_ne_zero_iff.mpr (one_sub_mul_conj_ne hP ha hb)
      simp only [pairCost, resultantKernel]
      rw [Real.log_div (mul_ne_zero (by positivity) h1) h2, Real.log_mul (by positivity) h1,
        Real.log_pow, rho, Real.log_exp]
      push_cast
      field_simp
      try ring
    rw [log_resultant hP, congrArg Multiset.sum (Multiset.map_congr rfl fun a ha =>
      congrArg Multiset.sum (Multiset.map_congr rfl fun b hb => e a b ha hb))]
    simp only [pairSum, Multiset.sum_map_sub, Multiset.map_const', Multiset.sum_replicate,
      nsmul_eq_mul, card_rts hP.monic]
    field_simp
    try ring

end
end BoydClean.Below
