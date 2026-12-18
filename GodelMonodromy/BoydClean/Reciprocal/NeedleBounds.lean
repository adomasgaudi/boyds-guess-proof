import GodelMonodromy.BoydClean.Reciprocal.Needle
import Mathlib.Analysis.SpecialFunctions.Trigonometric.ArctanDeriv
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Series
import Mathlib.Analysis.Calculus.Deriv.MeanValue

namespace BoydClean.Reciprocal

open Polynomial Real

noncomputable section

variable {P : ℤ[X]}

def singleCapacity (z : ℂ) : ℝ := cosh (log ‖z‖ / 2) ^ 2
def singleMeasure (z : ℂ) : ℝ := 2 * arctan (sinh (log ‖z‖ / 2)) / π

theorem singleCapacity_eq {z : ℂ} (hz : z ≠ 0) :
    singleCapacity z = (1 + ‖z‖) ^ 2 / (4 * ‖z‖) := by
  have hp := norm_pos_iff.mpr hz
  have he : exp (log ‖z‖ / 2) ^ 2 = ‖z‖ := by
    rw [sq, ← exp_add, add_halves, exp_log hp]
  unfold singleCapacity
  rw [cosh_eq, exp_neg]
  generalize exp (log ‖z‖ / 2) = u at *
  have hu : u ≠ 0 := by intro h; rw [h] at he; nlinarith
  rw [← he]
  field_simp
  ring

theorem cos_singleMeasure (z : ℂ) :
    cos (π * singleMeasure z / 2) = 1 / cosh (log ‖z‖ / 2) := by
  rw [singleMeasure, mul_div_cancel₀ _ pi_pos.ne', mul_div_cancel_left₀ _ (by norm_num : (2 : ℝ) ≠ 0),
    cos_arctan, ← cosh_sq', sqrt_sq (cosh_pos _).le]

theorem arctan_sinh_le {x : ℝ} (hx : 0 ≤ x) : arctan (sinh x) ≤ x := by
  have hm : Monotone (fun u : ℝ => u - arctan (sinh u)) := by
    apply monotone_of_hasDerivAt_nonneg
      (f' := fun u => 1 - 1 / (1 + sinh u ^ 2) * cosh u)
    · intro u
      exact (hasDerivAt_id' u).sub ((hasDerivAt_arctan _).comp u (hasDerivAt_sinh u))
    intro u
    change (0 : ℝ) ≤ 1 - 1 / (1 + sinh u ^ 2) * cosh u
    rw [sub_nonneg, div_mul_eq_mul_div, one_mul, div_le_iff₀ (by positivity)]
    nlinarith [cosh_sq' u, cosh_pos u, sq_nonneg (sinh u), sq_nonneg (cosh u - 1)]
  simpa [sub_nonneg] using hm hx

theorem singleMeasure_le {z : ℂ} (hz : 1 ≤ ‖z‖) :
    singleMeasure z ≤ log ‖z‖ / π := by
  apply div_le_div_of_nonneg_right _ pi_pos.le
  linarith [arctan_sinh_le (div_nonneg (log_nonneg hz) (by norm_num : (0 : ℝ) ≤ 2))]

theorem singleCapacity_le (z : ℂ) :
    singleCapacity z ≤ exp ((log ‖z‖ / 2) ^ 2) := by
  calc singleCapacity z ≤ exp ((log ‖z‖ / 2) ^ 2 / 2) ^ 2 :=
          pow_le_pow_left₀ (cosh_pos _).le (cosh_le_exp_half_sq _) _
    _ = _ := by rw [sq (exp _), ← exp_add, add_halves]

theorem power_capacity_bound (P : ℤ[X]) (k : ℕ) :
    (((outsideRoots P).map (· ^ k)).map singleCapacity).prod ≤
      exp ((outsideRoots P).card * ((k : ℝ) * log (house P) / 2) ^ 2) := by
  rw [Multiset.map_map, exp_nat_mul]
  let M := exp (((k : ℝ) * log (house P) / 2) ^ 2)
  calc _ ≤ ((outsideRoots P).map (fun _ => M)).prod := by
          apply Multiset.prod_map_le_prod_map₀
          · exact fun _ _ => sq_nonneg _
          intro z hz
          obtain ⟨h, h1⟩ := Multiset.mem_filter.mp hz
          refine (singleCapacity_le (z ^ k)).trans (exp_le_exp.mpr ?_)
          rw [norm_pow, log_pow]
          have hp := log_nonneg h1.le
          have hl := log_le_log (zero_lt_one.trans h1) (norm_le_house h)
          gcongr
    _ = _ := by simp [Multiset.map_const', M]

theorem power_measure_bound (P : ℤ[X]) (k : ℕ) :
    (((outsideRoots P).map (· ^ k)).map singleMeasure).sum ≤
      (outsideRoots P).card * ((k : ℝ) * log (house P) / π) := by
  have h := Multiset.sum_le_card_nsmul (((outsideRoots P).map (· ^ k)).map singleMeasure)
    ((k : ℝ) * log (house P) / π) (by
      intro y hy
      obtain ⟨w, hw, rfl⟩ := Multiset.mem_map.mp hy
      obtain ⟨z, hz, rfl⟩ := Multiset.mem_map.mp hw
      obtain ⟨hr, h1⟩ := Multiset.mem_filter.mp hz
      refine (singleMeasure_le (by rw [norm_pow]; exact one_le_pow₀ h1.le)).trans ?_
      rw [norm_pow, log_pow]
      have hl := log_le_log (zero_lt_one.trans h1) (norm_le_house hr)
      gcongr)
  simpa [nsmul_eq_mul] using h

theorem needleCapacity_bound (hP : Admissible P) (hr : Reciprocal P) :
    ((needleTips P).map singleCapacity).prod ≤
      exp (5 / 2 * offCircleShare P * (P.natDegree * log (house P)) ^ 2 / P.natDegree) := by
  rw [needleTips, tips, Multiset.map_add, Multiset.prod_add]
  refine (mul_le_mul (power_capacity_bound P 2) (power_capacity_bound P 4)
    (Multiset.prod_nonneg (by
      intro x hx
      obtain ⟨z, _, rfl⟩ := Multiset.mem_map.mp hx
      exact sq_nonneg _)) (exp_pos _).le).trans ?_
  rw [← exp_add]
  apply le_of_eq
  congr 1
  have hd : (P.natDegree : ℝ) ≠ 0 := by exact_mod_cast hP.natDegree_pos.ne'
  push_cast
  calc _ = 5 / 2 * (2 * ((outsideRoots P).card : ℝ)) * log (house P) ^ 2 := by ring
    _ = _ := by rw [← share_mul_degree hP hr]; field_simp <;> ring

theorem needleHarmonicMeasure_bound (hP : Admissible P) (hr : Reciprocal P) :
    ((needleTips P).map singleMeasure).sum ≤
      3 * offCircleShare P * (P.natDegree * log (house P)) / π := by
  rw [needleTips, tips, Multiset.map_add, Multiset.sum_add]
  refine (add_le_add (power_measure_bound P 2) (power_measure_bound P 4)).trans ?_
  push_cast
  apply le_of_eq
  rw [← mul_assoc (3 * _) _ _, mul_assoc 3, share_mul_degree hP hr]
  ring

end

end BoydClean.Reciprocal
#print axioms BoydClean.Reciprocal.needleCapacity_bound
#print axioms BoydClean.Reciprocal.needleHarmonicMeasure_bound