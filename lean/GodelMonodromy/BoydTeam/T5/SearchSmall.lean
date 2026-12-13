import GodelMonodromy.BoydTeam.T5.EnumRun7
import GodelMonodromy.BoydTeam.T5.EnumRun8
import GodelMonodromy.BoydTeam.T5.EnumRun9

/-!
# T5 / SearchSmall: the search row with d ≤ 9 proved inside Lean

AI-written (Lean team member T5, 13 Dec 2026), unrefereed.

For every degree `d ≤ 9`, `SearchClass d ρ_d` is a theorem: the search of `rigor_search.js` was
re-done by the Lean kernel (`decide +kernel` on the transcription `T5/EnumDefs.lean`, soundness in
`T5/Enum.lean`, `T5/EnumSplit.lean`).  For these degrees no external program is trusted.

`search_field_ge10` gives the field `BoydAssembly.RowInputs.search` from `SearchClass d ρ_d` for
`10 ≤ d ≤ 31` only (the search program's output for those degrees).
-/

namespace BoydTeam.T5

open BoydAssembly

/-- **`SearchClass d ρ_d` for every `d ≤ 9`, proved in Lean.** -/
theorem searchClass_le9 {d : ℕ} (h1 : 1 ≤ d) (h9 : d ≤ 9) : SearchClass d (rhoTab d) := by
  rcases Nat.lt_or_ge d 7 with h | h
  · exact searchClass_le6 h1 (by omega)
  · interval_cases d
    · exact searchClass7
    · exact searchClass8
    · exact searchClass9

/-- **The field `BoydAssembly.RowInputs.search`**, with `d ≤ 9` proved in Lean; the remaining
hypothesis is `SearchClass d ρ_d` for `10 ≤ d ≤ 31`. -/
theorem search_field_ge10 {θ : ℝ} (hθ : θ ^ 3 = θ + 1)
    (H : ∀ d : ℕ, 10 ≤ d → d ≤ 31 → SearchClass d (rhoTab d)) :
    ∀ d : ℕ, 1 ≤ d → d ≤ 31 → ∃ ρ : ℝ, 0 < ρ ∧ 1 ≤ (1 / ρ) ^ (2 * d) - 1 ∧
      0 ≤ ((1 / ρ) ^ (2 * d) - 1) ^ 3 - ((1 / ρ) ^ (2 * d) - 1) - 1 ∧ SearchOutput θ d ρ :=
  search_field hθ fun d h1 h31 => by
    rcases Nat.lt_or_ge d 10 with h | h
    · exact searchClass_le9 h1 (by omega)
    · exact H d h h31

end BoydTeam.T5

#print axioms BoydTeam.T5.searchClass_le9
#print axioms BoydTeam.T5.search_field_ge10
