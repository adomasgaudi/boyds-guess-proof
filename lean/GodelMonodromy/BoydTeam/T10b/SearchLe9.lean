import GodelMonodromy.BoydTeam.T5.SearchSmall

/-!
# T10b: the search row with d ≤ 9 proved in the kernel (T5)

AI-only (Lean team member T10b, integrator, 13 Dec 2026), unrefereed.  New file; edits nothing.  Supersedes
`T10b/SearchLe8.lean`.

T5 re-did the search of `rigor_search.js` in the Lean kernel for every degree `d ≤ 9` (`T5.searchClass_le9`;
`decide +kernel`, soundness in `T5/Enum.lean`, `T5/EnumSplit.lean`).  `search_field_ge10c` gives the search field
of `BoydAssembly` from the certificate form of the search output for `10 ≤ d ≤ 31` only (T5's own
`search_field_ge10` takes the classification form `SearchClass`; the certificate form is the one documented in
VERIFY.md, and `T5.searchClass_of_cert` converts).
-/

namespace BoydTeam.T10b

open BoydAssembly BoydTeam.T5

/-- **The search field from certificates for `10 ≤ d ≤ 31`**; `d ≤ 9` is proved in the kernel. -/
theorem search_field_ge10c {θ : ℝ} (hθ : θ ^ 3 = θ + 1)
    (H : ∀ d : ℕ, 10 ≤ d → d ≤ 31 → ∃ cert : List (List ℤ × Tag),
      CertOK d cert = true ∧ SearchComplete d (rhoTab d) (cert.map Prod.fst)) :
    ∀ d : ℕ, 1 ≤ d → d ≤ 31 → ∃ ρ : ℝ, 0 < ρ ∧ 1 ≤ (1 / ρ) ^ (2 * d) - 1 ∧
      0 ≤ ((1 / ρ) ^ (2 * d) - 1) ^ 3 - ((1 / ρ) ^ (2 * d) - 1) - 1 ∧ SearchOutput θ d ρ :=
  search_field_ge10 hθ fun d h10 h31 => by
    obtain ⟨cert, hC, hL⟩ := H d h10 h31
    exact searchClass_of_cert cert hC hL

end BoydTeam.T10b

#print axioms BoydTeam.T5.searchClass_le9
#print axioms BoydTeam.T10b.search_field_ge10c
