import Mathlib
import GodelMonodromy.Defs.Starter

/-!
# Challenge (statements only): the proposal's starter sketch

Frozen statements; proofs are `sorry` on purpose and live in `GodelMonodromy/Starter.lean`.
These are sanity checks, not results (see FINDINGS F119).
-/

namespace GodelMonodromy

/-- No Boolean value equals its own negation. -/
theorem no_bool_liar : ¬ ∃ b : Bool, b = !b := by sorry

/-- No complex number of modulus 1 equals its own negative. -/
theorem no_static_liar (v : ℂ) (hv : ‖v‖ = 1) : v ≠ -v := by sorry

/-- No point of Mathlib's unit circle equals its own negative. -/
theorem no_static_liar_circle (z : Circle) : (z : ℂ) ≠ -(z : ℂ) := by sorry

/-- The liar's revision sequence `(-1)ⁿ` negates at every step. -/
theorem liar_revision_step (n : ℕ) :
    liarRevision (n + 1) = -liarRevision n := by sorry

end GodelMonodromy
