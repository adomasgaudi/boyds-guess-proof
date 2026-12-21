import Boyd.Wedge.Basics
import AnalyticTools.MahlerMeasure.Conjugates
import Boyd.Wedge.Interfaces

open AnalyticTools CertCheck

namespace BoydClean.Below

open Polynomial

noncomputable section

theorem mismatch_eq_zero_of_equal_traces {P : ℤ[X]} (hp : P.Monic)
    (hpi : Irreducible (P.map (algebraMap ℤ ℚ))) (hunit : IsUnit (P.coeff 0))
    {f : ℚ[X]} (hf : f.Monic) (hfi : Irreducible f) {η : ℤ}
    (hη : η = 1 ∨ η = -1) {m : ℕ} (hm : 0 < m) {a : ℂ} (ha : a ∈ rts P)
    (hfa : aeval ((η : ℂ) * a ^ m) f = 0)
    (htrace : (f.aroots ℂ).sum = ((f.aroots ℂ).map Inv.inv).sum) :
    skewTrace P m / (m : ℝ) = 0 := by
  obtain ⟨n, _, hn⟩ := signed_power_sum_eq_nsmul hp hpi hf hfi η m ha hfa
  have hdirect := hn id
  rw [Multiset.map_id] at hdirect
  have h := hdirect.trans ((congrArg (n • ·) htrace).trans (hn Inv.inv).symm)
  have hsign (b : ℂ) : ((η : ℂ) * b ^ m) - ((η : ℂ) * b ^ m)⁻¹ =
      (η : ℂ) * (b ^ m - b⁻¹ ^ m) := by
    rcases hη with rfl | rfl <;> simp [inv_pow] <;> ring
  have hskew : (η : ℂ) * skewPowerSum (rts P) m = 0 := by
    rw [skewPowerSum, ← Multiset.sum_map_mul_left]
    simp only [← hsign, Multiset.sum_map_sub]
    exact sub_eq_zero.mpr h
  have hη0 : (η : ℂ) ≠ 0 := by rcases hη with rfl | rfl <;> norm_num
  have hz : (skewTrace P m : ℂ) = 0 := by
    rw [skewTrace_eq_skewPowerSum hp hunit hm]
    exact (mul_eq_zero.mp hskew).resolve_left hη0
  exact div_eq_zero_iff.mpr (Or.inl (by exact_mod_cast hz))

theorem signed_factor_coeff_zero {P : ℤ[X]} (hp : P.Monic)
    (hpi : Irreducible (P.map (algebraMap ℤ ℚ))) (hunit : IsUnit (P.coeff 0))
    {f : ℚ[X]} (hf : f.Monic) (hfi : Irreducible f) {η : ℤ}
    (hη : η = 1 ∨ η = -1) (m : ℕ) {a : ℂ} (ha : a ∈ rts P)
    (hfa : aeval ((η : ℂ) * a ^ m) f = 0) : f.coeff 0 = 1 ∨ f.coeff 0 = -1 := by
  have haP : aeval a (P.map (algebraMap ℤ ℚ)) = 0 := by
    rw [aeval_map_algebraMap]
    exact (mem_aroots.mp ha).2
  have hfa' : aeval ((algebraMap ℚ ℂ (η : ℚ)) * a ^ m) f = 0 := by
    simpa [map_intCast] using hfa
  have hnonzero (b : ℂ) (hb : b ∈ f.aroots ℂ) : ‖b‖ ≠ 0 := by
    obtain ⟨a', ha'P, ha'b⟩ := AnalyticTools.Trace.signed_conjugate_lifts
      (hp.map (algebraMap ℤ ℚ)) hf hfi (η : ℚ) m haP hfa' (mem_aroots.mp hb).2
    rw [aeval_map_algebraMap] at ha'P
    have ha' := root_ne_zero hunit.ne_zero (mem_aroots.mpr ⟨hp.ne_zero, ha'P⟩)
    rw [← ha'b, map_intCast, norm_ne_zero_iff]
    rcases hη with rfl | rfl <;> simpa using pow_ne_zero m ha'
  obtain ⟨n, hn, hsum⟩ := signed_power_sum_eq_nsmul hp hpi hf hfi η m ha hfa
  have hp1 : ((rts P).map (fun b => ‖b‖)).prod = 1 :=
    (abs_coeff_zero_eq_prod hp).symm.trans (abs_coeff_zero_eq_one hunit)
  have hlogP : ((rts P).map (fun b => Real.log ‖b‖)).sum = 0 := by
    rw [show (fun b : ℂ => Real.log ‖b‖) = Real.log ∘ (fun b : ℂ => ‖b‖) from rfl,
      ← Multiset.map_map]
    rw [sum_log_eq_log_prod, hp1, Real.log_one]
    intro b hb
    obtain ⟨z, hz, rfl⟩ := Multiset.mem_map.mp hb
    exact norm_pos_iff.mpr (root_ne_zero hunit.ne_zero hz)
  have h := hsum (fun b => Real.log ‖b‖)
  have hnorm (b : ℂ) : ‖(η : ℂ) * b ^ m‖ = ‖b‖ ^ m := by
    rcases hη with rfl | rfl <;> simp [norm_pow]
  simp only [hnorm, Real.log_pow, Multiset.sum_map_mul_left, Function.comp_def] at h
  rw [hlogP, mul_zero] at h
  have hnR : (0 : ℝ) < n := by exact_mod_cast hn
  have hlogF : ((f.aroots ℂ).map (fun b => Real.log ‖b‖)).sum = 0 :=
    (mul_eq_zero.mp (by simpa only [nsmul_eq_mul] using h.symm)).resolve_left hnR.ne'
  have hfpos : ∀ x ∈ (f.aroots ℂ).map (fun b => ‖b‖), 0 < x := by
    intro x hx
    obtain ⟨b, hb, rfl⟩ := Multiset.mem_map.mp hx
    exact lt_of_le_of_ne (norm_nonneg _) (hnonzero b hb).symm
  have hprod : ((f.aroots ℂ).map (fun b => ‖b‖)).prod = 1 := by
    have hlog := sum_log_eq_log_prod _ hfpos
    rw [Multiset.map_map] at hlog
    change ((f.aroots ℂ).map (fun b => Real.log ‖b‖)).sum = _ at hlog
    calc
      _ = Real.exp (Real.log (((f.aroots ℂ).map (fun b => ‖b‖)).prod)) :=
        (Real.exp_log (Multiset.prod_pos hfpos)).symm
      _ = 1 := by rw [← hlog, hlogF, Real.exp_zero]
  have hsplit : (f.map (algebraMap ℚ ℂ)).Splits := IsAlgClosed.splits _
  have hcoeff := congrArg (fun z : ℂ => ‖z‖)
    (hsplit.coeff_zero_eq_prod_roots_of_monic (hf.map (algebraMap ℚ ℂ)))
  simp only [coeff_map, map_ratCast, norm_mul, norm_pow, norm_neg, norm_one, one_pow, one_mul,
    Multiset.norm_prod, ← aroots_def, hprod] at hcoeff
  have habs : |(f.coeff 0 : ℝ)| = 1 := by
    change ‖(f.coeff 0 : ℂ)‖ = 1 at hcoeff
    simpa only [Complex.norm_ratCast] using hcoeff
  rcases eq_or_eq_neg_of_abs_eq habs with h | h
  · exact Or.inl (by exact_mod_cast h)
  · exact Or.inr (by exact_mod_cast h)

theorem row_nonvanishing {P : ℤ[X]} {r : Row} (hP : NonReciprocalUnit P) (hR : SmallHouse P)
    (hu : r.Admits (u P)) (cert : FactorCertificates r) : ∀ a ∈ rts P, r.AuxNonzero (beta P a) := by
  intro a ha q hq hzero
  obtain ⟨f, hprim, hlead, hfirr, hfz, hcase⟩ := cert.cover q hq _ hzero
  have hp := hP.admissible.monic
  have hpi := (hp.irreducible_iff_irreducible_map_fraction_map (K := ℚ)).mp hP.admissible.irred
  have hm := hP.one_le_firstIndex
  have hd : (0 : ℝ) < d P := by exact_mod_cast hP.admissible.natDegree_pos
  have heval {b : ℂ} (hb : AnalyticTools.Trace.evalAux f b = 0) : aeval b f = 0 := by
    simpa [AnalyticTools.Trace.evalAux, aeval_def, eval_map] using hb
  have hf : f.Monic := monic_of_primitive_integral_root hprim hlead hfirr
    ((isIntegral_intCast (sign P)).mul ((show IsIntegral ℤ a from ⟨P, hp, (mem_aroots.mp ha).2⟩).pow _))
    (heval hfz)
  have hfQ : aeval (beta P a) (f.map (algebraMap ℤ ℚ)) = 0 := by
    rw [aeval_map_algebraMap, heval hfz]
  have hdeg0 : 0 < f.natDegree := hf.natDegree_map (algebraMap ℤ ℚ) ▸ hfirr.natDegree_pos
  have nine (h : f.natDegree * m P < P.natDegree ∨
      ∃ b : ℂ, aeval b f = 0 ∧ (Real.exp (BoydClean.Below.C * r.upper) < ‖b‖ ∨ ‖b‖ = 1)) : False := by
    refine AnalyticTools.Trace.signed_eval_ne_zero_of_factor_cases hp hpi hP.toCircleFreeUnit.noCircle
      (sign_cases P) hm (R := Real.exp (BoydClean.Below.C * r.upper)) (fun b hb => ?_) (fun β hβ => ⟨f.map (algebraMap ℤ ℚ), hf.map _, hfirr,
        by rwa [aeval_map_algebraMap], ?_⟩) a ha (heval hfz)
    · calc ‖b‖ ^ m P ≤ rho P ^ m P := pow_le_pow_left₀ (norm_nonneg _) (hR b hb) _
        _ = Real.exp (BoydClean.Below.C * u P) := by rw [rho, ← Real.exp_nat_mul, u]; ring_nf
        _ ≤ _ := Real.exp_le_exp.mpr (mul_le_mul_of_nonneg_left hu.1.2 (by norm_num [BoydClean.Below.C, BoydNine.C]))
    · rcases h with h | ⟨b, hb, hb'⟩
      · exact Or.inl (by rwa [hf.natDegree_map])
      · exact Or.inr ⟨b, by rwa [aeval_map_algebraMap], hb'⟩
  have hdeg (h : (f.natDegree : ℝ) * u P < 1) : False := nine (Or.inl (by
    rw [u, ← mul_div_assoc, div_lt_one hd] at h
    exact_mod_cast h))
  have hc0 := signed_factor_coeff_zero hp hpi hP.unit (hf.map _) hfirr (sign_cases P) (m P) ha hfQ
  have hc0' : f.coeff 0 = 1 ∨ f.coeff 0 = -1 := by
    simp only [coeff_map, eq_intCast] at hc0; exact_mod_cast hc0
  have hmR : (0 : ℝ) < m P := by exact_mod_cast hm
  rcases hcase with (h | ⟨ho, h⟩) | (hn | hn) | he | ⟨b, hb, h⟩ | ⟨b, hb, h⟩
  · exact hdeg ((mul_le_mul_of_nonneg_left hu.1.2 (Nat.cast_nonneg _)).trans_lt (by exact_mod_cast h))
  · exact hdeg ((mul_lt_mul_of_pos_left (hu.2 ho) (by exact_mod_cast hdeg0)).trans_le
      (by exact_mod_cast h))
  · exact hn hf
  · exact hn (Int.isUnit_iff.mpr hc0')
  · have hz := mismatch_eq_zero_of_equal_traces hp hpi hP.unit (hf.map _) hfirr (sign_cases P) hm ha
      hfQ (equal_traces_of_coefficients hf hdeg0 (by rcases hc0' with h | h <;> rw [h] <;> norm_num) he)
    have h1 := firstIndex_le_abs_skewTrace hp hP.unit hP.notReciprocal
    rw [div_eq_zero_iff, or_iff_left hmR.ne'] at hz
    exact hmR.not_ge (by simpa [hz] using h1)
  · exact nine (Or.inr ⟨b, heval hb, Or.inl h⟩)
  · exact nine (Or.inr ⟨b, heval hb, Or.inr h⟩)

end
end BoydClean.Below
