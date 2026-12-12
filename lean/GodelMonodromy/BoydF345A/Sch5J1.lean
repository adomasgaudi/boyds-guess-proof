import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Data.Real.Basic
import GodelMonodromy.BoydF345A.Sch5Defs

set_option maxHeartbeats 40000000
set_option maxRecDepth 200000

namespace BoydF345A.SchurAlgebra5

theorem jval_1 (γ0 γ1 γ2 γ3 γ4 γ5 I1 c1 : ℝ)
    (hc1 : c1 = -γ0^2*γ1 + γ1)
    (hr1 : (1 : ℝ) * c1 = I1 * γ0)
    : γ0^1 * I1 = -γ0^2*γ1 + γ1 := by
  subst c1
  have hJ1 : γ0^1 * I1 = -γ0^2*γ1 + γ1 := by linear_combination (-γ0^0) * hr1
  exact hJ1

end BoydF345A.SchurAlgebra5
