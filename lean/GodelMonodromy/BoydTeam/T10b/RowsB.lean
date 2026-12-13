import Mathlib
import GodelMonodromy.BoydTeam.T10b.Stage3Bridge

/-!
# T10b: a row hypothesis from which kernel-checked stages are removed, for acceptance AND certificate bounds

AI-only (Lean team member T10b, integrator, 13 Dec 2026), unrefereed.  New file; edits nothing.

`CellsKB θ k specs certs doneA doneO` is `T10.CellsKP` with two lists of stages taken out:
* `accepted` (the program's acceptance test) is asked only for the stages NOT in `doneA` (these use the program's
  uniform grid, no split; their acceptance is checked by the kernel, T7);
* `obound` (the certificate bounds on the actual `Oout P n`) is asked only for the stages NOT in `doneO` (their
  certificates are checked by the kernel, T6).
`CellsKB.toP` (PROVED) gives `CellsKP` from proofs for the two lists.  The proof for `doneO` may use
`θ³ = θ + 1` (needed for `d · log house(P) < L0`) and must hold for every choice of split trees.
-/

namespace BoydTeam.T10b

open Polynomial BoydAssembly BoydTeam.T2 BoydTeam.T10 BoydF345Chain

noncomputable section

/-- The certificate-bound statement of `CellsKP.obound` for one stage and given split trees. -/
def OBoundOn (θ : ℝ) (k : ℕ) (specs : List StageSpec) (certs : List (List CertRaw))
    (Ts : StageSpec → ℕ → ℕ → SplitTree) (sp : StageSpec) : Prop :=
  ∀ P : ℤ[X], Admissible P → IsUnit (P.coeff 0) → ¬ Reciprocal P → kIn P = k →
    ¬ BoydIneq θ P → ∀ c, progMem k sp.slo sp.shi sp.ns sp.nx (Ts sp) c →
      (c.s1 : ℝ) ≤ 1 / (P.natDegree : ℝ) → 1 / (P.natDegree : ℝ) ≤ c.s2 →
      (c.x1 : ℝ) ≤ xOut P → xOut P ≤ c.x2 →
      ∀ n, 1 ≤ n → n ≤ k → ∀ sg : ℤ, (sg = 1 ∨ sg = -1) →
        (sg : ℝ) * BoydTeam.T4.Oout P n ≤ progBQ k specs certs sp c n sg

/-- Remaining hypothesis of row `k` with kernel-checked stages removed (see the module docstring). -/
structure CellsKB (θ : ℝ) (k : ℕ) (specs : List StageSpec) (certs : List (List CertRaw))
    (doneA doneO : List StageSpec) where
  Ts : StageSpec → ℕ → ℕ → SplitTree
  accepted : ∀ sp ∈ specs, sp ∉ doneA → ∀ c, progMem k sp.slo sp.shi sp.ns sp.nx (Ts sp) c →
    LeafAccept k (Rup (sinhUpQ c.x2)) c.x1 c.x2 (progBQ k specs certs sp c)
  obound : ∀ sp ∈ specs, sp ∉ doneO → OBoundOn θ k specs certs (tsC doneA Ts) sp

/-- **Checked stages + the rest ⟹ `CellsKP`** (PROVED). -/
def CellsKB.toP {θ : ℝ} {k : ℕ} {specs : List StageSpec} {certs : List (List CertRaw)}
    {doneA doneO : List StageSpec} (F : CellsKB θ k specs certs doneA doneO)
    (hA : ∀ sp ∈ doneA, ∀ c, progMem k sp.slo sp.shi sp.ns sp.nx (fun _ _ => SplitTree.leaf) c →
      LeafAccept k (Rup (sinhUpQ c.x2)) c.x1 c.x2 (progBQ k specs certs sp c))
    (hO : ∀ Ts, ∀ sp ∈ doneO, OBoundOn θ k specs certs Ts sp) :
    CellsKP θ k specs certs where
  Ts := tsC doneA F.Ts
  accepted := by
    intro sp hsp c hc
    by_cases h : sp ∈ doneA
    · simp only [tsC, h, ite_true] at hc
      exact hA sp h c hc
    · simp only [tsC, h, ite_false] at hc
      exact F.accepted sp hsp h c hc
  obound := by
    intro sp hsp
    by_cases h : sp ∈ doneO
    · exact hO _ sp h
    · exact F.obound sp hsp h

/-- The upper end of a cell's `s`-range is at most the stage's `s_hi`. -/
theorem s2_le_shi {k : ℕ} {slo shi : ℚ} {ns nx : ℕ} {T : ℕ → ℕ → SplitTree} {c : CellQ}
    (hc : progMem k slo shi ns nx T c) (hlh : slo ≤ shi) : c.s2 ≤ shi := by
  obtain ⟨i, hi, j, -, -, h2, -⟩ := hc
  rw [h2]
  unfold s2Q
  have hns : (0 : ℚ) < ns := by exact_mod_cast (lt_of_le_of_lt (Nat.zero_le i) hi)
  have hi' : (i : ℚ) + 1 ≤ ns := by exact_mod_cast hi
  have key : (shi - slo) * ((i : ℚ) + 1) ≤ (shi - slo) * ns := mul_le_mul_of_nonneg_left hi' (by linarith)
  have : (shi - slo) * ((i : ℚ) + 1) / ns ≤ shi - slo := by
    rw [div_le_iff₀ hns]; linarith
  linarith

end

end BoydTeam.T10b

#print axioms BoydTeam.T10b.CellsKB.toP
#print axioms BoydTeam.T10b.s2_le_shi
