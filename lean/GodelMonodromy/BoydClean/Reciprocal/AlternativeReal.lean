import GodelMonodromy.BoydClean.Reciprocal.AlternativeQuartic

namespace BoydClean.Reciprocal
open Polynomial
noncomputable section

private theorem weighted_pair_bound {u v H M : ℝ}
    (hs : u^2 + v^2 ≤ 2 + 2*H^2) (hm : 0 ≤ M)
    (hm' : 27 * (2 + 2*H^2)^4 ≤ 256*M^2) : u^3 * v ≤ M := by
  have he (a b : ℝ) : 27*(a+b)^4 - 256*a^3*b =
      (a - 3*b)^2 * (27*a^2 + 14*a*b + 3*b^2) := by ring
  have h : 0 ≤ 27 * (u^2+v^2)^4 - 256*(u^2)^3*v^2 := by rw [he]; positivity
  have hh := pow_le_pow_left₀ (by positivity) hs 4
  apply le_of_sq_le_sq _ hm
  linarith

private theorem real_approx {z : ℂ} (hz : z.im = 0) (hn : z ≠ 0)
    {H : ℝ} (ht : ‖z‖ ≤ H) (hi : ‖z⁻¹‖ ≤ H) :
    ∃ e : ℤ, (e = 1 ∨ e = -1) ∧ ‖z - e‖ ≤ H - 1 ∧ ‖z⁻¹ - e‖ ≤ H - 1 := by
  have ho : ∃ e : ℤ, (e = 1 ∨ e = -1) ∧ z = e * (‖z‖ : ℂ) := by
    have hs : z.re ^ 2 = ‖z‖ ^ 2 := by rw [Complex.sq_norm, Complex.normSq_apply, hz]; ring
    rcases sq_eq_sq_iff_eq_or_eq_neg.mp hs with h | h
    · exact ⟨1, Or.inl rfl, by apply Complex.ext <;> simp [h, hz]⟩
    · exact ⟨-1, Or.inr rfl, by apply Complex.ext <;> simp [h, hz]⟩
  obtain ⟨e, he, h⟩ := ho
  have he' : (e : ℂ)⁻¹ = e := by rcases he with rfl | rfl <;> norm_num
  have he'' : ‖(e : ℂ)‖ = 1 := by rcases he with rfl | rfl <;> norm_num
  have h' : z⁻¹ = e * ((‖z‖⁻¹ : ℝ) : ℂ) := by
    conv_lhs => rw [h, mul_inv, he']
    rw [Complex.ofReal_inv]
  have hp := norm_pos_iff.mpr hn
  rw [norm_inv] at hi
  have haux : 2 ≤ ‖z‖ + ‖z‖⁻¹ := by
    field_simp
    nlinarith [sq_nonneg (‖z‖ - 1)]
  have heq (t : ℝ) : ‖(e : ℂ) * t - e‖ = |t - 1| := by
    rw [← mul_sub_one, norm_mul, he'', one_mul, ← Complex.ofReal_one, ← Complex.ofReal_sub,
      Complex.norm_real, Real.norm_eq_abs]
  refine ⟨e, he, ?_, ?_⟩
  · rw [h, heq, abs_le]
    constructor <;> linarith
  · rw [h', heq, abs_le]
    constructor <;> linarith

private theorem weighted_product {P : ℤ[X]} (hP : Admissible P)
    {e : ℤ} (he : e = 1 ∨ e = -1) :
    1 ≤ ((rts P).map (fun z => ‖z - (e : ℂ)‖ ^ 3 * ‖z + e‖)).prod := by
  let Q : ℤ[X] := (X - C e) ^ 3 * (X + C e)
  have heval (z : ℂ) : (Q.map (algebraMap ℤ ℂ)).eval z = (z - e) ^ 3 * (z + e) := by
    simp [Q]
  have hn : ∀ z ∈ rts P, (Q.map (algebraMap ℤ ℂ)).eval z ≠ 0 := by
    intro z hz
    have h := hP.root_pow_ne_one ((mem_rts_iff hP.monic).mp hz) (n := 2) two_pos
    rw [heval]
    apply mul_ne_zero
    · apply pow_ne_zero
      intro hx
      rw [sub_eq_zero.mp hx] at h
      rcases he with rfl | rfl <;> norm_num at h
    · intro hx
      rw [eq_neg_of_add_eq_zero_left hx] at h
      rcases he with rfl | rfl <;> norm_num at h
  have hl : (1 : ℝ) ≤ |((resultant P Q P.natDegree Q.natDegree : ℤ) : ℝ)| := by
    exact_mod_cast Int.one_le_abs (resultant_ne_zero_of_eval_ne_zero hP.monic hn)
  rw [← Complex.norm_intCast, resultant_eq_prod_eval_roots hP.monic, Multiset.norm_prod,
    Multiset.map_map] at hl
  simpa only [Function.comp_def, heval, norm_mul, norm_pow] using hl

theorem boyd_of_real_pair_bound {P : ℤ[X]} (hP : Admissible P) (hr : Reciprocal P)
    {z : ℂ} (hz : z ∈ rts P) (hzr : z.im = 0)
    {H M : ℝ} (hH : 1 ≤ H) (hB : 61 / 40 ≤ H ^ P.natDegree) (hm : 0 ≤ M)
    (hm' : 27 * (2 + 2*H^2)^4 ≤ 256*M^2)
    (hsmall : ((H-1)^3 * (H+1))^2 * M^(P.natDegree-2) < 1) :
    BoydIneq plastic P := by
  rw [boydIneq_iff_house hP]
  by_contra! h
  have hh : house P < H := by
    by_contra! hn
    exact h.not_ge ((plastic_rpow_three_halves_lt.le.trans hB).trans
      (pow_le_pow_left₀ (by linarith) hn _))
  have hi := inv_mem_rts hP hr hz
  have ha (w : ℂ) (hw : w ∈ rts P) : ‖w‖ ≤ H := (norm_le_house hw).trans hh.le
  obtain ⟨e, he, hez, hei⟩ :=
    real_approx hzr (root_ne_zero hP.coeff0 hz) (ha _ hz) (ha _ hi)
  have he' : ‖(e : ℂ)‖ = 1 := by rcases he with rfl | rfl <;> norm_num
  have hn : z⁻¹ ≠ z := by
    intro heq
    apply hP.root_pow_ne_one ((mem_rts_iff hP.monic).mp hz) (n := 2) two_pos
    rw [sq]
    exact (congrArg (fun w : ℂ => z * w) heq.symm).trans
      (mul_inv_cancel₀ (root_ne_zero hP.coeff0 hz))
  obtain ⟨s, hs⟩ := Multiset.exists_cons_of_mem hz
  rw [hs, Multiset.mem_cons] at hi
  obtain ⟨t, ht⟩ := Multiset.exists_cons_of_mem (hi.resolve_left hn)
  rw [ht] at hs
  have hc : P.natDegree - 2 = t.card := by
    rw [← card_rts hP.monic, hs, Multiset.card_cons, Multiset.card_cons]
    omega
  let f := fun w : ℂ => ‖w - (e : ℂ)‖ ^ 3 * ‖w + e‖
  have hf (w : ℂ) (hw : w ∈ rts P) : f w ≤ M := by
    have hu := pow_le_pow_left₀ (norm_nonneg w) (ha _ hw) 2
    apply weighted_pair_bound _ hm hm'
    have hpar : ‖w - (e : ℂ)‖ ^ 2 + ‖w + e‖ ^ 2 = 2 * ‖(e : ℂ)‖^2 + 2 * ‖w‖^2 := by
      simp only [Complex.sq_norm, Complex.normSq_apply, Complex.add_re, Complex.add_im,
        Complex.sub_re, Complex.sub_im]
      ring
    rw [hpar, he']
    linarith
  have hsp (w : ℂ) (hw : w ∈ rts P) (hnear : ‖w - (e : ℂ)‖ ≤ H - 1) :
      f w ≤ (H-1)^3 * (H+1) :=
    mul_le_mul (pow_le_pow_left₀ (norm_nonneg _) hnear 3)
      ((norm_add_le _ _).trans (add_le_add (ha w hw) he'.le)) (norm_nonneg _)
      (pow_nonneg (sub_nonneg.mpr hH) 3)
  have ht' : (t.map f).prod ≤ M^t.card := by
    have hle := Multiset.prod_map_le_prod_map₀ (s := t) f (fun _ => M)
      (fun z hz => by unfold f; positivity)
      (fun w hw => hf w (by rw [hs]; exact Multiset.mem_cons_of_mem (Multiset.mem_cons_of_mem hw)))
    simpa [Multiset.map_const'] using hle
  have hlo : 1 ≤ ((rts P).map f).prod := weighted_product hP he
  rw [hs, Multiset.map_cons, Multiset.map_cons, Multiset.prod_cons, Multiset.prod_cons,
    ← mul_assoc] at hlo
  rw [hc, sq] at hsmall
  apply hsmall.not_ge
  exact hlo.trans (mul_le_mul
    (mul_le_mul (hsp z hz hez) (hsp z⁻¹ (inv_mem_rts hP hr hz) hei)
      (by unfold f; positivity) (by have := sub_nonneg.mpr hH; positivity)) ht'
    (Multiset.prod_map_nonneg (by intro w hw; unfold f; positivity))
    (mul_self_nonneg _))

theorem boyd_real_root_le_twelve {P : ℤ[X]} (hP : Admissible P) (hr : Reciprocal P)
    (hd : P.natDegree ≤ 12) {z : ℂ} (hz : z ∈ rts P) (hzr : z.im = 0) :
    BoydIneq plastic P := by
  by_cases hl : P.natDegree ≤ 5
  · exact boyd_reciprocal_low_degree hP hr hl
  obtain ⟨m, hm⟩ := (palindromic_even hP hr).2
  rcases (show P.natDegree = 6 ∨ P.natDegree = 8 ∨ P.natDegree = 10 ∨
      P.natDegree = 12 by omega) with h | h | h | h
  · apply boyd_of_real_pair_bound hP hr hz hzr (H := 1.08) (M := 6.2) <;> norm_num [h]
  · apply boyd_of_real_pair_bound hP hr hz hzr (H := 1.06) (M := 6) <;> norm_num [h]
  · apply boyd_of_real_pair_bound hP hr hz hzr (H := 1.05) (M := 6) <;> norm_num [h]
  · apply boyd_of_real_pair_bound hP hr hz hzr (H := 1.036) (M := 5.6) <;> norm_num [h]

end

end BoydClean.Reciprocal

#print axioms BoydClean.Reciprocal.boyd_real_root_le_twelve
