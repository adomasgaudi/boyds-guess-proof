import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Data.Real.Basic
import GodelMonodromy.BoydF345A.Sch5Defs
import GodelMonodromy.BoydF345A.Sch5J2
import GodelMonodromy.BoydF345A.Sch5K2

set_option maxHeartbeats 40000000
set_option maxRecDepth 200000

namespace BoydF345A.SchurAlgebra5

theorem interval_2 (S K γ0 γ1 γ2 γ3 γ4 γ5 I1 I2 c1 c2 : ℝ)
    (hγ0 : γ0 ≠ 0)
    (hS : 2 * γ0 * S = 1 - γ0^2)
    (hK : 2 * γ0 * K = 1 + γ0^2)
    (hc1 : c1 = -γ0^2*γ1 + γ1)
    (hc2 : c2 = γ0^3*γ1^2 + γ0^2*γ1^2*γ2 - γ0^2*γ2 - γ0*γ1^2 - γ1^2*γ2 + γ2)
    (hr1 : (1 : ℝ) * c1 = I1 * γ0)
    (hr2 : (2 : ℝ) * c2 = I1 * c1 + I2 * γ0)
    : I2 = C2 S K γ1 γ2 γ3 γ4 γ5 + 2 * 2 * S * (1 - γ1^2) * γ2 := by
  apply mul_left_cancel₀ (pow_ne_zero 2 hγ0)
  rw [jval_2 γ0 γ1 γ2 γ3 γ4 γ5 I1 I2 c1 c2 hc1 hc2 hr1 hr2, cert_2 S K γ0 γ1 γ2 γ3 γ4 γ5 hS hK]

end BoydF345A.SchurAlgebra5
