import GodelMonodromy.BoydClean.Reciprocal.Gaps

namespace BoydClean.Reciprocal

/-- Inside an open gap of the selected alternating system, in turns. -/
def GapEvent.Free : ℝ → List GapEvent → Bool → ℝ → Prop
  | _, [], _, _ => False
  | x, e :: es, b, u => (b = false ∧ x < u ∧ u < e.left) ∨
      Free e.right es (if ‖e.tip‖ = 1 then !b else b) u

end BoydClean.Reciprocal
