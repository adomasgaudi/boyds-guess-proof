import AnalyticTools.MahlerMeasure.Plastic
import AnalyticTools.RealAnalysis.Sinhc

open AnalyticTools

namespace BoydNine

noncomputable section

def C : ℝ := 421807 / 1000000

end

end BoydNine

namespace BoydClean.Nine

noncomputable section

theorem plastic_threshold_lt : plastic ^ ((3 : ℝ) / 2) < Real.exp BoydNine.C := by
  have hθ : plastic ≤ 1.32472 := plastic_le_of_cubic (by norm_num) (by norm_num)
  have h2C : (2.32472 : ℝ) < Real.exp (2 * BoydNine.C) := by
    refine lt_of_lt_of_le ?_ (Real.sum_le_exp_of_nonneg (by norm_num [BoydNine.C]) 8)
    norm_num [Finset.sum_range_succ, Nat.factorial, BoydNine.C]
  refine lt_of_pow_lt_pow_left₀ 2 (Real.exp_pos _).le ?_
  calc (plastic ^ ((3 : ℝ) / 2)) ^ 2 = plastic + 1 := by
        rw [rpow_three_halves_sq plastic_pos.le, plastic_cube]
    _ < Real.exp (2 * BoydNine.C) := by linarith
    _ = Real.exp BoydNine.C ^ 2 := by rw [← Real.exp_nat_mul]; norm_num

end

end BoydClean.Nine
