import GodelMonodromy.BoydTeam.T5.Rho
import GodelMonodromy.BoydTeam.T5.EnumRun7
import GodelMonodromy.BoydTeam.T5.EnumRun8

/-!
# T10b: the search row with d ≤ 8 proved in the kernel (T5)

AI-only (Lean team member T10b, integrator, 13 Dec 2026), unrefereed.  New file; edits nothing.

T5 re-did the search of `rigor_search.js` in the Lean kernel for every degree `d ≤ 8` (`T5.searchClass_le6`,
`searchClass7`, `searchClass8`; `decide +kernel`, soundness in `T5/Enum.lean`, `T5/EnumSplit.lean`).
`search_field_ge9` gives the search field of `BoydAssembly` from the certificate form of the search output for
`9 ≤ d ≤ 31` only.  (To be moved to `10 ≤ d` when T5's d = 9 lands.)
-/

namespace BoydTeam.T10b

open BoydAssembly BoydTeam.T5

/-- **`SearchClass d ρ_d` for every `1 ≤ d ≤ 8`, proved in the kernel by T5.** -/
theorem searchClass_le8 {d : ℕ} (h1 : 1 ≤ d) (h8 : d ≤ 8) : SearchClass d (rhoTab d) := by
  rcases Nat.lt_or_ge d 7 with h | h
  · exact searchClass_le6 h1 (by omega)
  · interval_cases d
    · exact searchClass7
    · exact searchClass8

/-- **The search field from certificates for `9 ≤ d ≤ 31`**; `d ≤ 8` is proved. -/
theorem search_field_ge9 {θ : ℝ} (hθ : θ ^ 3 = θ + 1)
    (H : ∀ d : ℕ, 9 ≤ d → d ≤ 31 → ∃ cert : List (List ℤ × Tag),
      CertOK d cert = true ∧ SearchComplete d (rhoTab d) (cert.map Prod.fst)) :
    ∀ d : ℕ, 1 ≤ d → d ≤ 31 → ∃ ρ : ℝ, 0 < ρ ∧ 1 ≤ (1 / ρ) ^ (2 * d) - 1 ∧
      0 ≤ ((1 / ρ) ^ (2 * d) - 1) ^ 3 - ((1 / ρ) ^ (2 * d) - 1) - 1 ∧ SearchOutput θ d ρ :=
  search_field hθ fun d h1 h31 => by
    rcases Nat.lt_or_ge d 9 with h | h
    · exact searchClass_le8 h1 (by omega)
    · obtain ⟨cert, hC, hL⟩ := H d h h31
      exact searchClass_of_cert cert hC hL

end BoydTeam.T10b

#print axioms BoydTeam.T10b.searchClass_le8
#print axioms BoydTeam.T10b.search_field_ge9
