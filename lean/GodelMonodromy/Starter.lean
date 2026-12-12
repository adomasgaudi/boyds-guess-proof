import Mathlib
import GodelMonodromy.Defs.Starter

/-!
# Starter sketch (PROPOSAL.md §4)

Static vs revision-indexed liar, first with truth values in `ℂ` of norm 1,
then with Mathlib's `Circle`. Nothing beyond the proposal's starter.
-/

namespace GodelMonodromy

/-- Bivalent liar: no Boolean `b` equals its own negation. -/
theorem no_bool_liar : ¬ ∃ b : Bool, b = !b := by decide

/-- Static circle-valued liar (unit complex numbers): no `v` with `‖v‖ = 1`
is fixed by negation (rotation by π). -/
theorem no_static_liar (v : ℂ) (hv : ‖v‖ = 1) : v ≠ -v := by
  intro h
  have h0 : v = 0 := by linear_combination h / 2
  simp [h0] at hv

/-- Same statement with truth values in Mathlib's `Circle`. -/
theorem no_static_liar_circle (z : Circle) : (z : ℂ) ≠ -(z : ℂ) :=
  no_static_liar z (by simp)

/-- Each revision step negates (rotates by π). -/
theorem liar_revision_step (n : ℕ) :
    liarRevision (n + 1) = -liarRevision n := by
  simp [liarRevision, pow_succ]

end GodelMonodromy
