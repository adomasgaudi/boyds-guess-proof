import GodelMonodromy.BoydTeam.T10b.AnnStageP
import GodelMonodromy.BoydTeam.T10b.RowsB
import GodelMonodromy.BoydTeam.T2.K3C.Stage35

/-!
# T2: row k = 3, stages whose certificate bounds are kernel-checked (AI-only, unrefereed, 13 Dec 2026)

For T10b's `doneO` list of row k = 3 (`CellsKB θ 3 (specsK3.drop 1) (certsK3.drop 1) doneA doneO`): for each stage
in `k3DoneO`, the field `obound` (`T10b.OBoundOn`) is PROVED, for every choice of split trees, from the stage theorem
`T2.K3C.S<d>.obound` (all certificates of the stage valid in the kernel, T6's pipeline), as T10b's `k2_31_obound`
does for k = 2.  The condition `n · L0 · s2 ≤ 1` holds because `n ≤ 3` and `s2 ≤ 1/d0 ≤ 1/35`.
-/

namespace BoydTeam.T2

open Polynomial BoydAssembly BoydTeam.T2.CertData BoydTeam.T10 BoydTeam.T10b

/-- `n · L0 · s2 ≤ 1` for `n ≤ 3`, `0 ≤ s2 ≤ 1/35`. -/
theorem nL0s2_le {n : ℕ} {s2 : ℚ} (hn : n ≤ 3) (hs : s2 ≤ 1 / 35) : (n : ℚ) * L0q * s2 ≤ 1 := by
  have hn' : (n : ℚ) ≤ 3 := by exact_mod_cast hn
  have hn0 : (0 : ℚ) ≤ n := Nat.cast_nonneg n
  unfold L0q
  rcases le_total s2 0 with h0 | h0
  · nlinarith
  · nlinarith

/-- Stage k3 d = 35 (`specsK3[4]`). -/
def k3sp35 : StageSpec := specsK3.getD 4 ⟨1, none, 1, 1⟩

theorem k3sp35_mem : k3sp35 ∈ specsK3.drop 1 := by simp [k3sp35, specsK3]

/-- **Stage k3 35: the certificate bounds on the actual outside sums** (all 12 certificates kernel-checked). -/
theorem k3_35_obound {θ : ℝ} (hθ : θ ^ 3 = θ + 1) (Ts : StageSpec → ℕ → ℕ → SplitTree) :
    OBoundOn θ 3 (specsK3.drop 1) (certsK3.drop 1) Ts k3sp35 := by
  intro P hP hu hr hk hB c hc a1 a2 a3 a4 n hn1 hn3 sg hsg
  obtain ⟨β0, hβ0, hmax, hL⟩ := L_lt_of_not_boyd hθ hP hu hB
  have hL' : (P.natDegree : ℝ) * Real.log ‖β0‖ < BoydTeam.T6.Raw.L0R := by
    rw [← BoydTeam.T6.L0q_cast]; exact hL
  have hs2 : c.s2 ≤ 1 / 35 := by
    have := s2_le_shi hc (by simp [k3sp35, specsK3, StageSpec.slo, StageSpec.shi, progSpec]; norm_num)
    simpa [k3sp35, specsK3, StageSpec.shi, progSpec] using this
  have key := K3C.S35.obound hP hu hr hβ0 hmax hL' hk a1 a2 a3 a4 hn1 hsg (nL0s2_le hn3 hs2)
  have hcs : certsOf (specsK3.drop 1) (certsK3.drop 1) k3sp35 = k3_35 := by rfl
  unfold progBQ
  rw [hcs]
  exact key

/-- The stages of row k = 3 whose certificate bounds are kernel-checked. -/
def k3DoneO : List StageSpec := [k3sp35]

/-- **`obound` of row k = 3 on every stage of `k3DoneO`.** -/
theorem k3_doneO {θ : ℝ} (hθ : θ ^ 3 = θ + 1) :
    ∀ Ts, ∀ sp ∈ k3DoneO, OBoundOn θ 3 (specsK3.drop 1) (certsK3.drop 1) Ts sp := by
  intro Ts sp hsp
  simp only [k3DoneO, List.mem_singleton] at hsp
  subst hsp
  exact k3_35_obound hθ Ts

end BoydTeam.T2

#print axioms BoydTeam.T2.k3_doneO
