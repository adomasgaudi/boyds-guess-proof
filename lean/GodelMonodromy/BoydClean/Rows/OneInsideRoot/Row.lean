import GodelMonodromy.BoydClean.Rows.OneInsideRoot.Reflection
import GodelMonodromy.BoydClean.Reduction.SchurTriple
import GodelMonodromy.BoydClean.Reduction.LemmaS0
import GodelMonodromy.BoydClean.Basic.Reverse

namespace BoydClean

open scoped Polynomial
open PowerSeries

noncomputable section

def DufresnoyPisotDepthBound : Prop :=
  ∀ (f : ℤ⟦X⟧) (c : ℝ) (g : ℝ⟦X⟧), coeff 0 f = 1 → 40 / 61 < c → c < 1 →
    g * (1 - C c * X) = toReal f * (C c - X) → IsSchur g → ¬ ∀ i ≤ 7, schurParam g i ^ 2 < 1

theorem insidePoly_eq_of_kIn_eq_one {P : ℤ[X]} (hk : kIn P = 1) :
    insidePoly P = Polynomial.X - Polynomial.C (-(insidePoly P).coeff 0) := by
  rw [Polynomial.C_neg, sub_neg_eq_add]
  exact (insidePoly_monic P).eq_X_add_C (by rw [natDegree_insidePoly, hk])

theorem blaschkeIn_mul_of_kIn_eq_one {P : ℤ[X]} (hk : kIn P = 1) :
    blaschkeIn P * (1 + C ((insidePoly P).coeff 0) * X) =
      C (Real.sign ((insidePoly P).coeff 0)) * (X + C ((insidePoly P).coeff 0)) := by
  set a := (insidePoly P).coeff 0
  have hu := insidePoly_eq_of_kIn_eq_one hk
  have hrev : ((insidePoly P).reverse : ℝ⟦X⟧) = 1 + C a * X := by
    rw [hu, reverse_X_sub_C]
    simp
    rfl
  have hcoe : ((insidePoly P : ℝ[X]) : ℝ⟦X⟧) = X + C a := by
    rw [hu]
    simp
    rfl
  rw [blaschkeIn, signedBlaschke, mul_assoc, ← hrev, blaschke_mul_reverse
      (insidePoly_monic P).ne_zero, hcoe]

theorem toReal_reflectZ (E : ℤ⟦X⟧) :
    toReal (rescale (-1 : ℤ) E) = reflectZ (toReal E) := by
  ext n
  rw [coeff_toReal, coeff_reflectZ, coeff_toReal, coeff_rescale]
  push_cast
  ring

theorem exists_depth_quotient {P : ℤ[X]} (hP : NonReciprocalUnit P) (hk : kIn P = 1) :
    ∃ (f : ℤ⟦X⟧) (g : ℝ⟦X⟧), coeff 0 f = 1 ∧ IsSchur g ∧
      g * (1 - C (Real.exp (-logMahler P)) * X) = toReal f * (C (Real.exp (-logMahler P)) - X) ∧
      ∀ i, schurParam g i ^ 2 = schurParamOut P i ^ 2 := by
  have hC := hP.toCircleFreeUnit
  set c := Real.exp (-logMahler P)
  have hrel := blaschkeIn_mul_of_kIn_eq_one hk
  obtain ⟨a, ha⟩ : ∃ a, (insidePoly P).coeff 0 = a := ⟨_, rfl⟩
  have ha0 : a ≠ 0 := ha ▸ coeff_zero_insidePoly_ne_zero hC
  have habs : |a| = c := ha ▸ abs_coeff_zero_insidePoly hC
  rw [ha] at hrel
  set E := invOfUnit (recipRatio P) 1
  have hE0 : coeff 0 E = 1 := by
    rw [coeff_zero_eq_constantCoeff_apply, constantCoeff_invOfUnit]; simp
  have hout : blaschkeOut P = toReal E * blaschkeIn P :=
    (schurTriple_of_unit hC).swap.eq_mul
  have hsa := sign_mul_self_of_ne_zero ha0
  rcases sign_eq_one_or_neg_one ha0 with hs | hs
  · refine ⟨rescale (-1 : ℤ) E, reflectZ (blaschkeOut P), by rw [coeff_rescale]; simp [hE0],
      isSchur_reflectZ (isSchur_blaschkeOut P), ?_, fun i => sq_schurParam_reflectZ _ i⟩
    rw [toReal_reflectZ, hout, map_mul, mul_assoc]
    congr 1
    have e := congrArg reflectZ hrel
    rw [hs, show a = c by rw [hs, one_mul, habs] at hsa; exact hsa] at e
    simp only [map_mul, map_add, map_one, reflectZ_X, reflectZ_C] at e
    linear_combination e
  · refine ⟨E, blaschkeOut P, hE0, isSchur_blaschkeOut P, ?_, fun i => rfl⟩
    rw [hout, mul_assoc]
    congr 1
    rw [hs, show a = -c by rw [hs, habs] at hsa; linarith] at hrel
    simp only [map_neg, map_one] at hrel
    linear_combination hrel

theorem row_one_inside (hDP : DufresnoyPisotDepthBound) {P : ℤ[X]} (hP : NonReciprocalUnit P)
    (hk : kIn P = 1) (hd : 9 ≤ P.natDegree) : BoydIneq plastic P := by
  have hC := hP.toCircleFreeUnit
  rw [boydIneq_iff_house hP.admissible]
  by_contra hB
  push Not at hB
  have h1 := one_le_house hP.admissible
  have hx := logMahler_le_mul_log_house hP.admissible
  rw [hk, Nat.cast_one, show ((P.natDegree : ℝ) - 1) = ((P.natDegree - 1 : ℕ) : ℝ) by
    rw [Nat.cast_sub (by omega)]; simp] at hx
  have hM : Real.exp (logMahler P) < 61 / 40 :=
    calc Real.exp (logMahler P) ≤ Real.exp (((P.natDegree - 1 : ℕ) : ℝ) * Real.log (house P)) :=
          Real.exp_le_exp.mpr hx
      _ = house P ^ (P.natDegree - 1) := by rw [Real.exp_nat_mul, Real.exp_log (by linarith)]
      _ ≤ house P ^ P.natDegree := pow_le_pow_right₀ h1 (Nat.sub_le _ _)
      _ < plastic ^ ((3 : ℝ) / 2) := hB
      _ < 61 / 40 := plastic_rpow_three_halves_lt
  have hcl : 40 / 61 < Real.exp (-logMahler P) := by
    rw [Real.exp_neg, lt_inv_comm₀ (by norm_num) (Real.exp_pos _)]
    norm_num
    linarith
  have hcu : Real.exp (-logMahler P) < 1 := by
    rw [← Real.exp_zero]; exact Real.exp_lt_exp.mpr (by linarith [logMahler_pos hP])
  obtain ⟨f, g, hf0, hg, hrel, hγ⟩ := exists_depth_quotient hP hk
  refine hDP f _ g hf0 hcl hcu hrel hg fun i hi => ?_
  have hl := abs_schurParamOut_lt hC (show i < P.natDegree - kIn P by rw [hk]; omega)
  rw [hγ i, ← sq_abs]
  nlinarith [abs_nonneg (schurParamOut P i)]

end

end BoydClean
