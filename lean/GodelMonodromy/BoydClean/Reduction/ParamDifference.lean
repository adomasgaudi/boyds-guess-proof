import GodelMonodromy.BoydClean.Reduction.LemmaS0
import GodelMonodromy.BoydClean.Schur.Affine

namespace BoydClean

open scoped Polynomial
open PowerSeries Finset

noncomputable section

def sharedRadius (P : ℤ[X]) : ℝ := ∏ j ∈ Ico 1 (firstIndex P), (1 - schurParamIn P j ^ 2)

theorem sharedRadius_nonneg {P : ℤ[X]} (hP : CircleFreeUnit P) : 0 ≤ sharedRadius P :=
  prod_nonneg fun j _ => by
    have := abs_schurParamIn_le hP j
    nlinarith [sq_abs (schurParamIn P j), abs_nonneg (schurParamIn P j)]

theorem sharedRadius_le_one {P : ℤ[X]} (hP : CircleFreeUnit P) : sharedRadius P ≤ 1 := by
  apply prod_le_one₀
  · intro j _
    have := abs_schurParamIn_le hP j
    nlinarith [sq_abs (schurParamIn P j), abs_nonneg (schurParamIn P j)]
  · intro j _
    nlinarith [sq_nonneg (schurParamIn P j)]

theorem sq_schurParamIn_ne_one {P : ℤ[X]} (hP : NonReciprocalUnit P) {j : ℕ}
    (hj : j < firstIndex P) :
    schurParamIn P j ^ 2 ≠ 1 := by
  intro h
  have hjk : j < kIn P := by have := (index_bound hP).1; omega
  have hl := abs_schurParamIn_lt hP.toCircleFreeUnit hjk
  have h2 : |schurParamIn P j| ^ 2 = 1 := by rw [sq_abs]; exact h
  nlinarith [abs_nonneg (schurParamIn P j)]

theorem insideTrace_firstIndex_eq_affine {P : ℤ[X]} (hP : NonReciprocalUnit P) :
    insideTrace P (firstIndex P) = logDerivCentre (schurParamIn P) (firstIndex P) +
      2 * firstIndex P * Real.sinh (logMahler P) * sharedRadius P *
        schurParamIn P (firstIndex P) := by
  have hC := hP.toCircleFreeUnit
  have hm1 := hP.one_le_firstIndex
  rw [← logDerivCoeff_blaschkeIn hC hm1]
  exact logDerivCoeff_eq_logDerivCentre_add_sinh_mul hm1 (fun j hj => sq_schurParamIn_ne_one hP hj)
    (schurParamIn_zero hC)

theorem neg_outsideTrace_firstIndex_eq_affine {P : ℤ[X]} (hP : NonReciprocalUnit P) :
    -outsideTrace P (firstIndex P) = logDerivCentre (schurParamIn P) (firstIndex P) +
      2 * firstIndex P * Real.sinh (logMahler P) * sharedRadius P *
        schurParamOut P (firstIndex P) := by
  have hC := hP.toCircleFreeUnit
  have hm1 := hP.one_le_firstIndex
  have hsh : ∀ j < firstIndex P, schurParamIn P j = schurParamOut P j :=
    fun j hj => schurParams_shared hC hj
  have hγ : ∀ j < firstIndex P, schurParamOut P j ^ 2 ≠ 1
      := fun j hj => hsh j hj ▸ sq_schurParamIn_ne_one hP hj
  rw [← logDerivCoeff_blaschkeOut hC.unit hm1, logDerivCoeff_eq_logDerivCentre_add_sinh_mul hm1 hγ
    (schurParamOut_zero P), logDerivCentre_congr (fun j hj => (hsh j hj).symm), sharedRadius,
    prod_congr rfl fun j hj => by
      rw [show schurParam (blaschkeOut P) j = schurParamIn P j from (hsh j (mem_Ico.mp hj).2).symm]]

theorem skewTrace_eq_param_difference {P : ℤ[X]} (hP : NonReciprocalUnit P) :
    skewTrace P (firstIndex P) = 2 * firstIndex P * Real.sinh (logMahler P) * sharedRadius P *
      (schurParamIn P (firstIndex P) - schurParamOut P (firstIndex P)) := by
  rw [skewTrace_eq_inside_add_outside hP.monic hP.unit (hP.one_le_firstIndex),
    insideTrace_firstIndex_eq_affine hP, ← neg_neg (outsideTrace P _),
        neg_outsideTrace_firstIndex_eq_affine hP]
  ring

theorem abs_skewTrace_firstIndex_le_sharedRadius {P : ℤ[X]} (hP : NonReciprocalUnit P) :
    |skewTrace P (firstIndex P)| ≤ 4 * firstIndex P * Real.sinh (logMahler P) * sharedRadius P := by
  have hC := hP.toCircleFreeUnit
  have hR : 0 ≤ sharedRadius P := sharedRadius_nonneg hC
  have hS : 0 ≤ Real.sinh (logMahler P) := (Real.sinh_pos_iff.mpr (logMahler_pos hP)).le
  have hd : |schurParamIn P (firstIndex P) - schurParamOut P (firstIndex P)| ≤ 2 := by
    have := abs_schurParamIn_le hC (firstIndex P)
    have := abs_schurParamOut_le P (firstIndex P)
    linarith [abs_sub (schurParamIn P (firstIndex P)) (schurParamOut P (firstIndex P))]
  rw [skewTrace_eq_param_difference hP, abs_mul, abs_of_nonneg (by positivity)]
  have hk : (0 : ℝ) ≤ 2 * firstIndex P * Real.sinh (logMahler P) * sharedRadius P := by positivity
  nlinarith

end

end BoydClean
