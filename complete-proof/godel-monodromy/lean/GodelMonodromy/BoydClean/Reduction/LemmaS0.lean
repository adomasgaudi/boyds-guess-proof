import GodelMonodromy.BoydClean.Reduction.IndexBound
import GodelMonodromy.BoydClean.Basic.Hyperbolic

namespace BoydClean

open scoped Polynomial
open PowerSeries

noncomputable section

theorem abs_firstCoeff_le_four_sinh {P : ℤ[X]} (hP : NonReciprocalUnit P) :
    |(firstCoeff P : ℝ)| ≤ 4 * Real.sinh (logMahler P) := by
  have hC := hP.toCircleFreeUnit
  have hm1 := hP.one_le_firstIndex
  have hin := (isSchur_blaschkeIn hC).abs_coeff_le_one_sub_sq hm1
  have hout := (isSchur_blaschkeOut P).abs_coeff_le_one_sub_sq hm1
  rw [coeff_zero_blaschkeIn hC] at hin
  rw [coeff_zero_blaschkeOut] at hout
  have hc0 : 0 < Real.exp (-logMahler P) := Real.exp_pos _
  have h1 : |(firstCoeff P : ℝ)| * Real.exp (-logMahler P) =
      |coeff (firstIndex P) (blaschkeIn P) - coeff (firstIndex P) (blaschkeOut P)| := by
    rw [coeff_firstIndex_blaschkeIn_sub_blaschkeOut hC hm1, abs_mul, abs_of_pos hc0]
  rw [four_sinh_eq, le_div_iff₀ hc0, h1]
  linarith [abs_sub (coeff (firstIndex P) (blaschkeIn P)) (coeff (firstIndex P) (blaschkeOut P))]

theorem abs_skewTrace_firstIndex_le {P : ℤ[X]} (hP : NonReciprocalUnit P) :
    |skewTrace P (firstIndex P)| ≤ 4 * firstIndex P * Real.sinh (logMahler P) := by
  rw [skewTrace_firstIndex (hP.one_le_firstIndex), abs_mul, Nat.abs_cast, mul_comm 4, mul_assoc]
  exact mul_le_mul_of_nonneg_left (abs_firstCoeff_le_four_sinh hP) (Nat.cast_nonneg _)

theorem sinh_logMahler_ge {P : ℤ[X]} (hP : NonReciprocalUnit P) :
    1 / 4 ≤ Real.sinh (logMahler P) := by
  have h1 := Int.one_le_abs (firstCoeff_ne_zero hP.monic hP.unit hP.notReciprocal)
  have h1' : (1 : ℝ) ≤ |(firstCoeff P : ℝ)| := by exact_mod_cast h1
  linarith [abs_firstCoeff_le_four_sinh hP]

theorem logMahler_pos {P : ℤ[X]} (hP : NonReciprocalUnit P) : 0 < logMahler P := by
  have h := sinh_logMahler_ge hP
  by_contra hx
  push Not at hx
  have : Real.sinh (logMahler P) ≤ 0 := by
    rw [← Real.sinh_zero]; exact Real.sinh_le_sinh.mpr hx
  linarith

end

end BoydClean
