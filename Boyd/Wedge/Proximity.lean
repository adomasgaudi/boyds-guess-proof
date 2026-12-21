import Boyd.Wedge.Interfaces
import AnalyticTools.SchurFunctions.SchurJet

open AnalyticTools CertCheck

namespace BoydClean.Below

open Complex Filter Metric Set Polynomial AnalyticTools.Disc
open scoped Topology ComplexConjugate PowerSeries

noncomputable section

private def blaschkeFn (s : Multiset ℂ) (c z : ℂ) : ℂ := c * (s.map fun a => mob a z).prod

private theorem isSchur_blaschkeFn {s : Multiset ℂ} (hs : ∀ a ∈ s, ‖a‖ < 1) {c : ℂ}
    (hc : ‖c‖ = 1) : IsSchurFn (blaschkeFn s c) := by
  refine ⟨fun z hz => analyticAt_const.mul ?_, fun z hz => ?_⟩
  · induction s using Multiset.induction_on with
    | empty => simpa using analyticAt_const
    | cons a s ih =>
      simp only [Multiset.map_cons, Multiset.prod_cons]
      exact ((analyticAt_id.sub analyticAt_const).div (analyticAt_const.sub
        (analyticAt_const.mul analyticAt_id)) (den_ne (hs a (s.mem_cons_self a)) hz.le)).mul
        (ih fun b hb => hs b (Multiset.mem_cons_of_mem hb))
  · rw [blaschkeFn, norm_mul, hc, one_mul, Multiset.norm_prod, Multiset.map_map]
    exact (Multiset.prod_map_le_prod_map₀ (fun a => ‖mob a z‖) (fun _ => (1 : ℝ))
      (fun _ _ => norm_nonneg _) fun a ha => mob_le_one (hs a ha) hz.le).trans_eq (by simp)

private theorem blaschkeFn_eq_ratio {s : Multiset ℂ} (hs : s.map (starRingEnd ℂ) = s) (c z : ℂ) :
    blaschkeFn s c z = c * (aeval z (realRootPoly s) / aeval z (realRootPoly s).reverse) := by
  have hden : (s.map fun a => 1 - conj a * z).prod = (s.map fun a => 1 - a * z).prod := by
    simpa [Multiset.map_map, Function.comp_def] using
      congrArg (fun r : Multiset ℂ => (r.map fun a => 1 - a * z).prod) hs
  simp only [blaschkeFn, mob]
  rw [Multiset.prod_map_div, hden]
  simp only [aeval_def, ← eval_map]
  rw [← reverse_map_of_injective _ (algebraMap ℝ ℂ).injective, map_realRootPoly hs, rootPoly,
    reverse_prod_X_sub_C]
  simp only [eval_multiset_prod, Multiset.map_map, Function.comp_apply, eval_sub, eval_X,
    eval_C, eval_one, eval_mul]

private def phase (p : ℝ[X]) : ℂ := (Real.sign (p.coeff 0) : ℂ)

private theorem norm_phase {p : ℝ[X]} (h : p.coeff 0 ≠ 0) : ‖phase p‖ = 1 := by
  rcases sign_eq_one_or_neg_one h with h | h <;> simp [phase, h]

private theorem jet_root_products {P : ℤ[X]} (hP : CircleFreeUnit P) :
    Jet (firstIndex P) (blaschkeFn (insideRoots P) (phase (insidePoly P)))
      (blaschkeFn (reflectedOutsideRoots P) (phase (reflectedOutsidePoly P))) := by
  have hsb (p : ℝ[X]) (hp : p.Monic) : signedBlaschke p * (p.reverse : ℝ⟦X⟧) =
      ((Polynomial.C (Real.sign (p.coeff 0)) * p : ℝ[X]) : ℝ⟦X⟧) := by
    rw [signedBlaschke, mul_assoc, blaschke_mul_reverse hp.ne_zero, coe_mul, coe_C]
  obtain ⟨Q, hQ⟩ : X ^ firstIndex P ∣
      Polynomial.C (Real.sign ((insidePoly P).coeff 0)) * insidePoly P *
        (reflectedOutsidePoly P).reverse - Polynomial.C (Real.sign ((reflectedOutsidePoly P).coeff 0)) *
          reflectedOutsidePoly P * (insidePoly P).reverse := by
    rw [X_pow_dvd_iff]
    intro j hj
    let den : ℝ⟦X⟧ := (((insidePoly P).reverse : ℝ[X]) : ℝ⟦X⟧) *
      (((reflectedOutsidePoly P).reverse : ℝ[X]) : ℝ⟦X⟧)
    have hh := congrArg (fun f : ℝ⟦X⟧ => f * den) (blaschkeIn_sub_blaschkeOut hP)
    change (blaschkeIn P - blaschkeOut P) * den =
      (PowerSeries.X ^ firstIndex P * echoSeries P) * den at hh
    rw [sub_mul, blaschkeIn, blaschkeOut] at hh
    unfold den at hh
    rw [← mul_assoc, hsb _ (insidePoly_monic P), mul_comm ((((insidePoly P).reverse) : ℝ[X]) : ℝ⟦X⟧),
      ← mul_assoc, hsb _ (reflectedOutsidePoly_monic P), mul_assoc (PowerSeries.X ^ firstIndex P),
      ← coe_mul, ← coe_mul, ← coe_sub] at hh
    rw [← coeff_coe, hh, PowerSeries.coeff_X_pow_mul']
    simp [show ¬ firstIndex P ≤ j by omega]
  let den := (insidePoly P).reverse * (reflectedOutsidePoly P).reverse
  have hden₀ : aeval (0 : ℂ) den ≠ 0 := by
    unfold den
    rw [map_mul]
    simp [aeval_def, eval₂_at_zero, coeff_zero_reverse, (insidePoly_monic P).leadingCoeff,
      (reflectedOutsidePoly_monic P).leadingCoeff]
  have hd : AnalyticAt ℂ (fun z : ℂ => aeval z den) 0 := den.differentiable_aeval.analyticAt _
  refine ⟨fun z => aeval z Q / aeval z den, (Q.differentiable_aeval.analyticAt _).div hd hden₀, ?_⟩
  filter_upwards [hd.continuousAt.eventually_ne hden₀] with z hz
  have hz' : aeval z (insidePoly P).reverse * aeval z (reflectedOutsidePoly P).reverse ≠ 0 := by
    simpa [den] using hz
  have hval := congrArg (aeval z) hQ
  simp only [map_sub, map_mul, map_pow, aeval_X, aeval_C, Complex.coe_algebraMap] at hval
  change blaschkeFn _ _ z - blaschkeFn _ _ z = z ^ firstIndex P * (aeval z Q / aeval z den)
  rw [blaschkeFn_eq_ratio (insideRoots_conj P), blaschkeFn_eq_ratio (reflectedOutsideRoots_conj P)]
  change _ * (_ / aeval z (insidePoly P).reverse) - _ * (_ / aeval z (reflectedOutsidePoly P).reverse) = _
  rw [← mul_div_assoc, ← mul_div_assoc, div_sub_div _ _ (left_ne_zero_of_mul hz')
    (right_ne_zero_of_mul hz'), map_mul, ← mul_div_assoc, mul_comm (aeval z (insidePoly P).reverse)]
  exact congrArg (· / _) hval

private theorem outside_factor {P : ℤ[X]} (hP : NonReciprocalUnit P) {a b : ℂ}
    (ha : a ∈ outsideRoots P) (hb : b ∈ insideRoots P) :
    mob a⁻¹ b ≠ 0 ∧ -Real.log ‖mob a⁻¹ b‖ = reflectedGreen (conj a) b := by
  have ha0 := root_ne_zero hP.unit.ne_zero (Multiset.mem_of_mem_filter ha)
  have hin : ‖a⁻¹‖ < 1 := by rw [norm_inv]; exact inv_lt_one_of_one_lt₀ (Multiset.mem_filter.mp ha).2
  have hden := den_ne hin (Multiset.mem_filter.mp hb).2.le
  have hab : 1 - a * b ≠ 0 := fun he => by
    have hq : aeval b P.reverse = 0 := by
      rw [eq_inv_of_mul_eq_one_right (sub_eq_zero.mp he).symm,
        aeval_reverse_eq_pow_mul_aeval_inv P (inv_ne_zero ha0), inv_inv,
        (mem_aroots.mp (Multiset.mem_of_mem_filter ha)).2, mul_zero]
    exact hP.notReciprocal (reciprocal_of_common_root hP.admissible
      (mem_aroots.mp (Multiset.mem_of_mem_filter hb)).2 hq)
  have hnum : b - a⁻¹ = -(a⁻¹ * (1 - a * b)) := by
    rw [mul_sub, mul_one, ← mul_assoc, inv_mul_cancel₀ ha0, one_mul, neg_sub]
  have hX : ‖1 - conj a⁻¹ * b‖ = ‖1 - b / conj a‖ := by rw [map_inv₀, div_eq_mul_inv, mul_comm b]
  have h1 : ‖1 - a * b‖ ≠ 0 := norm_ne_zero_iff.mpr hab
  have h2 : ‖1 - b / conj a‖ ≠ 0 := hX ▸ norm_ne_zero_iff.mpr hden
  have h3 : ‖a‖ ≠ 0 := norm_ne_zero_iff.mpr ha0
  refine ⟨div_ne_zero (hnum ▸ neg_ne_zero.mpr (mul_ne_zero (inv_ne_zero ha0) hab)) hden, ?_⟩
  rw [mob, hnum, norm_div, norm_neg, norm_mul, norm_inv, hX, reflectedGreen, conj_conj, norm_conj,
    Real.log_div (mul_ne_zero (inv_ne_zero h3) h1) h2, Real.log_mul (inv_ne_zero h3) h1,
    Real.log_inv, Real.log_div h2 h1]
  ring

theorem root_potential {P : ℤ[X]} (hP : NonReciprocalUnit P) {b : ℂ} (hb : b ∈ insideRoots P) :
    Real.log (Real.cosh (u P * depth P b)) ≤
      ((outsideRoots P).map fun a => reflectedGreen a b).sum := by
  have hC := hP.toCircleFreeUnit
  have hb0 := norm_pos_iff.mpr (root_ne_zero hP.unit.ne_zero (Multiset.mem_of_mem_filter hb))
  set H := blaschkeFn (reflectedOutsideRoots P) (phase (reflectedOutsidePoly P))

  have hH : ‖H b‖ = ((outsideRoots P).map fun a => ‖mob a⁻¹ b‖).prod := by
    simp only [H, blaschkeFn, norm_mul, norm_phase (coeff_zero_reflectedOutsidePoly_ne_zero P),
      one_mul, Multiset.norm_prod, Multiset.map_map]
    rfl
  have hpos : 0 < ‖H b‖ := hH ▸ Multiset.prod_pos fun x hx => by
    obtain ⟨a, ha, rfl⟩ := Multiset.mem_map.mp hx
    exact norm_pos_iff.mpr (outside_factor hP ha hb).1
  have hsum : -Real.log ‖H b‖ = ((outsideRoots P).map fun a => reflectedGreen a b).sum := by
    rw [hH, Real.log_multiset_prod fun x hx => by
      obtain ⟨a, ha, rfl⟩ := Multiset.mem_map.mp hx
      exact norm_ne_zero_iff.mpr (outside_factor hP ha hb).1, ← Multiset.sum_map_neg,
      Multiset.map_map]
    have hconj : (outsideRoots P).map (starRingEnd ℂ) = outsideRoots P := filter_norm_conj P (1 < ·)
    conv_rhs => rw [← hconj, Multiset.map_map]
    exact congrArg Multiset.sum (Multiset.map_congr rfl fun a ha => (outside_factor hP ha hb).2)

  have hle := norm_le_of_jet (isSchur_blaschkeFn (fun a ha => (Multiset.mem_filter.mp ha).2)
    (norm_phase (coeff_zero_insidePoly_ne_zero hC))) (isSchur_blaschkeFn (fun a ha => by
      obtain ⟨c, hc, rfl⟩ := Multiset.mem_map.mp ha
      rw [norm_inv]; exact inv_lt_one_of_one_lt₀ (Multiset.mem_filter.mp hc).2)
    (norm_phase (coeff_zero_reflectedOutsidePoly_ne_zero P))) (jet_root_products hC)
    (Multiset.mem_filter.mp hb).2 hb0
    (mul_eq_zero_of_right _ (Multiset.prod_eq_zero (Multiset.mem_map.mpr ⟨b, hb, by simp [mob]⟩)))
  rw [pow_mul'] at hle
  set t := ‖b‖ ^ m P
  have ht : 0 < t := pow_pos hb0 _
  have hcosh : Real.cosh (u P * depth P b) = (1 + t ^ 2) / (2 * t) := by
    have hd : d P ≠ 0 := Nat.cast_ne_zero.mpr hP.admissible.natDegree_pos.ne'
    rw [show u P * depth P b = -Real.log t by
      simp only [u, depth, t, Real.log_pow]; field_simp, Real.cosh_eq, neg_neg, Real.exp_neg,
      Real.exp_log ht]
    field_simp
  rw [← hsum, hcosh, ← Real.log_inv]
  exact Real.log_le_log (by positivity) (by simpa [inv_div] using inv_anti₀ hpos hle)

end
end BoydClean.Below
