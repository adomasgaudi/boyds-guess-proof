import Mathlib
import GodelMonodromy.BoydTeam.T10b.RowsB
import GodelMonodromy.BoydTeam.T10b.AnnStageP
import GodelMonodromy.BoydTeam.T6.Stage31

/-!
# T10b: stage k = 2, d = 31..41: the certificate bounds checked by the kernel (T6)

AI-only (Lean team member T10b, integrator, 13 Dec 2026), unrefereed.  New file; edits nothing.

T6 checked the 16 certificates of stage k2 31–41 (`k2_d31.json`, T2's `k2_31_41`) in the kernel
(`T6.S31.all_valid`: Lemma (C0)–(C2) for each) and derived the program's cell bound for the actual outside sums:
`T6.S31.obound`: `sg · Oout P n ≤ cellBQstd k2_31_41 2 s1 s2 x1 x2 n sg` on every cell containing `(1/d, xOut P)`,
when `n · L0 · s2 ≤ 1`.  `k2_31_obound` turns this into the field `obound` of row k = 2 on that stage
(`OBoundOn`, for any split trees): the condition `n L0 s2 ≤ 1` holds because `n ≤ 2` and `s2 ≤ 1/31`.
-/

namespace BoydTeam.T10b

open Polynomial BoydAssembly BoydTeam.T2 BoydTeam.T2.CertData BoydTeam.T10

/-- The stage k2 31–41. -/
def sp31 : StageSpec := specsK2.getD 3 ⟨1, none, 1, 1⟩

theorem sp31_eq : sp31 = progSpec 31 (some 41) := rfl

/-- **Stage k2 31–41: the certificate bounds on the actual outside sums** (kernel-checked certificates, T6). -/
theorem k2_31_obound {θ : ℝ} (hθ : θ ^ 3 = θ + 1) (Ts : StageSpec → ℕ → ℕ → SplitTree) :
    OBoundOn θ 2 (specsK2.drop 3) (certsK2.drop 3) Ts sp31 := by
  intro P hP hu hr hk hB c hc a1 a2 a3 a4 n hn1 hn2 sg hsg
  obtain ⟨β0, hβ0, hmax, hL⟩ := L_lt_of_not_boyd hθ hP hu hB
  have hL' : (P.natDegree : ℝ) * Real.log ‖β0‖ < BoydTeam.T6.Raw.L0R := by
    have e : BoydTeam.T6.Raw.L0R = ((L0q : ℚ) : ℝ) := by
      unfold BoydTeam.T6.Raw.L0R L0q; push_cast; ring
    rw [e]; exact hL
  have hs2 : c.s2 ≤ 1 / 31 := by
    have := s2_le_shi hc (by simp [sp31_eq, StageSpec.slo, StageSpec.shi, progSpec]; norm_num)
    simpa [sp31_eq, StageSpec.shi, progSpec] using this
  have hy : (n : ℚ) * L0q * c.s2 ≤ 1 := by
    have hn : (n : ℚ) ≤ 2 := by exact_mod_cast hn2
    have hn0 : (0 : ℚ) ≤ n := Nat.cast_nonneg n
    unfold L0q
    rcases le_total c.s2 0 with h0 | h0
    · nlinarith
    · nlinarith
  have key := BoydTeam.T6.S31.obound hP hu hr hβ0 hmax hL' hk a1 a2 a3 a4 hn1 hsg hy
  have hcs : certsOf (specsK2.drop 3) (certsK2.drop 3) sp31 = k2_31_41 := by rfl
  unfold progBQ
  rw [hcs]
  exact key

theorem sp31_mem : sp31 ∈ specsK2.drop 3 := by
  simp [sp31, specsK2]

/-- The stages of row k = 2 whose certificate bounds are kernel-checked. -/
def k2DoneO : List StageSpec := [sp31]

theorem k2_doneO {θ : ℝ} (hθ : θ ^ 3 = θ + 1) :
    ∀ Ts, ∀ sp ∈ k2DoneO, OBoundOn θ 2 (specsK2.drop 3) (certsK2.drop 3) Ts sp := by
  intro Ts sp hsp
  simp only [k2DoneO, List.mem_singleton] at hsp
  subst hsp
  exact k2_31_obound hθ Ts

end BoydTeam.T10b

#print axioms BoydTeam.T10b.k2_31_obound
#print axioms BoydTeam.T10b.k2_doneO
