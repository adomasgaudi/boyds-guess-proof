import GodelMonodromy.BoydClean.Basic.Roots
import GodelMonodromy.BoydClean.Basic.Theta

namespace BoydClean

open scoped Polynomial

noncomputable section

theorem two_le_abs_of_not_isUnit {n : ℤ} (h0 : n ≠ 0) (hu : ¬ IsUnit n) : (2 : ℝ) ≤ |(n : ℝ)| := by
  have h1 : n ≠ 1 := fun h => hu (h ▸ isUnit_one)
  have h2 : n ≠ -1 := fun h => hu (h ▸ isUnit_one.neg)
  have h2z : (2 : ℤ) ≤ |n| := by
    rcases le_or_gt 0 n with h | h
    · rw [abs_of_nonneg h]; omega
    · rw [abs_of_neg h]; omega
  exact_mod_cast h2z

theorem row_nonunit {P : ℤ[X]} (hP : Admissible P) (hu : ¬ IsUnit (P.coeff 0)) :
    BoydIneq plastic P := by
  rw [boydIneq_iff_house hP]
  linarith [abs_coeff_zero_le_house_pow hP, two_le_abs_of_not_isUnit hP.coeff0 hu,
    plastic_rpow_three_halves_lt_two]

end

end BoydClean
