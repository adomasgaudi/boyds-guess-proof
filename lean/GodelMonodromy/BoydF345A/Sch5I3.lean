import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Data.Real.Basic
import GodelMonodromy.BoydF345A.Sch5Defs
import GodelMonodromy.BoydF345A.Sch5J3
import GodelMonodromy.BoydF345A.Sch5K3

set_option maxHeartbeats 40000000
set_option maxRecDepth 200000

namespace BoydF345A.SchurAlgebra5

theorem interval_3 (S K γ0 γ1 γ2 γ3 γ4 γ5 I1 I2 I3 c1 c2 c3 : ℝ)
    (hγ0 : γ0 ≠ 0)
    (hS : 2 * γ0 * S = 1 - γ0^2)
    (hK : 2 * γ0 * K = 1 + γ0^2)
    (hc1 : c1 = -γ0^2*γ1 + γ1)
    (hc2 : c2 = γ0^3*γ1^2 + γ0^2*γ1^2*γ2 - γ0^2*γ2 - γ0*γ1^2 - γ1^2*γ2 + γ2)
    (hc3 : c3 = -γ0^4*γ1^3 - 2*γ0^3*γ1^3*γ2 + 2*γ0^3*γ1*γ2 - γ0^2*γ1^3*γ2^2 + γ0^2*γ1^3 - γ0^2*γ1^2*γ2^2*γ3 + γ0^2*γ1^2*γ3 + γ0^2*γ1*γ2^2 + γ0^2*γ2^2*γ3 - γ0^2*γ3 + 2*γ0*γ1^3*γ2 - 2*γ0*γ1*γ2 + γ1^3*γ2^2 + γ1^2*γ2^2*γ3 - γ1^2*γ3 - γ1*γ2^2 - γ2^2*γ3 + γ3)
    (hr1 : (1 : ℝ) * c1 = I1 * γ0)
    (hr2 : (2 : ℝ) * c2 = I1 * c1 + I2 * γ0)
    (hr3 : (3 : ℝ) * c3 = I1 * c2 + I2 * c1 + I3 * γ0)
    : I3 = C3 S K γ1 γ2 γ3 γ4 γ5 + 2 * 3 * S * (1 - γ1^2) * (1 - γ2^2) * γ3 := by
  apply mul_left_cancel₀ (pow_ne_zero 3 hγ0)
  rw [jval_3 γ0 γ1 γ2 γ3 γ4 γ5 I1 I2 I3 c1 c2 c3 hc1 hc2 hc3 hr1 hr2 hr3, cert_3 S K γ0 γ1 γ2 γ3 γ4 γ5 hS hK]

end BoydF345A.SchurAlgebra5
