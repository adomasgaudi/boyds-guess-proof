import Mathlib.RingTheory.Polynomial.GaussLemma
import AnalyticTools.MahlerMeasure.TraceExclusion
import Boyd.Nine.Row
import AnalyticTools.CertifiedArithmetic.SchurCohnTest

open AnalyticTools CertCheck AnalyticTools.Trace

namespace BoydClean.NineTrace

open Polynomial

theorem signed_eval_ne_zero_of_nine_factor_certificate {P Q : ℤ[X]} (hp : P.Monic)
    (hpi : Irreducible (P.map (algebraMap ℤ ℚ))) (hc : NoCircleRoot P)
    {η : ℤ} (hη : η = 1 ∨ η = -1) {m : ℕ} (hm : 0 < m)
    (hd : 9 * m ≤ P.natDegree) {R : ℝ} (hr : ∀ a ∈ rts P, ‖a‖ ^ m ≤ R)
    (hcases : ∀ β : ℂ, aeval β Q = 0 →
      ∃ f : ℚ[X], f.Monic ∧ Irreducible f ∧ aeval β f = 0 ∧
        (f.natDegree < 9 ∨ ∃ b : ℂ, aeval b f = 0 ∧ (R < ‖b‖ ∨ ‖b‖ = 1))) :
    ∀ a ∈ rts P, aeval ((η : ℂ) * a ^ m) Q ≠ 0 := by
  intro a ha hQ
  obtain ⟨f, hfm, hfi, hfa, hcase⟩ := hcases _ hQ
  have haP : aeval a (P.map (algebraMap ℤ ℚ)) = 0 := by
    rw [aeval_map_algebraMap]; exact (mem_aroots.mp ha).2
  have hfa' : aeval ((algebraMap ℚ ℂ (η : ℚ)) * a ^ m) f = 0 := by simpa [map_intCast] using hfa
  rcases hcase with hsmall | ⟨b, hb, hbad⟩
  · have h := degree_le_mul_of_signed_root hpi hfm.ne_zero (by rcases hη with rfl | rfl <;> norm_num) hm
      haP hfa'
    rw [hp.natDegree_map] at h
    nlinarith
  obtain ⟨a', ha'P, ha'b⟩ := signed_conjugate_lifts (hp.map _) hfm hfi (η : ℚ) m haP hfa' hb
  rw [aeval_map_algebraMap] at ha'P
  have ha' : a' ∈ rts P := mem_aroots.mpr ⟨hp.ne_zero, ha'P⟩
  have hb_norm : ‖b‖ = ‖a'‖ ^ m := by
    rw [← ha'b, map_intCast]; rcases hη with rfl | rfl <;> simp [norm_pow]
  rcases hbad with hlarge | hone
  · exact (hr a' ha').not_gt (hb_norm ▸ hlarge)
  · exact hc a' ha' ((pow_eq_one_iff_of_nonneg (norm_nonneg _) hm.ne').mp (hb_norm.symm.trans hone))

end BoydClean.NineTrace

namespace BoydClean.Nine

open Polynomial

private theorem C_pos : 0 < BoydNine.C := by norm_num [BoydNine.C]

theorem exceptions_of_factors (factors : FactorCertificates) : ExceptionCertificates := by
  intro P hP hd hroot r η hη j hj a ha
  have hdR : 0 < (P.natDegree : ℝ) := by exact_mod_cast hP.admissible.natDegree_pos
  have hr (b : ℂ) (hb : b ∈ rts P) : ‖b‖ ^ firstIndex P ≤ (1049 / 1000 : ℝ) := by
    have h := Real.exp_bound' (x := BoydNine.C / 9) (by positivity [C_pos])
      (by norm_num [BoydNine.C]) (n := 3) (by decide)
    norm_num [Finset.sum_range_succ, Nat.factorial, BoydNine.C] at h
    calc _ ≤ Real.exp (BoydNine.C / P.natDegree) ^ firstIndex P :=
          pow_le_pow_left₀ (norm_nonneg _) (hroot b hb) _
      _ ≤ Real.exp (BoydNine.C / 9) := by
          rw [← Real.exp_nat_mul, Real.exp_le_exp, mul_div_assoc', div_le_div_iff₀ hdR (by norm_num)]
          have : (9 : ℝ) * firstIndex P ≤ P.natDegree := by exact_mod_cast hd
          nlinarith [C_pos]
      _ ≤ _ := by norm_num [BoydNine.C] at h ⊢; linarith
  simpa only [AnalyticTools.Trace.evalAux, eval_map, ← aeval_def] using
    NineTrace.signed_eval_ne_zero_of_nine_factor_certificate hP.admissible.monic
      ((hP.admissible.monic.irreducible_iff_irreducible_map_fraction_map (K := ℚ)).mp
        hP.admissible.irred) hP.toCircleFreeUnit.noCircle hη hP.one_le_firstIndex hd hr
      (factors r j hj) a ha

private theorem poly_append (xs : List ℤ) (a : ℤ) :
    Schur.poly (xs ++ [a]) = Schur.poly xs + C a * X ^ xs.length := by
  induction xs with
  | nil => simp [Schur.poly]
  | cons b xs ih => simp only [List.cons_append, Schur.poly, ih, List.length_cons]; ring

private theorem auxiliary_eq (j : ℕ) : auxiliary j = Schur.poly (auxiliaryCoeffs j).reverse := by
  suffices ∀ (l : List ℤ) (q : ℤ[X]), l.foldl (fun p a => p * X + C a) q =
      q * X ^ l.length + Schur.poly l.reverse by rw [auxiliary]; simpa [Schur.poly] using this _ 0
  intro l
  induction l with
  | nil => simp [Schur.poly]
  | cons a l ih => intro q; simp only [List.foldl_cons, ih, List.reverse_cons, poly_append,
      List.length_reverse, List.length_cons]; ring

private def RootCertificate (p : ℤ[X]) : Prop :=
  ∀ b : ℂ, aeval b p = 0 → ∃ f : ℚ[X], f.Monic ∧ Irreducible f ∧ aeval b f = 0 ∧
    (f.natDegree < 9 ∨ ∃ w : ℂ, aeval w f = 0 ∧ ((1049 / 1000 : ℝ) < ‖w‖ ∨ ‖w‖ = 1))

private theorem certificate_of_monic {p : ℤ[X]} (hp : p.Monic)
    (hlarge : ∀ f : ℚ[X], f.Monic → f ∣ p.map (algebraMap ℤ ℚ) → 9 ≤ f.natDegree →
      ∃ w : ℂ, aeval w f = 0 ∧ (1049 / 1000 : ℝ) < ‖w‖) : RootCertificate p := by
  intro b hb
  have hbq : aeval b (p.map (algebraMap ℤ ℚ)) = 0 := by simpa only [aeval_map_algebraMap] using hb
  have hint : IsIntegral ℚ b := ⟨_, hp.map _, hbq⟩
  refine ⟨_, minpoly.monic hint, minpoly.irreducible hint, minpoly.aeval _ _, ?_⟩
  by_cases hd : (minpoly ℚ b).natDegree < 9
  · exact Or.inl hd
  obtain ⟨w, hw, hr⟩ := hlarge _ (minpoly.monic hint) (minpoly.dvd ℚ b hbq) (by omega)
  exact Or.inr ⟨w, hw, Or.inl hr⟩

private theorem certificate_of_small {p : ℤ[X]} (hp : p.Monic) (hd : p.natDegree < 9) :
    RootCertificate p :=
  certificate_of_monic hp fun f _ hfd hf => by
    have := natDegree_le_of_dvd hfd (hp.map (algebraMap ℤ ℚ)).ne_zero
    rw [hp.natDegree_map] at this; omega

private theorem certificate_of_list {xs : List ℤ} (hm : xs.getD (xs.length - 1) 0 = 1)
    (hd : xs.length < 10) : RootCertificate (Schur.poly xs) :=
  certificate_of_small (Schur.monic_poly hm) (by rw [Schur.degree_poly (hm.trans_ne one_ne_zero)]; omega)

theorem factors_of_high (high : HighFactorCertificates) : FactorCertificates := by
  intro r j hj
  obtain ⟨hlo, hhi⟩ := active_bounds hj
  have : ((auxiliaryCoeffs j).reverse.getD ((auxiliaryCoeffs j).reverse.length - 1) 0 = 1 ∧
      (auxiliaryCoeffs j).reverse.length < 10) ∨ j ∈ highDegree := by
    interval_cases j <;> decide
  rcases this with ⟨hm, hd⟩ | hh
  · rw [FactorCertificate, auxiliary_eq]; exact certificate_of_list hm hd
  · exact high j hh

private theorem large_factor_eq {p : ℤ[X]} (hp : p.Monic) (hd : p.natDegree ≤ 10)
    (hends : p.natDegree = 10 → p.coeff 0 = 1 ∧ p.eval 1 ≠ 0 ∧ p.eval (-1) ≠ 0)
    {f : ℚ[X]} (hf : f.Monic) (hfdeg : 9 ≤ f.natDegree)
    (hfd : f ∣ p.map (algebraMap ℤ ℚ)) : f = p.map (algebraMap ℤ ℚ) := by
  obtain ⟨q, hq⟩ := hfd
  have hqm : q.Monic := hf.of_mul_monic_left (hq ▸ hp.map _)
  have hsum : p.natDegree = f.natDegree + q.natDegree := by
    rw [← hp.natDegree_map (algebraMap ℤ ℚ), hq, natDegree_mul hf.ne_zero hqm.ne_zero]
  suffices q.natDegree = 0 by simpa [eq_one_of_monic_natDegree_zero hqm this] using hq.symm
  by_contra hn
  obtain ⟨h0, h1, hm1⟩ := hends (by omega)
  have inj : Function.Injective (algebraMap ℤ ℚ) := Int.cast_injective
  obtain ⟨fZ, hfZ⟩ := IsIntegrallyClosed.eq_map_mul_C_of_dvd ℚ hp ⟨q, hq⟩
  obtain ⟨qZ, hqZ⟩ := IsIntegrallyClosed.eq_map_mul_C_of_dvd ℚ hp ⟨f, hq.trans (mul_comm _ _)⟩
  rw [hf.leadingCoeff, C_1, mul_one] at hfZ
  rw [hqm.leadingCoeff, C_1, mul_one] at hqZ
  have hpZ : p = fZ * qZ := map_injective _ inj (by rw [Polynomial.map_mul, hfZ, hqZ, hq])
  have hq1 : qZ.natDegree = 1 := by rw [← natDegree_map_eq_of_injective inj, hqZ]; omega
  have hqZm : qZ.Monic := by
    apply inj; rw [← leadingCoeff_map_of_injective inj, hqZ, hqm.leadingCoeff, map_one]
  have hlin : qZ = X + C (qZ.coeff 0) := by
    conv_lhs => rw [eq_X_add_C_of_natDegree_le_one hq1.le, ← hq1, hqZm.coeff_natDegree, C_1, one_mul]
  have hc : qZ.coeff 0 * fZ.coeff 0 = 1 := by
    rw [← h0, hpZ, mul_comm fZ]; simp [coeff_zero_eq_eval_zero]
  rcases Int.eq_one_or_neg_one_of_mul_eq_one hc with he | he <;>
    [exact hm1 (by rw [hpZ, hlin, he]; simp); exact h1 (by rw [hpZ, hlin, he]; simp)]

private theorem certificate_of_rejects {xs : List ℤ} (hm : xs.getD (xs.length - 1) 0 = 1)
    (hd : xs.length ≤ 11) (hends : xs.length = 11 →
      (Schur.poly xs).coeff 0 = 1 ∧ (Schur.poly xs).eval 1 ≠ 0 ∧ (Schur.poly xs).eval (-1) ≠ 0)
    {fuel : ℕ} (h : Schur.rejects fuel (Schur.scale xs) = true) : RootCertificate (Schur.poly xs) := by
  have hdeg := Schur.degree_poly (xs := xs) (hm.trans_ne one_ne_zero)
  refine certificate_of_monic (Schur.monic_poly hm) fun f hf hfd h9 => ?_
  rw [large_factor_eq (Schur.monic_poly hm) (by omega) (fun h => hends (by omega)) hf h9 hfd]
  simpa only [aeval_map_algebraMap] using Schur.outside_of_rejects h

theorem remainingFactorCertificates : RemainingFactorCertificates := by
  intro j hj
  simp only [remainingHighDegree, Finset.mem_insert, Finset.mem_singleton] at hj
  rcases hj with rfl | rfl | rfl | rfl | rfl
  · rw [FactorCertificate, auxiliary_eq,
      show (auxiliaryCoeffs 4).reverse = [1, -1, 1, -1, 1, -1, 1, 0, 0, -1, 1] from rfl]
    exact certificate_of_rejects (by decide) (by decide) (fun _ => ⟨by simp [Schur.poly],
      by norm_num [Schur.poly], by norm_num [Schur.poly]⟩) (fuel := 3) (by decide +kernel)
  · rw [FactorCertificate, auxiliary_eq]
    exact certificate_of_rejects (by decide) (by decide) (fun h => absurd h (by decide)) (fuel := 3)
      (by decide +kernel)
  · rw [FactorCertificate, auxiliary_eq]
    exact certificate_of_rejects (by decide) (by decide) (fun h => absurd h (by decide)) (fuel := 5)
      (by decide +kernel)
  · intro b hb
    rw [show auxiliary 10 = Schur.poly [1, 1] * Schur.poly [1, -1, 1, -1, 1, 0, -1, 2, -2, 1] by
      simp [auxiliary, auxiliaryCoeffs, Schur.poly]; ring, map_mul, mul_eq_zero] at hb
    exact hb.elim (certificate_of_list (by decide) (by decide) b) (certificate_of_rejects
      (by decide) (by decide) (fun h => absurd h (by decide)) (fuel := 3) (by decide +kernel) b)
  · rw [FactorCertificate, auxiliary_eq]
    exact certificate_of_rejects (by decide) (by decide) (fun h => absurd h (by decide)) (fuel := 5)
      (by decide +kernel)

theorem high_factors_of_remaining (rest : RemainingFactorCertificates) : HighFactorCertificates := by
  intro j hj
  by_cases h : j ∈ remainingHighDegree
  · exact rest j h
  simp only [highDegree, Finset.mem_insert, Finset.mem_singleton] at hj
  rcases hj with rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> simp [remainingHighDegree] at h
  · intro b hb
    rw [show auxiliary 5 = Schur.poly [1, 0, -1, 0, 1] * Schur.poly [1, -1, 1, -1, 1, -1, 1] by
      simp [auxiliary, auxiliaryCoeffs, Schur.poly]; ring, map_mul, mul_eq_zero] at hb
    exact hb.elim (certificate_of_list (by decide) (by decide) b)
      (certificate_of_list (by decide) (by decide) b)
  · intro b hb
    have hm : (auxiliary 15).Monic := by rw [auxiliary_eq]; exact Schur.monic_poly (by decide)
    have hint : IsIntegral ℚ b :=
      ⟨_, hm.map (algebraMap ℤ ℚ), by rw [← aeval_def, aeval_map_algebraMap]; exact hb⟩
    refine ⟨_, minpoly.monic hint, minpoly.irreducible hint, minpoly.aeval _ _,
      Or.inr ⟨b, minpoly.aeval _ _, Or.inr ?_⟩⟩
    have := congrArg (aeval b) (show (X ^ 11 - 1) * (X + 1) * auxiliary 15 = (X ^ 22 - 1 : ℤ[X]) by
      simp [auxiliary, auxiliaryCoeffs]; ring)
    simp only [map_mul, hb, mul_zero, map_sub, map_pow, aeval_X, map_one] at this
    exact (pow_eq_one_iff_of_nonneg (norm_nonneg _) (by decide : 22 ≠ 0)).mp
      (by rw [← norm_pow, sub_eq_zero.mp this.symm, norm_one])

end BoydClean.Nine
