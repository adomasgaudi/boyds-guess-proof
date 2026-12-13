import GodelMonodromy.BoydClean.Reduction.ParamDifference
import GodelMonodromy.BoydClean.Reduction.LowOrderCentre
import GodelMonodromy.BoydClean.Reduction.CrudeRemainder
import GodelMonodromy.BoydClean.Basic.Hyperbolic

namespace BoydClean

open scoped Polynomial
open PowerSeries Finset

noncomputable section

def RemainderBound (P : ℤ[X]) (m : ℕ) (sig : ℤˣ) (rem : ℝ) : Prop :=
  ((sig : ℤ) : ℝ) * insideTrace P m ≤ 2 * m * Real.sinh (logMahler P) + rem

theorem remainderBound_of_abs_le {P : ℤ[X]} {m : ℕ} {rem : ℝ}
    (h : |insideTrace P m| ≤ 2 * m * Real.sinh (logMahler P) + rem) (sig : ℤˣ) :
    RemainderBound P m sig rem := by
  unfold RemainderBound
  rcases Int.units_eq_one_or sig with rfl | rfl
  · simp only [Units.val_one, Int.cast_one, one_mul]; linarith [le_abs_self (insideTrace P m)]
  · simp only [Units.val_neg, Units.val_one, Int.cast_neg, Int.cast_one, neg_one_mul]
    linarith [neg_abs_le (insideTrace P m)]

theorem remainderBound_crude {P : ℤ[X]} (hC : CircleFreeUnit P) {m : ℕ} (hm : 1 ≤ m)
    (B : ℕ → ℝ) (hB : ∀ n, 1 ≤ n → n < m → |insideTrace P n| ≤ B n) (sig : ℤˣ) :
    RemainderBound P m sig (crudeRemainder B m) := by
  refine remainderBound_of_abs_le ?_ sig
  rw [← logDerivCoeff_blaschkeIn hC hm]
  exact abs_logDerivCoeff_le_crude (isSchur_blaschkeIn hC)
    (coeff_zero_blaschkeIn hC) hm B fun n h1 h2 => by
      rw [logDerivCoeff_blaschkeIn hC h1]; exact hB n h1 h2

theorem insideTrace_one_eq {P : ℤ[X]} (hP : NonReciprocalUnit P) :
    insideTrace P 1 = 2 * Real.sinh (logMahler P) * schurParamIn P 1 := by
  have hC := hP.toCircleFreeUnit
  have h0 : schurParamIn P 0 ^ 2 ≠ 1 := by
    rw [schurParamIn_zero hC, ← Real.exp_nat_mul]
    intro h
    have := Real.exp_lt_exp.mpr (show ((2 : ℕ) : ℝ) * -logMahler P < 0 by
      have := logMahler_pos hP; push_cast; linarith)
    rw [h, Real.exp_zero] at this
    exact lt_irrefl _ this
  rw [← logDerivCoeff_blaschkeIn hC le_rfl, logDerivCoeff_eq_logDerivCentre_add_sinh_mul le_rfl
    (fun j hj => (show 0 = j by omega) ▸ h0) (schurParamIn_zero hC), logDerivCentre_one]
  simp

theorem remainderBound_one {P : ℤ[X]} (hP : NonReciprocalUnit P) (sig : ℤˣ) :
    RemainderBound P 1 sig 0 := by
  refine remainderBound_of_abs_le ?_ sig
  have hS : 0 ≤ Real.sinh (logMahler P) := (Real.sinh_pos_iff.mpr (logMahler_pos hP)).le
  rw [insideTrace_one_eq hP, abs_mul, abs_of_nonneg (by positivity)]
  have := abs_schurParamIn_le hP.toCircleFreeUnit 1
  push_cast
  nlinarith

theorem insideTrace_two_eq {P : ℤ[X]} (hP : NonReciprocalUnit P) (hm : firstIndex P = 2) :
    insideTrace P 2 =
      -4 * Real.sinh (logMahler P) * Real.cosh (logMahler P) * schurParamIn P 1 ^ 2 +
      4 * Real.sinh (logMahler P) * (1 - schurParamIn P 1 ^ 2) * schurParamIn P 2 := by
  have hC := hP.toCircleFreeUnit
  have h := insideTrace_firstIndex_eq_affine hP
  rw [hm] at h
  rw [h, logDerivCentre_two _ (by rw [schurParamIn_zero hC]; exact (Real.exp_pos _).ne'),
    schurParamIn_zero hC, sharedRadius, hm]
  simp only [show Ico 1 2 = {1} by rfl, prod_singleton]
  rw [Real.sinh_eq, Real.cosh_eq, Real.exp_neg]
  have he : Real.exp (logMahler P) ≠ 0 := (Real.exp_pos _).ne'
  field_simp
  ring

theorem remainderBound_two_plus {P : ℤ[X]} (hP : NonReciprocalUnit P) (hm : firstIndex P = 2) :
    RemainderBound P 2 1 0 := by
  have hC := hP.toCircleFreeUnit
  have hS : 0 < Real.sinh (logMahler P) := Real.sinh_pos_iff.mpr (logMahler_pos hP)
  have hK : 1 ≤ Real.cosh (logMahler P) := Real.one_le_cosh _
  have h1 : schurParamIn P 1 ^ 2 ≤ 1 := by
    nlinarith [abs_schurParamIn_le hC 1, sq_abs (schurParamIn P 1), abs_nonneg (schurParamIn P 1)]
  have h2 := abs_le.mp (abs_schurParamIn_le hC 2)
  unfold RemainderBound
  rw [insideTrace_two_eq hP hm]
  push_cast
  nlinarith [mul_nonneg (mul_nonneg hS.le (by linarith : (0 : ℝ) ≤ 1 - schurParamIn P 1 ^ 2))
      (by linarith : (0 : ℝ) ≤ 1 - schurParamIn P 2),
    mul_nonneg (mul_nonneg hS.le (by linarith : (0 : ℝ) ≤ Real.cosh (logMahler P)))
      (sq_nonneg (schurParamIn P 1))]

theorem remainderBound_two_minus {P : ℤ[X]} (hP : NonReciprocalUnit P) (hm : firstIndex P = 2) :
    RemainderBound P 2 (-1) (insideTrace P 1 ^ 2 * Real.tanh (logMahler P / 2)) := by
  have hC := hP.toCircleFreeUnit
  set S := Real.sinh (logMahler P)
  set K := Real.cosh (logMahler P)
  have hS : 0 < S := Real.sinh_pos_iff.mpr (logMahler_pos hP)
  have h1 : schurParamIn P 1 ^ 2 ≤ 1 := by
    nlinarith [abs_schurParamIn_le hC 1, sq_abs (schurParamIn P 1), abs_nonneg (schurParamIn P 1)]
  have h2 := abs_le.mp (abs_schurParamIn_le hC 2)
  have e : insideTrace P 1 ^ 2 * Real.tanh (logMahler P / 2) =
      4 * S * schurParamIn P 1 ^ 2 * (K - 1) := by
    rw [← cosh_sub_one_div_sinh (logMahler_pos hP), insideTrace_one_eq hP]; field_simp; ring
  unfold RemainderBound
  rw [insideTrace_two_eq hP hm, e]
  push_cast
  nlinarith [mul_nonneg (mul_nonneg hS.le (by linarith : (0 : ℝ) ≤ 1 - schurParamIn P 1 ^ 2))
      (by linarith : (0 : ℝ) ≤ 1 + schurParamIn P 2)]

theorem remainderBound_two_minus_le {P : ℤ[X]} (hP : NonReciprocalUnit P) (hm : firstIndex P = 2) :
    RemainderBound P 2 (-1) (insideTrace P 1 ^ 2 * (logMahler P / 2)) := by
  have h := remainderBound_two_minus hP hm
  have ht := tanh_le_self (by linarith [logMahler_pos hP] : 0 ≤ logMahler P / 2)
  unfold RemainderBound at h ⊢
  nlinarith [sq_nonneg (insideTrace P 1)]

end

end BoydClean
