/-
T6 (AI-only, unrefereed, 13 Dec 2026).  The literal root tables equal the computed ones (`rootTab_eq`), checked
by the kernel in 14 declarations of 10 values of q each.
-/
import GodelMonodromy.BoydTeam.T6.CellCheck

namespace BoydTeam.T6

/-- Agreement of the literal and the computed table at `q`. -/
def tabOKB (q : ℕ) : Bool :=
  match litTab q with
  | none => true
  | some l => decide (l = rootTabC q)

set_option maxRecDepth 100000
set_option maxHeartbeats 0
set_option Elab.async false

theorem tabOK_0 : (List.range' 0 10).all tabOKB = true := by decide +kernel
theorem tabOK_1 : (List.range' 10 10).all tabOKB = true := by decide +kernel
theorem tabOK_2 : (List.range' 20 10).all tabOKB = true := by decide +kernel
theorem tabOK_3 : (List.range' 30 10).all tabOKB = true := by decide +kernel
theorem tabOK_4 : (List.range' 40 10).all tabOKB = true := by decide +kernel
theorem tabOK_5 : (List.range' 50 10).all tabOKB = true := by decide +kernel
theorem tabOK_6 : (List.range' 60 10).all tabOKB = true := by decide +kernel
theorem tabOK_7 : (List.range' 70 10).all tabOKB = true := by decide +kernel
theorem tabOK_8 : (List.range' 80 10).all tabOKB = true := by decide +kernel
theorem tabOK_9 : (List.range' 90 10).all tabOKB = true := by decide +kernel
theorem tabOK_10 : (List.range' 100 10).all tabOKB = true := by decide +kernel
theorem tabOK_11 : (List.range' 110 10).all tabOKB = true := by decide +kernel
theorem tabOK_12 : (List.range' 120 10).all tabOKB = true := by decide +kernel
theorem tabOK_13 : (List.range' 130 10).all tabOKB = true := by decide +kernel

theorem tabOK_all (q : ℕ) (hq : q < 140) : tabOKB q = true := by
  have hs : ∀ k < 14, (List.range' (10 * k) 10).all tabOKB = true := by
    intro k hk
    have : k = 0 ∨ k = 1 ∨ k = 2 ∨ k = 3 ∨ k = 4 ∨ k = 5 ∨ k = 6 ∨ k = 7 ∨ k = 8 ∨ k = 9 ∨ k = 10 ∨
      k = 11 ∨ k = 12 ∨ k = 13 := by omega
    rcases this with h | h | h | h | h | h | h | h | h | h | h | h | h | h <;> subst h
    exacts [tabOK_0, tabOK_1, tabOK_2, tabOK_3, tabOK_4, tabOK_5, tabOK_6, tabOK_7, tabOK_8, tabOK_9,
      tabOK_10, tabOK_11, tabOK_12, tabOK_13]
  have h := hs (q / 10) (by omega)
  apply List.all_eq_true.mp h
  rw [List.mem_range']
  refine ⟨q % 10, by omega, by omega⟩

theorem rootTab_eq (q : ℕ) : rootTab q = rootTabC q := by
  unfold rootTab
  split
  · rename_i l hl
    by_cases hq : q < 140
    · have h := tabOK_all q hq
      unfold tabOKB at h
      rw [hl] at h
      exact of_decide_eq_true h
    · unfold litTab at hl
      rw [if_neg (show ¬ q < 131 by omega)] at hl
      exact absurd hl (by simp)
  · rfl

end BoydTeam.T6

#print axioms BoydTeam.T6.rootTab_eq
