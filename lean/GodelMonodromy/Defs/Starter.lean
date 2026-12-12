import Mathlib

/-!
# Definitions for the starter sketch (PROPOSAL.md §4) (no theorems here)

Shared by `Challenge/Starter.lean` and `GodelMonodromy/Starter.lean`.
-/

namespace GodelMonodromy

/-- Revision sequence of the liar with truth values `1` (true) and `-1` (false) in `ℂ`:
the value at stage `n` is `(-1)ⁿ`. -/
def liarRevision (n : ℕ) : ℂ := (-1) ^ n

end GodelMonodromy
