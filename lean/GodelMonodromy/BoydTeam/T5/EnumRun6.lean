import GodelMonodromy.BoydTeam.T5.EnumRun

/-!
# T5 / EnumRun6: d = 6 by the kernel (about 15 min), and the field `search` with d ≤ 6 proved

AI-written (Lean team member T5, 12 Dec 2026), unrefereed.
-/

namespace BoydTeam.T5

open BoydAssembly

set_option maxRecDepth 100000 in
theorem check6 : searchCheck 6 (pTab 6) 30 18 18 = true := by decide +kernel

/-- **`SearchClass d ρ_d` for `d ≤ 6`, proved in Lean.** -/
theorem searchClass_le6 {d : ℕ} (h1 : 1 ≤ d) (h6 : d ≤ 6) : SearchClass d (rhoTab d) := by
  rcases Nat.lt_or_ge d 6 with h | h
  · exact searchClass_le5 h1 (by omega)
  · have hd : d = 6 := by omega
    subst hd
    exact searchClass_of_check (by norm_num) (by norm_num) (pTab_pos (by norm_num) (by norm_num)) check6

/-- **The field `BoydAssembly.RowInputs.search`**, with the degrees `d ≤ 6` proved in Lean: only
`SearchClass d ρ_d` for `7 ≤ d ≤ 31` (the search program's output) remains a hypothesis. -/
theorem search_field_ge7 {θ : ℝ} (hθ : θ ^ 3 = θ + 1)
    (H : ∀ d : ℕ, 7 ≤ d → d ≤ 31 → SearchClass d (rhoTab d)) :
    ∀ d : ℕ, 1 ≤ d → d ≤ 31 → ∃ ρ : ℝ, 0 < ρ ∧ 1 ≤ (1 / ρ) ^ (2 * d) - 1 ∧
      0 ≤ ((1 / ρ) ^ (2 * d) - 1) ^ 3 - ((1 / ρ) ^ (2 * d) - 1) - 1 ∧ SearchOutput θ d ρ :=
  search_field hθ fun d h1 h31 => by
    rcases Nat.lt_or_ge d 7 with h | h
    · exact searchClass_le6 h1 (by omega)
    · exact H d h h31

end BoydTeam.T5

#print axioms BoydTeam.T5.searchClass_le6
#print axioms BoydTeam.T5.search_field_ge7
