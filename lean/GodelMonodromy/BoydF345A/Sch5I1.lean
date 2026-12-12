import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Data.Real.Basic
import GodelMonodromy.BoydF345A.Sch5Defs
import GodelMonodromy.BoydF345A.Sch5J1
import GodelMonodromy.BoydF345A.Sch5K1

set_option maxHeartbeats 40000000
set_option maxRecDepth 200000

namespace BoydF345A.SchurAlgebra5

theorem interval_1 (S K γ0 γ1 γ2 γ3 γ4 γ5 I1 c1 : ℝ)
    (hγ0 : γ0 ≠ 0)
    (hS : 2 * γ0 * S = 1 - γ0^2)
    (hK : 2 * γ0 * K = 1 + γ0^2)
    (hc1 : c1 = -γ0^2*γ1 + γ1)
    (hr1 : (1 : ℝ) * c1 = I1 * γ0)
    : I1 = C1 S K γ1 γ2 γ3 γ4 γ5 + 2 * 1 * S * γ1 := by
  apply mul_left_cancel₀ (pow_ne_zero 1 hγ0)
  rw [jval_1 γ0 γ1 γ2 γ3 γ4 γ5 I1 c1 hc1 hr1, cert_1 S K γ0 γ1 γ2 γ3 γ4 γ5 hS hK]

end BoydF345A.SchurAlgebra5
