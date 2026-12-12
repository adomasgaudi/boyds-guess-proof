import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Data.Real.Basic
import GodelMonodromy.BoydF345A.Sch5Defs

set_option maxHeartbeats 40000000
set_option maxRecDepth 200000

namespace BoydF345A.SchurAlgebra5

theorem cert_1 (S K γ0 γ1 γ2 γ3 γ4 γ5 : ℝ) (hS : 2 * γ0 * S = 1 - γ0^2) (hK : 2 * γ0 * K = 1 + γ0^2)
    : γ0^1 * (C1 S K γ1 γ2 γ3 γ4 γ5 + 2 * 1 * S * γ1) = -γ0^2*γ1 + γ1 := by
  unfold C1
  linear_combination (γ1) * hS + (0) * hK

end BoydF345A.SchurAlgebra5
