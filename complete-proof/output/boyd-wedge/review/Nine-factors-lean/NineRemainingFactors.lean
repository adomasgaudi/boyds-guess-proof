import NineFactors
import NineSchur

namespace BoydClean.Nine

open Polynomial

private theorem int_map_rat_injective : Function.Injective (algebraMap ℤ ℚ) :=
  Int.cast_injective

/-- A degree-one complementary factor of a monic integer polynomial with
constant coefficient one forces an integer root at one or minus one. -/
private theorem linear_quotient_root {p : ℤ[X]} (hp : p.Monic) (h0 : p.coeff 0 = 1)
    {f q : ℚ[X]} (hf : f.Monic) (hq : q.Monic)
    (hprod : p.map (algebraMap ℤ ℚ) = f * q) (hdeg : q.natDegree = 1) :
    p.eval 1 = 0 ∨ p.eval (-1) = 0 := by
  have hfd : f ∣ p.map (algebraMap ℤ ℚ) := ⟨q, hprod⟩
  have hqd : q ∣ p.map (algebraMap ℤ ℚ) := ⟨f, hprod.trans (mul_comm _ _)⟩
  obtain ⟨fZ, hfZ⟩ := IsIntegrallyClosed.eq_map_mul_C_of_dvd ℚ hp hfd
  obtain ⟨qZ, hqZ⟩ := IsIntegrallyClosed.eq_map_mul_C_of_dvd ℚ hp hqd
  rw [hf.leadingCoeff, C_1, mul_one] at hfZ
  rw [hq.leadingCoeff, C_1, mul_one] at hqZ
  have hpZ : p = fZ * qZ := Polynomial.map_injective _ int_map_rat_injective (by
    rw [Polynomial.map_mul, hfZ, hqZ, hprod])
  have hq1 : qZ.natDegree = 1 := by
    rw [← natDegree_map_eq_of_injective int_map_rat_injective, hqZ, hdeg]
  have hqm : qZ.Monic := by
    change qZ.leadingCoeff = 1
    apply int_map_rat_injective
    rw [← leadingCoeff_map_of_injective int_map_rat_injective, hqZ, hq.leadingCoeff, map_one]
  have hlinear : qZ = X + C (qZ.coeff 0) := by
    conv_lhs => rw [eq_X_add_C_of_natDegree_le_one hq1.le]
    rw [← hq1, hqm.coeff_natDegree, C_1, one_mul]
  have hconst : qZ.coeff 0 * fZ.coeff 0 = 1 := by
    calc
      qZ.coeff 0 * fZ.coeff 0 = (fZ * qZ).coeff 0 := by
        simp only [coeff_zero_eq_eval_zero, eval_mul, mul_comm]
      _ = p.coeff 0 := by rw [← hpZ]
      _ = 1 := h0
  rcases Int.eq_one_or_neg_one_of_mul_eq_one hconst with he | he
  · right
    rw [hpZ, hlinear, he, eval_mul]
    simp
  · left
    rw [hpZ, hlinear, he, eval_mul]
    simp

private theorem large_factor_eq {p : ℤ[X]} (hp : p.Monic) (hd : p.natDegree ≤ 10)
    (hends : p.natDegree = 10 → p.coeff 0 = 1 ∧ p.eval 1 ≠ 0 ∧ p.eval (-1) ≠ 0)
    {f : ℚ[X]} (hf : f.Monic) (hfdeg : 9 ≤ f.natDegree)
    (hfd : f ∣ p.map (algebraMap ℤ ℚ)) : f = p.map (algebraMap ℤ ℚ) := by
  obtain ⟨q, hq⟩ := hfd
  have hqm : q.Monic := hf.of_mul_monic_left (hq ▸ hp.map _)
  have hsum : p.natDegree = f.natDegree + q.natDegree := by
    rw [← hp.natDegree_map (algebraMap ℤ ℚ), hq, natDegree_mul hf.ne_zero hqm.ne_zero]
  have hq0 : q.natDegree = 0 := by
    by_contra hn
    have hq1 : q.natDegree = 1 := by omega
    obtain ⟨h0, h1, hm1⟩ := hends (by omega)
    exact (linear_quotient_root hp h0 hf hqm hq hq1).elim h1 hm1
  simpa only [eq_one_of_monic_natDegree_zero hqm hq0, mul_one] using hq.symm

private def RootCertificate (p : ℤ[X]) : Prop :=
  ∀ b : ℂ, aeval b p = 0 →
    ∃ f : ℚ[X], f.Monic ∧ Irreducible f ∧ aeval b f = 0 ∧
      (f.natDegree < 9 ∨
        ∃ w : ℂ, aeval w f = 0 ∧ ((1049 / 1000 : ℝ) < ‖w‖ ∨ ‖w‖ = 1))

private theorem certificate_of_monic {p : ℤ[X]} (hp : p.Monic)
    (hlarge : ∀ f : ℚ[X], f.Monic → f ∣ p.map (algebraMap ℤ ℚ) → 9 ≤ f.natDegree →
      ∃ w : ℂ, aeval w f = 0 ∧ (1049 / 1000 : ℝ) < ‖w‖) : RootCertificate p := by
  intro b hb
  have hbq : aeval b (p.map (algebraMap ℤ ℚ)) = 0 := by
    simpa only [aeval_map_algebraMap] using hb
  have hint : IsIntegral ℚ b := ⟨_, hp.map _, hbq⟩
  have hf := minpoly.monic hint
  refine ⟨minpoly ℚ b, hf, minpoly.irreducible hint, minpoly.aeval _ _, ?_⟩
  by_cases hd : (minpoly ℚ b).natDegree < 9
  · exact Or.inl hd
  · obtain ⟨w, hw, hr⟩ := hlarge _ hf (minpoly.dvd ℚ b hbq) (by omega)
    exact Or.inr ⟨w, hw, Or.inl hr⟩

private theorem certificate_of_candidate {p : ℤ[X]} (hp : p.Monic) (hd : p.natDegree ≤ 10)
    (hends : p.natDegree = 10 → p.coeff 0 = 1 ∧ p.eval 1 ≠ 0 ∧ p.eval (-1) ≠ 0)
    (hroot : ∃ w : ℂ, aeval w p = 0 ∧ (1049 / 1000 : ℝ) < ‖w‖) :
    RootCertificate p := by
  apply certificate_of_monic hp
  intro f hf hfd hfdeg
  rw [large_factor_eq hp hd hends hf hfdeg hfd]
  simpa only [aeval_map_algebraMap] using hroot

private theorem certificate_of_small {p : ℤ[X]} (hp : p.Monic) (hd : p.natDegree < 9) :
    RootCertificate p := by
  apply certificate_of_monic hp
  intro f _ hfd hfdeg
  have hle := natDegree_le_of_dvd hfd (hp.map (algebraMap ℤ ℚ)).ne_zero
  rw [hp.natDegree_map (algebraMap ℤ ℚ)] at hle
  omega

private def row4 : List ℤ := [1, -1, 1, -1, 1, -1, 1, 0, 0, -1, 1]
private def row6 : List ℤ := [1, -1, 1, -1, 0, 1, 0, 0, -1, 1]
private def row7 : List ℤ := [1, -1, 0, 1, 0, -1, 1, 0, -1, 1]
private def row10Quotient : List ℤ := [1, -1, 1, -1, 1, 0, -1, 2, -2, 1]
private def row11 : List ℤ := [1, -1, 0, 1, -1, 0, 1, 0, -1, 1]

private theorem auxiliary_four : auxiliary 4 = Schur.poly row4 := by
  simp [auxiliary, auxiliaryCoeffs, row4, Schur.poly]
  ring

private theorem auxiliary_six : auxiliary 6 = Schur.poly row6 := by
  simp [auxiliary, auxiliaryCoeffs, row6, Schur.poly]
  ring

private theorem auxiliary_seven : auxiliary 7 = Schur.poly row7 := by
  simp [auxiliary, auxiliaryCoeffs, row7, Schur.poly]
  ring

private theorem auxiliary_ten : auxiliary 10 = (X + 1) * Schur.poly row10Quotient := by
  simp [auxiliary, auxiliaryCoeffs, row10Quotient, Schur.poly]
  ring

private theorem auxiliary_eleven : auxiliary 11 = Schur.poly row11 := by
  simp [auxiliary, auxiliaryCoeffs, row11, Schur.poly]
  ring

private theorem degree_nine_certificate {xs : List ℤ} (hlen : xs.length = 10)
    (hm : xs.getD (xs.length - 1) 0 = 1) {fuel : ℕ}
    (h : Schur.rejects fuel (Schur.scale xs) = true) : RootCertificate (Schur.poly xs) := by
  have hd := Schur.degree_poly (xs := xs) (hm.trans_ne (by decide))
  rw [hlen] at hd
  exact certificate_of_candidate (Schur.monic_poly hm) (by omega)
    (by omega) (Schur.outside_of_rejects h)

private theorem certificate_four : RootCertificate (auxiliary 4) := by
  rw [auxiliary_four]
  have hd := Schur.degree_poly (xs := row4) (by decide)
  refine certificate_of_candidate (Schur.monic_poly (by decide)) hd.le (fun _ => ?_)
    (Schur.outside_of_rejects (fuel := 3) (by decide +kernel))
  refine ⟨?_, ?_, ?_⟩
  · simp [Schur.poly, row4]
  · norm_num [Schur.poly, row4]
  · norm_num [Schur.poly, row4]

private theorem certificate_ten : RootCertificate (auxiliary 10) := by
  have hl : RootCertificate (X + 1) :=
    certificate_of_small (monic_X_add_C 1) (by simp)
  have hr : RootCertificate (Schur.poly row10Quotient) :=
    degree_nine_certificate rfl (by decide) (fuel := 3) (by decide +kernel)
  intro b hb
  rw [auxiliary_ten, map_mul, mul_eq_zero] at hb
  exact hb.elim (hl b) (hr b)

/-- The five auxiliary factor certificates left open in the staged proof. -/
theorem remainingFactorCertificates : RemainingFactorCertificates := by
  intro j hj
  simp [remainingHighDegree] at hj
  rcases hj with rfl | rfl | rfl | rfl | rfl
  · exact certificate_four
  · rw [FactorCertificate, auxiliary_six]
    exact degree_nine_certificate rfl (by decide) (fuel := 3) (by decide +kernel)
  · rw [FactorCertificate, auxiliary_seven]
    exact degree_nine_certificate rfl (by decide) (fuel := 5) (by decide +kernel)
  · exact certificate_ten
  · rw [FactorCertificate, auxiliary_eleven]
    exact degree_nine_certificate rfl (by decide) (fuel := 5) (by decide +kernel)

/-- The strict house bound with the auxiliary factor hypotheses discharged. -/
theorem house_pow_gt_of_nine_of_log_caps {P : ℤ[X]} (hP : NonReciprocalUnit P)
    (hd : 9 * kIn P ≤ P.natDegree) (circles : LogCircleCertificates) :
    plastic ^ ((3 : ℝ) / 2) < Real.exp BoydNine.C ∧ Real.exp BoydNine.C < house P ^ P.natDegree :=
  house_pow_gt_of_nine hP hd circles remainingFactorCertificates

end BoydClean.Nine

#print axioms BoydClean.Nine.Schur.outside_of_rejects
#print axioms BoydClean.Nine.remainingFactorCertificates
#print axioms BoydClean.Nine.house_pow_gt_of_nine_of_log_caps
