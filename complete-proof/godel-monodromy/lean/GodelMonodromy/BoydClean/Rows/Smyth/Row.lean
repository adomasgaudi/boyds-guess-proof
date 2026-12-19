import GodelMonodromy.BoydClean.Rows.Smyth.Core
import GodelMonodromy.BoydClean.Reduction.LemmaS0
import GodelMonodromy.BoydClean.Basic.Theta

namespace BoydClean

open scoped Polynomial
open PowerSeries

noncomputable section

theorem smyth_cubic {P : ℤ[X]} (hP : NonReciprocalUnit P) :
    Real.exp (-logMahler P) ^ 3 + Real.exp (-logMahler P) ^ 2 ≤ 1 :=
  smyth_core (schurTriple_of_unit hP.toCircleFreeUnit) (Real.exp_pos _)
    ⟨firstIndex P, hP.one_le_firstIndex,
      firstCoeff_ne_zero hP.monic hP.unit hP.notReciprocal⟩

theorem smyth {P : ℤ[X]} (hP : NonReciprocalUnit P) : plastic ≤ Real.exp (logMahler P) := by
  have hcub := smyth_cubic hP
  set M := Real.exp (logMahler P)
  have hM0 : 0 < M := Real.exp_pos _
  rw [show Real.exp (-logMahler P) = M⁻¹ from Real.exp_neg _] at hcub
  apply plastic_le_of_cubic hM0.le
  have h3 : M⁻¹ ^ 3 * M ^ 3 = 1 := by field_simp
  have h2 : M⁻¹ ^ 2 * M ^ 3 = M := by field_simp
  nlinarith [mul_le_mul_of_nonneg_right hcub (le_of_lt (pow_pos hM0 3))]

theorem row_many_inside {P : ℤ[X]} (hP : NonReciprocalUnit P) (hk : P.natDegree ≤ 3 * kIn P) :
    BoydIneq plastic P := by
  rw [boydIneq_iff_house hP.admissible]
  have h1 := one_le_house hP.admissible
  have hx := logMahler_le_mul_log_house hP.admissible
  have hlogθ : Real.log plastic ≤ logMahler P := by
    simpa only [Real.log_exp] using Real.log_le_log plastic_pos (smyth hP)
  have hlogh : 0 ≤ Real.log (house P) := Real.log_nonneg h1
  have hkd : (P.natDegree : ℝ) ≤ 3 * (kIn P : ℝ) := by exact_mod_cast hk
  have key : (3 / 2 : ℝ) * Real.log plastic ≤ (P.natDegree : ℝ) * Real.log (house P) := by
    have h3 : 3 * ((P.natDegree : ℝ) - kIn P) ≤ 2 * P.natDegree := by linarith
    nlinarith [mul_le_mul_of_nonneg_right h3 hlogh]
  rw [Real.rpow_def_of_pos plastic_pos, ← Real.rpow_natCast, Real.rpow_def_of_pos (by linarith)]
  exact Real.exp_le_exp.mpr (by linarith)

end

end BoydClean
