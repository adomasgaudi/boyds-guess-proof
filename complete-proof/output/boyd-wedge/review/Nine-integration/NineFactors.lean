import Mathlib.RingTheory.Polynomial.GaussLemma
import NineTraceExclusion
import NineRow

namespace BoydClean.Nine

open Polynomial

private theorem C_pos : 0 < BoydNine.C := by norm_num [BoydNine.C]

/-- The common rational cutoff for the auxiliary conjugate witnesses. -/
theorem auxiliary_radius_lt : Real.exp (BoydNine.C / 9) < (1049 / 1000 : ℝ) := by
  have h := Real.exp_bound' (x := BoydNine.C / 9) (by positivity [C_pos])
    (by norm_num [BoydNine.C]) (n := 3) (by decide)
  simp [Finset.sum_range_succ, Nat.factorial] at h
  norm_num [BoydNine.C] at h ⊢
  linarith

theorem exceptions_of_factors (factors : FactorCertificates) : ExceptionCertificates := by
  intro P hP hd hroot r η hη j hj a ha
  have hm := hP.one_le_firstIndex
  have hdp := hP.admissible.natDegree_pos
  have hdR : 0 < (P.natDegree : ℝ) := by exact_mod_cast hdp
  have hu : (firstIndex P : ℝ) / P.natDegree ≤ 1 / 9 := by
    have hd' : (9 : ℝ) * (firstIndex P : ℝ) ≤ P.natDegree := by exact_mod_cast hd
    apply (div_le_iff₀ hdR).mpr
    linarith
  have hr (b : ℂ) (hb : b ∈ rts P) :
      ‖b‖ ^ firstIndex P ≤ (1049 / 1000 : ℝ) := calc
    _ ≤ (Real.exp (BoydNine.C / P.natDegree)) ^ firstIndex P :=
      pow_le_pow_left₀ (norm_nonneg _) (hroot b hb) _
    _ = Real.exp (BoydNine.C * ((firstIndex P : ℝ) / P.natDegree)) := by
      rw [← Real.exp_nat_mul]
      congr 1
      ring
    _ ≤ Real.exp (BoydNine.C / 9) := by
      apply Real.exp_le_exp.mpr
      calc
        _ ≤ BoydNine.C * (1 / 9) := mul_le_mul_of_nonneg_left hu C_pos.le
        _ = _ := by ring
    _ ≤ _ := auxiliary_radius_lt.le
  have hpi : Irreducible (P.map (algebraMap ℤ ℚ)) :=
    (hP.admissible.monic.irreducible_iff_irreducible_map_fraction_map (K := ℚ)).mp
      hP.admissible.irred
  simpa only [NineTrace.evalAux, eval_map, ← aeval_def] using
    NineTrace.signed_eval_ne_zero_of_nine_factor_certificate hP.admissible.monic hpi
      hP.toCircleFreeUnit.noCircle hη hm hd hr (factors r j hj) a ha

private theorem horner_data (coefficients : List ℤ) (p : ℤ[X]) (hp : p.Monic) :
    let result := coefficients.foldl (fun g a => g * X + C a) p
    result.Monic ∧ result.natDegree = p.natDegree + coefficients.length := by
  induction coefficients generalizing p with
  | nil => simp [hp]
  | cons a rest ih =>
    have hdeg : (C a).degree < (p * X).degree :=
      degree_C_le.trans_lt ((zero_le_degree_iff.mpr hp.ne_zero).trans_lt
        (degree_lt_degree_mul_X hp.ne_zero))
    have hmonic : (p * X + C a).Monic := by
      unfold Monic
      rw [leadingCoeff_add_of_degree_lt' hdeg]
      exact (hp.mul monic_X).leadingCoeff
    obtain ⟨hm, he⟩ := ih (p * X + C a) hmonic
    refine ⟨hm, ?_⟩
    simp only [List.foldl_cons, List.length_cons]
    rw [he, natDegree_add_eq_left_of_degree_lt hdeg, natDegree_mul_X hp.ne_zero]
    omega

private theorem minpoly_data {p : ℤ[X]} (hp : p.Monic) {b : ℂ} (hb : aeval b p = 0) :
    (minpoly ℚ b).Monic ∧ Irreducible (minpoly ℚ b) ∧
      aeval b (minpoly ℚ b) = 0 ∧ (minpoly ℚ b).natDegree ≤ p.natDegree := by
  let f := p.map (algebraMap ℤ ℚ)
  have hm : f.Monic := hp.map _
  have hf : aeval b f = 0 := by
    simpa only [f, aeval_map_algebraMap] using hb
  have hint : IsIntegral ℚ b := ⟨f, hm, hf⟩
  have hdeg := natDegree_le_of_dvd (minpoly.dvd ℚ b hf) hm.ne_zero
  exact ⟨minpoly.monic hint, minpoly.irreducible hint, minpoly.aeval _ _,
    hdeg.trans_eq (hp.natDegree_map (algebraMap ℤ ℚ))⟩

theorem factors_of_high (high : HighFactorCertificates) : FactorCertificates := by
  intro r j hj
  obtain ⟨hlo, hhi⟩ := active_bounds hj
  have htable : (auxiliaryCoeffs j).head? = some 1 ∧
      ((auxiliaryCoeffs j).length ≤ 9 ∨ j ∈ highDegree) := by
    interval_cases j <;> decide
  obtain ⟨hhead, hdegree | hhigh⟩ := htable
  · intro b hb
    have hdata : (auxiliary j).Monic ∧ (auxiliary j).natDegree < 9 := by
      cases hlist : auxiliaryCoeffs j with
      | nil => simp [hlist] at hhead
      | cons a rest =>
        simp only [hlist, List.head?_cons, Option.some.injEq] at hhead
        subst a
        have hrest := horner_data rest 1 monic_one
        simp only [hlist, List.length_cons] at hdegree
        have hm : (auxiliary j).Monic ∧ (auxiliary j).natDegree = rest.length := by
          simpa [auxiliary, hlist] using hrest
        exact ⟨hm.1, by omega⟩
    obtain ⟨hm, hi, he, hdeg⟩ := minpoly_data hdata.1 hb
    exact ⟨minpoly ℚ b, hm, hi, he,
      Or.inl (hdeg.trans_lt hdata.2)⟩
  · exact high j hhigh

private theorem factor_five : FactorCertificate 5 := by
  intro b hb
  let left : ℤ[X] := ([0, -1, 0, 1] : List ℤ).foldl (fun g a => g * X + C a) 1
  let right : ℤ[X] := ([-1, 1, -1, 1, -1, 1] : List ℤ).foldl (fun g a => g * X + C a) 1
  have hl := horner_data ([0, -1, 0, 1] : List ℤ) 1 monic_one
  have hr := horner_data ([-1, 1, -1, 1, -1, 1] : List ℤ) 1 monic_one
  have hproduct : auxiliary 5 = left * right := by
    simp [auxiliary, auxiliaryCoeffs, left, right, List.foldl_cons]
    ring
  rw [hproduct, map_mul, mul_eq_zero] at hb
  have small {p : ℤ[X]} (hm : p.Monic) (hd : p.natDegree < 9) (he : aeval b p = 0) :
      ∃ f : ℚ[X], f.Monic ∧ Irreducible f ∧ aeval b f = 0 ∧
        (f.natDegree < 9 ∨
          ∃ w : ℂ, aeval w f = 0 ∧ ((1049 / 1000 : ℝ) < ‖w‖ ∨ ‖w‖ = 1)) := by
    obtain ⟨hfm, hfi, hf, hfd⟩ := minpoly_data hm he
    exact ⟨minpoly ℚ b, hfm, hfi, hf, Or.inl (hfd.trans_lt hd)⟩
  rcases hb with hlb | hrb
  · apply small hl.1 _ hlb
    change left.natDegree < 9
    rw [show left.natDegree = _ from hl.2]
    simp
  · apply small hr.1 _ hrb
    change right.natDegree < 9
    rw [show right.natDegree = _ from hr.2]
    simp

private theorem factor_fifteen : FactorCertificate 15 := by
  intro b hb
  have hm : (auxiliary 15).Monic := by
    have h := (horner_data (auxiliaryCoeffs 15).tail 1 monic_one).1
    simpa [auxiliary, auxiliaryCoeffs, List.foldl_cons] using h
  have hdvd : ((X ^ 11 - 1) * (X + 1)) * auxiliary 15 = X ^ 22 - 1 := by
    simp [auxiliary, auxiliaryCoeffs, List.foldl_cons]
    ring
  have hpow : b ^ 22 = 1 := by
    have he := congrArg (aeval b) hdvd
    simp only [map_mul, map_sub, map_add, map_pow, aeval_X, map_one, hb, mul_zero] at he
    exact sub_eq_zero.mp he.symm
  have hnorm : ‖b‖ = 1 := by
    have he : ‖b‖ ^ 22 = 1 := by rw [← norm_pow, hpow, norm_one]
    exact (pow_eq_one_iff_of_nonneg (norm_nonneg _) (by decide : (22 : ℕ) ≠ 0)).mp he
  obtain ⟨hfm, hfi, hf, _⟩ := minpoly_data hm hb
  exact ⟨minpoly ℚ b, hfm, hfi, hf, Or.inr ⟨b, hf, Or.inr hnorm⟩⟩

theorem high_factors_of_remaining (rest : RemainingFactorCertificates) : HighFactorCertificates := by
  intro j hj
  by_cases h5 : j = 5
  · simpa [h5] using factor_five
  by_cases h15 : j = 15
  · simpa [h15] using factor_fifteen
  apply rest
  simp [highDegree] at hj
  simp [remainingHighDegree]
  omega

/-- Staged nine-to-one Boyd row. Its parameters are the eight circle caps and
the auxiliary factor certificates for the seven high-degree polynomials. -/
theorem row_nine_degree_of_factors {P : ℤ[X]} (hP : Admissible P)
    (hn : ¬ Reciprocal P) (hd : 9 * kIn P ≤ P.natDegree)
    (circles : CircleCertificates) (factors : HighFactorCertificates) : BoydIneq plastic P :=
  row_nine_degree_of_certificates hP hn hd circles (exceptions_of_factors (factors_of_high factors))

/-- Strict house inequality in the unit case, including the boundary d = 9k. -/
theorem house_pow_gt_of_nine {P : ℤ[X]} (hP : NonReciprocalUnit P)
    (hd : 9 * kIn P ≤ P.natDegree) (circles : LogCircleCertificates)
    (factors : RemainingFactorCertificates) :
    plastic ^ ((3 : ℝ) / 2) < Real.exp BoydNine.C ∧ Real.exp BoydNine.C < house P ^ P.natDegree := by
  have hindex := (Nat.mul_le_mul_left 9 (index_bound hP).1).trans hd
  obtain ⟨a, ha, hr⟩ :=
    row_nine_index_of_certificates hP hindex (circles_of_log_caps circles)
      (exceptions_of_factors (factors_of_high (high_factors_of_remaining factors)))
  exact ⟨plastic_threshold_lt, hr.trans_le (pow_le_pow_left₀ (norm_nonneg _) (norm_le_house ha) _)⟩

end BoydClean.Nine

#print axioms BoydClean.Nine.auxiliary_radius_lt
#print axioms BoydClean.Nine.exceptions_of_factors
#print axioms BoydClean.Nine.factors_of_high
#print axioms BoydClean.Nine.high_factors_of_remaining
#print axioms BoydClean.Nine.row_nine_degree_of_factors
#print axioms BoydClean.Nine.house_pow_gt_of_nine
