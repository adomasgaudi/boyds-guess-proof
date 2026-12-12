import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Data.Real.Basic
import GodelMonodromy.BoydF345A.Sch5Defs

set_option maxHeartbeats 40000000
set_option maxRecDepth 200000

namespace BoydF345A.SchurAlgebra5

theorem jval_2 (γ0 γ1 γ2 γ3 γ4 γ5 I1 I2 c1 c2 : ℝ)
    (hc1 : c1 = -γ0^2*γ1 + γ1)
    (hc2 : c2 = γ0^3*γ1^2 + γ0^2*γ1^2*γ2 - γ0^2*γ2 - γ0*γ1^2 - γ1^2*γ2 + γ2)
    (hr1 : (1 : ℝ) * c1 = I1 * γ0)
    (hr2 : (2 : ℝ) * c2 = I1 * c1 + I2 * γ0)
    : γ0^2 * I2 = γ0^4*γ1^2 + 2*γ0^3*γ1^2*γ2 - 2*γ0^3*γ2 - 2*γ0*γ1^2*γ2 + 2*γ0*γ2 - γ1^2 := by
  subst c1
  subst c2
  have hJ1 : γ0^1 * I1 = -γ0^2*γ1 + γ1 := by linear_combination (-γ0^0) * hr1
  have hJ2 : γ0^2 * I2 = γ0^4*γ1^2 + 2*γ0^3*γ1^2*γ2 - 2*γ0^3*γ2 - 2*γ0*γ1^2*γ2 + 2*γ0*γ2 - γ1^2 := by linear_combination (-γ0^1) * hr2 + (-(γ0^0) * (-γ0^2*γ1 + γ1)) * hJ1
  exact hJ2

end BoydF345A.SchurAlgebra5
