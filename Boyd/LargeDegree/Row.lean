import Boyd.LargeDegree.Bounds
import Boyd.LargeDegree.Jet
import Boyd.LargeDegree.Scaled
import Boyd.Reduction.SchurParams
import Boyd.Rows.NonUnit

namespace BoydClean
open scoped Polynomial
open Finset LargeDegree

/-- A bound in terms of the first asymmetric coefficient, uniform in the degree. -/
theorem row_large_index {P : ℤ[X]} (hP : NonReciprocalUnit P)
    (hd : 31 * firstIndex P ≤ P.natDegree) : BoydIneq plastic P := by
  let d := P.natDegree
  let j := firstIndex P
  have hj : 1 ≤ j := hP.one_le_firstIndex
  have dj : (31 : ℝ) * j ≤ d := by exact_mod_cast hd
  have dp : 0 < (d : ℝ) := by exact_mod_cast hP.admissible.natDegree_pos
  let R := Real.exp (Real.log (61/40) / d)
  have hR : 1 < R := Real.one_lt_exp_iff.mpr (div_pos (Real.log_pos (by norm_num)) dp)
  have rp : 0 < R := by linarith
  have rd : R ^ P.natDegree = 61 / 40 := by
    change Real.exp (Real.log (61/40) / d) ^ d = _
    rw [← Real.exp_nat_mul, mul_div_cancel₀ _ dp.ne', Real.exp_log (by norm_num)]
  have hD : P.natDegree * Real.log R ≤ 0.4221 := by
    rw [← Real.log_pow, rd]
    exact log_cap
  have ht : (j : ℝ) * Real.log R ≤ 0.4221 / 31 := by
    change (d : ℝ) * Real.log R ≤ _ at hD
    linarith only [hD, mul_le_mul_of_nonneg_right dj (Real.log_pos hR).le]
  by_contra hb
  have h : ∀ a ∈ rts P, ‖a‖ < R := by
    intro a ha
    by_contra! hle
    exact hb ⟨a, ha, plastic_rpow_three_halves_lt.le.trans
      (rd.ge.trans (pow_le_pow_left₀ rp.le hle P.natDegree))⟩
  obtain ⟨g, hg, hc, hlog⟩ := scaled hP hR h
  rw [rd, show ((61 / 40 : ℝ))⁻¹ = 40 / 61 by norm_num] at hc
  let u := fun n : ℕ => (R^n - (R^n)⁻¹) * ((rts P).map (fun a => a ^ n)).sum.re
  let a := R^j * skewTrace P j
  have hn := jet_bound hg hj hc u a (by
    intro i hi
    rw [hlog (i+1) (by omega)]
    by_cases hi' : i+1 = j
    · rw [ite_eq_left hi']
      simp only [hi', a, u]
    simp only [u, ite_eq_right hi', skewTrace_of_lt hP.one_le_firstIndex
      (show i+1 < j by have := mem_range.mp hi; omega), mul_zero])
  have hu : ∑ i ∈ range j, u (i+1)^2 ≤ 1.51 * ((j : ℝ) * Real.log R) * (j : ℝ)^2 :=
    weighted_error hP hR h hD j ht
  have ha : ((j : ℝ) * Real.log R + 1) * j ≤ |a| := by
    unfold a
    rw [abs_mul, abs_of_pos (pow_pos rp _), ← Real.log_pow]
    exact mul_le_mul (by linarith [Real.log_le_sub_one_of_pos (pow_pos rp j)])
      (firstIndex_le_abs_skewTrace hP.admissible.monic hP.unit hP.notReciprocal)
      (Nat.cast_nonneg _) (pow_pos rp _).le
  have jp : 0 < (j : ℝ) := by exact_mod_cast (show 0 < j from hj)
  linarith only [hn, hu, mul_le_mul_of_nonneg_left ha jp.le,
    mul_le_mul_of_nonneg_right ht (sq_nonneg (j : ℝ)), pow_pos jp 2]

/-- Every admissible nonreciprocal polynomial in the indicated range, counting
strictly interior roots with multiplicity. -/
theorem row_large_degree {P : ℤ[X]} (hP : Admissible P) (hn : ¬ Reciprocal P)
    (hd : 31 * kIn P ≤ P.natDegree) : BoydIneq plastic P := by
  by_cases hu : IsUnit (P.coeff 0)
  · have H : NonReciprocalUnit P := ⟨hP, hu, hn⟩
    have hC := H.toCircleFreeUnit
    have hdeg := hP.natDegree_pos
    have hj : firstIndex P ≤ kIn P := by
      by_contra! h
      have hout := abs_schurParamOut_lt hC (show kIn P < P.natDegree - kIn P by omega)
      rw [← schurParams_shared hC h, abs_schurParamIn_depth hC] at hout
      exact lt_irrefl _ hout
    exact row_large_index H ((Nat.mul_le_mul_left 31 hj).trans hd)
  exact row_nonunit hP hu

end BoydClean
