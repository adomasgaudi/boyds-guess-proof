import Boyd.Ineq
import Boyd.Wedge.Interfaces
import Boyd.Nine.Unconditional
import AnalyticTools.Smyth.Theorem
import Boyd.Wedge.Wedge

open AnalyticTools CertCheck

namespace BoydClean

open scoped Polynomial

theorem Below.house_of_smyth {P : ℤ[X]} (hP : NonReciprocalUnit P) (hk : P.natDegree ≤ 3 * kIn P) :
    plastic ^ ((3 : ℝ) / 2) ≤ house P ^ P.natDegree := by
  have hθ := Real.log_le_log plastic_pos (AnalyticTools.Smyth.smythMahler hP.admissible hP.notReciprocal)
  have hx := logMahler_le_mul_log_house hP.admissible
  have hR := Real.log_nonneg (one_le_house hP.admissible)
  have hk' : (P.natDegree : ℝ) ≤ 3 * kIn P := by exact_mod_cast hk
  rw [Real.log_exp] at hθ
  rw [Real.rpow_def_of_pos plastic_pos, ← Real.rpow_natCast,
    Real.rpow_def_of_pos (house_pos hP.admissible)]
  exact Real.exp_le_exp.mpr (by nlinarith)

theorem boyd_nonreciprocal_units_of_certificates {rows : Fin 65 → Below.Row}
    (certs : Below.Certificates rows) (P : ℤ[X])
    (hP : NonReciprocalUnit P) : BoydIneq plastic P := by
  rw [boydIneq_iff_house hP.admissible]
  by_cases h₃ : P.natDegree ≤ 3 * kIn P
  · exact Below.house_of_smyth hP h₃
  refine (Nine.plastic_threshold_lt.trans ?_).le
  by_cases h₉ : 9 * firstIndex P ≤ P.natDegree
  · obtain ⟨a, ha, ha'⟩ := Nine.row_nine_index_of_certificates hP h₉
      (Nine.circles_of_log_caps Nine.logCircleCertificates)
      (Nine.exceptions_of_factors
        (Nine.factors_of_high (Nine.high_factors_of_remaining Nine.remainingFactorCertificates)))
    exact ha'.trans_le (pow_le_pow_left₀ (norm_nonneg _) (norm_le_house ha) _)
  have hd : (0 : ℝ) < P.natDegree := by exact_mod_cast hP.admissible.natDegree_pos
  have h9 : (P.natDegree : ℝ) < 9 * firstIndex P := by exact_mod_cast not_le.mp h₉
  have h3 : 3 * (firstIndex P : ℝ) < P.natDegree := by
    exact_mod_cast (Nat.mul_le_mul_left 3 (index_bound hP).1).trans_lt (not_le.mp h₃)
  exact Below.house_pow_gt_of_cover certs hP ((le_div_iff₀ hd).mpr (by linarith))
    ((div_lt_iff₀ hd).mpr (by linarith))

end BoydClean
