import Boyd.Basic.Theta
import Mathlib.Analysis.Convex.Deriv
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp

namespace BoydNine

noncomputable section

def C : ℝ := 421807 / 1000000

end

end BoydNine

namespace BoydClean.Nine

noncomputable section

def sinhc (v : ℝ) : ℝ := if v = 0 then 1 else Real.sinh v / v

theorem sinhc_nonneg {v : ℝ} (hv : 0 ≤ v) : 0 ≤ sinhc v := by
  unfold sinhc
  split_ifs
  · exact zero_le_one
  · exact div_nonneg (Real.sinh_nonneg_iff.mpr hv) hv

theorem sinhc_mono_of_pos {v w : ℝ} (hv : 0 < v) (hvw : v ≤ w) : sinhc v ≤ sinhc w := by
  have hconvex : ConvexOn ℝ (Set.Ici 0) Real.sinh :=
    MonotoneOn.convexOn_of_deriv (convex_Ici 0) Real.continuous_sinh.continuousOn
      Real.differentiable_sinh.differentiableOn (by
        rw [Real.deriv_sinh, interior_Ici]
        exact fun a ha b hb hab => Real.cosh_le_cosh.mpr (by
          rwa [abs_of_nonneg (le_of_lt ha), abs_of_nonneg (le_of_lt hb)]))
  have hw := hv.trans_le hvw
  simpa [sinhc, hv.ne', hw.ne', slope_def_field] using
    hconvex.slope_mono (Set.mem_Ici.mpr le_rfl) ⟨hv.le, hv.ne'⟩ ⟨hw.le, hw.ne'⟩ hvw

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
