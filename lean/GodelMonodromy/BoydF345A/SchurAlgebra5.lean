import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Data.Real.Basic
import GodelMonodromy.BoydF345A.Sch5Defs
import GodelMonodromy.BoydF345A.Sch5Coeff
import GodelMonodromy.BoydF345A.Sch5I1
import GodelMonodromy.BoydF345A.Sch5I2
import GodelMonodromy.BoydF345A.Sch5I3
import GodelMonodromy.BoydF345A.Sch5I4
import GodelMonodromy.BoydF345A.Sch5I5

set_option maxHeartbeats 40000000
set_option maxRecDepth 200000

namespace BoydF345A.SchurAlgebra5

theorem schur_I_formula (γ0 γ1 γ2 γ3 γ4 γ5 I1 I2 I3 I4 I5 f0_0 f0_1 f0_2 f0_3 f0_4 f0_5 f1_0 f1_1 f1_2 f1_3 f1_4 f2_0 f2_1 f2_2 f2_3 f3_0 f3_1 f3_2 f4_0 f4_1 f5_0 : ℝ)
    (hγ0 : γ0 ≠ 0)
    (h0_0 : f0_0 = γ0)
    (h1_0 : f1_0 = γ1)
    (h2_0 : f2_0 = γ2)
    (h3_0 : f3_0 = γ3)
    (h4_0 : f4_0 = γ4)
    (h5_0 : f5_0 = γ5)
    (h0_1 : f0_1 + γ0 * (f0_0 * f1_0) = f1_0)
    (h0_2 : f0_2 + γ0 * (f0_0 * f1_1 + f0_1 * f1_0) = f1_1)
    (h0_3 : f0_3 + γ0 * (f0_0 * f1_2 + f0_1 * f1_1 + f0_2 * f1_0) = f1_2)
    (h0_4 : f0_4 + γ0 * (f0_0 * f1_3 + f0_1 * f1_2 + f0_2 * f1_1 + f0_3 * f1_0) = f1_3)
    (h0_5 : f0_5 + γ0 * (f0_0 * f1_4 + f0_1 * f1_3 + f0_2 * f1_2 + f0_3 * f1_1 + f0_4 * f1_0) = f1_4)
    (h1_1 : f1_1 + γ1 * (f1_0 * f2_0) = f2_0)
    (h1_2 : f1_2 + γ1 * (f1_0 * f2_1 + f1_1 * f2_0) = f2_1)
    (h1_3 : f1_3 + γ1 * (f1_0 * f2_2 + f1_1 * f2_1 + f1_2 * f2_0) = f2_2)
    (h1_4 : f1_4 + γ1 * (f1_0 * f2_3 + f1_1 * f2_2 + f1_2 * f2_1 + f1_3 * f2_0) = f2_3)
    (h2_1 : f2_1 + γ2 * (f2_0 * f3_0) = f3_0)
    (h2_2 : f2_2 + γ2 * (f2_0 * f3_1 + f2_1 * f3_0) = f3_1)
    (h2_3 : f2_3 + γ2 * (f2_0 * f3_2 + f2_1 * f3_1 + f2_2 * f3_0) = f3_2)
    (h3_1 : f3_1 + γ3 * (f3_0 * f4_0) = f4_0)
    (h3_2 : f3_2 + γ3 * (f3_0 * f4_1 + f3_1 * f4_0) = f4_1)
    (h4_1 : f4_1 + γ4 * (f4_0 * f5_0) = f5_0)
    (hr1 : (1 : ℝ) * f0_1 = I1 * f0_0)
    (hr2 : (2 : ℝ) * f0_2 = I1 * f0_1 + I2 * f0_0)
    (hr3 : (3 : ℝ) * f0_3 = I1 * f0_2 + I2 * f0_1 + I3 * f0_0)
    (hr4 : (4 : ℝ) * f0_4 = I1 * f0_3 + I2 * f0_2 + I3 * f0_1 + I4 * f0_0)
    (hr5 : (5 : ℝ) * f0_5 = I1 * f0_4 + I2 * f0_3 + I3 * f0_2 + I4 * f0_1 + I5 * f0_0)
    : (I1 = C1 ((1/γ0 - γ0)/2) ((1/γ0 + γ0)/2) γ1 γ2 γ3 γ4 γ5 + 2 * 1 * ((1/γ0 - γ0)/2) * γ1) ∧ (I2 = C2 ((1/γ0 - γ0)/2) ((1/γ0 + γ0)/2) γ1 γ2 γ3 γ4 γ5 + 2 * 2 * ((1/γ0 - γ0)/2) * (1 - γ1^2) * γ2) ∧ (I3 = C3 ((1/γ0 - γ0)/2) ((1/γ0 + γ0)/2) γ1 γ2 γ3 γ4 γ5 + 2 * 3 * ((1/γ0 - γ0)/2) * (1 - γ1^2) * (1 - γ2^2) * γ3) ∧ (I4 = C4 ((1/γ0 - γ0)/2) ((1/γ0 + γ0)/2) γ1 γ2 γ3 γ4 γ5 + 2 * 4 * ((1/γ0 - γ0)/2) * (1 - γ1^2) * (1 - γ2^2) * (1 - γ3^2) * γ4) ∧ (I5 = C5 ((1/γ0 - γ0)/2) ((1/γ0 + γ0)/2) γ1 γ2 γ3 γ4 γ5 + 2 * 5 * ((1/γ0 - γ0)/2) * (1 - γ1^2) * (1 - γ2^2) * (1 - γ3^2) * (1 - γ4^2) * γ5) := by
  have hS : 2 * γ0 * ((1/γ0 - γ0)/2) = 1 - γ0^2 := by field_simp
  have hK : 2 * γ0 * ((1/γ0 + γ0)/2) = 1 + γ0^2 := by field_simp
  obtain ⟨v1, v2, v3, v4, v5⟩ := coeff_values γ0 γ1 γ2 γ3 γ4 γ5 f0_0 f0_1 f0_2 f0_3 f0_4 f0_5 f1_0 f1_1 f1_2 f1_3 f1_4 f2_0 f2_1 f2_2 f2_3 f3_0 f3_1 f3_2 f4_0 f4_1 f5_0 h0_0 h1_0 h2_0 h3_0 h4_0 h5_0 h0_1 h0_2 h0_3 h0_4 h0_5 h1_1 h1_2 h1_3 h1_4 h2_1 h2_2 h2_3 h3_1 h3_2 h4_1
  rw [h0_0] at hr1 hr2 hr3 hr4 hr5
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · exact interval_1 _ _ γ0 γ1 γ2 γ3 γ4 γ5 I1 f0_1 hγ0 hS hK v1 hr1
  · exact interval_2 _ _ γ0 γ1 γ2 γ3 γ4 γ5 I1 I2 f0_1 f0_2 hγ0 hS hK v1 v2 hr1 hr2
  · exact interval_3 _ _ γ0 γ1 γ2 γ3 γ4 γ5 I1 I2 I3 f0_1 f0_2 f0_3 hγ0 hS hK v1 v2 v3 hr1 hr2 hr3
  · exact interval_4 _ _ γ0 γ1 γ2 γ3 γ4 γ5 I1 I2 I3 I4 f0_1 f0_2 f0_3 f0_4 hγ0 hS hK v1 v2 v3 v4 hr1 hr2 hr3 hr4
  · exact interval_5 _ _ γ0 γ1 γ2 γ3 γ4 γ5 I1 I2 I3 I4 I5 f0_1 f0_2 f0_3 f0_4 f0_5 hγ0 hS hK v1 v2 v3 v4 v5 hr1 hr2 hr3 hr4 hr5

end BoydF345A.SchurAlgebra5
