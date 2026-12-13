import GodelMonodromy.BoydTeam.T5.Enum

/-!
# T5 / EnumRun: the search row for d = 1 … 5, checked by the Lean kernel

AI-written (Lean team member T5, 12 Dec 2026), unrefereed.

For each `d ≤ 5`, `searchCheck d p_d 30 (3d) nMax` (the search of `rigor_search.js`, transcribed in
`T5/EnumDefs.lean`, at the program's own scale `ρ_d = p_d / 2^30`, leaf tests up to `s_{3d}`, then
tags and `CertOK`) is evaluated by the kernel (`decide +kernel`; no `native_decide`, no new axiom).
With `searchClass_of_check` this proves `SearchClass d (rhoTab d)`: no external program is trusted
for these degrees.
-/

namespace BoydTeam.T5

set_option maxRecDepth 100000

theorem check1 : searchCheck 1 (pTab 1) 30 3 6 = true := by decide +kernel
theorem check2 : searchCheck 2 (pTab 2) 30 6 6 = true := by decide +kernel
theorem check3 : searchCheck 3 (pTab 3) 30 9 18 = true := by decide +kernel
theorem check4 : searchCheck 4 (pTab 4) 30 12 12 = true := by decide +kernel
theorem check5 : searchCheck 5 (pTab 5) 30 15 18 = true := by decide +kernel

theorem pTab_pos {d : ℕ} (h1 : 1 ≤ d) (h31 : d ≤ 31) : 0 < pTab d := by
  have := rho_ok_tab h1 h31
  simp only [rhoOK, Bool.and_eq_true, decide_eq_true_eq] at this
  exact this.1.1

/-- **`SearchClass d ρ_d` for `d ≤ 5`, proved in Lean** (kernel evaluation of the search). -/
theorem searchClass_le5 {d : ℕ} (h1 : 1 ≤ d) (h5 : d ≤ 5) : SearchClass d (rhoTab d) := by
  have hp := pTab_pos h1 (by omega)
  interval_cases d
  · exact searchClass_of_check (by norm_num) (by norm_num) hp check1
  · exact searchClass_of_check (by norm_num) (by norm_num) hp check2
  · exact searchClass_of_check (by norm_num) (by norm_num) hp check3
  · exact searchClass_of_check (by norm_num) (by norm_num) hp check4
  · exact searchClass_of_check (by norm_num) (by norm_num) hp check5

end BoydTeam.T5

#print axioms BoydTeam.T5.searchClass_le5
