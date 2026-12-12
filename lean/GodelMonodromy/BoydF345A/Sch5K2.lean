import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Data.Real.Basic
import GodelMonodromy.BoydF345A.Sch5Defs

set_option maxHeartbeats 40000000
set_option maxRecDepth 200000

namespace BoydF345A.SchurAlgebra5

theorem cert_2 (S K γ0 γ1 γ2 γ3 γ4 γ5 : ℝ) (hS : 2 * γ0 * S = 1 - γ0^2) (hK : 2 * γ0 * K = 1 + γ0^2)
    : γ0^2 * (C2 S K γ1 γ2 γ3 γ4 γ5 + 2 * 2 * S * (1 - γ1^2) * γ2) = γ0^4*γ1^2 + 2*γ0^3*γ1^2*γ2 - 2*γ0^3*γ2 - 2*γ0*γ1^2*γ2 + 2*γ0*γ2 - γ1^2 := by
  unfold C2
  linear_combination (-2*K*γ0*γ1^2 - 2*γ0*γ1^2*γ2 + 2*γ0*γ2) * hS + (γ0^2*γ1^2 - γ1^2) * hK

end BoydF345A.SchurAlgebra5
