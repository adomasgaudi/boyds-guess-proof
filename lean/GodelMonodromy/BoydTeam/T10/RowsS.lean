import Mathlib
import GodelMonodromy.BoydTeam.T10.RowsA
import GodelMonodromy.BoydTeam.T2.StageData

/-!
# T10: rows k = 2..5 over the LOGGED stage lists (T2's `StageData`)

AI-only (Lean team member T10, integrator, 12 Dec 2026), unrefereed.  New file; edits nothing.

T2's `specsK2 .. specsK5` are the stage lists of the "PROOF OK … (Arb-proved only)" runs, with well-formedness
(`wf_K*`) and the cover of all degrees (`cover_K*`) checked by the kernel.  Here the stage list, `wf` and `cover`
of `AFRowRest` / `K2ARest` are filled from them, so what remains of a row is only:
* `Ts`: the split tree of each grid cell (no split = `.leaf`; the adaptive runs did not log their trees),
* `Bs`: the cell bounds `B(m, sig)` computed by the program from the certificates,
* the per-cell facts: program acceptance and certificate bounds (`cells`; for k = 2 `accepted`, `obound`).
-/

namespace BoydTeam.T10

open Polynomial BoydAssembly BoydTeam.T2

noncomputable section

/-- Remaining per-cell data and facts of row `k` over the stage list `specs`. -/
structure CellsK (θ : ℝ) (k : ℕ) (specs : List StageSpec)
    (R : ∀ P : ℤ[X], Admissible P → IsUnit (P.coeff 0) → ¬ Reciprocal P → kIn P = k → ReductionData P) where
  Ts : StageSpec → ℕ → ℕ → SplitTree
  Bs : StageSpec → CellQ → ℕ → ℝ → ℝ
  cells : ∀ st ∈ stagesA specs Ts Bs, ∀ P hP hu hr hk,
    (st.1 : ℝ) ≤ 1 / (P.natDegree : ℝ) → 1 / (P.natDegree : ℝ) ≤ (st.2.1 : ℝ) → ¬ BoydIneq θ P →
    ACellsValid (PStage.st k st) P.natDegree (xOut P)
      (R P hP hu hr hk).m (sigOf (R P hP hu hr hk)) (((R P hP hu hr hk).S (R P hP hu hr hk).m : ℚ) : ℝ)
      ((R P hP hu hr hk).I (R P hP hu hr hk).m) ((R P hP hu hr hk).O (R P hP hu hr hk).m)

def CellsK.toRest {θ : ℝ} {k : ℕ} {specs : List StageSpec}
    {R : ∀ P : ℤ[X], Admissible P → IsUnit (P.coeff 0) → ¬ Reciprocal P → kIn P = k → ReductionData P}
    (C : CellsK θ k specs R) {dmin0 D : ℕ} (hwf : specs.all (StageSpec.wfB k) = true)
    (hc : coverB specs dmin0 D = true) (dmin : ℕ) (hd : dmin0 ≤ dmin) : AFRowRest θ k dmin R where
  stages := stagesA specs C.Ts C.Bs
  wf := stagesA_wf hwf C.Ts C.Bs
  cover := fun d h => stagesA_cover hwf hc C.Ts C.Bs d (le_trans hd h)
  cells := C.cells

/-- Remaining per-cell data and facts of the k = 2 row over the stage list `specs`. -/
structure CellsK2 (θ : ℝ) (specs : List StageSpec) (R : K2Chooser) where
  Ts : StageSpec → ℕ → ℕ → SplitTree
  Bs : StageSpec → CellQ → ℕ → ℝ → ℝ
  accepted : ∀ st ∈ stagesA specs Ts Bs, ∀ c, (PStage.st 2 st).mem c →
    K2Accept ((PStage.st 2 st).sh c) (c.x2 : ℝ) ((PStage.st 2 st).B c)
  obound : ∀ st ∈ stagesA specs Ts Bs, ∀ P hP hu hr hk,
    (st.1 : ℝ) ≤ 1 / (P.natDegree : ℝ) → 1 / (P.natDegree : ℝ) ≤ (st.2.1 : ℝ) → ¬ BoydIneq θ P →
    ∀ c, (PStage.st 2 st).mem c → (c.s1 : ℝ) ≤ 1 / (P.natDegree : ℝ) → 1 / (P.natDegree : ℝ) ≤ c.s2 →
      (c.x1 : ℝ) ≤ xOut P → xOut P ≤ c.x2 →
      ∀ n, 1 ≤ n → n ≤ 2 → ∀ sg : ℝ, (sg = 1 ∨ sg = -1) → sg * (R P hP hu hr hk).O n ≤ (PStage.st 2 st).B c n sg

def CellsK2.toRest {θ : ℝ} {specs : List StageSpec} {R : K2Chooser} (C : CellsK2 θ specs R) {dmin0 D : ℕ}
    (hwf : specs.all (StageSpec.wfB 2) = true) (hc : coverB specs dmin0 D = true) (dmin : ℕ) (hd : dmin0 ≤ dmin) :
    K2ARest θ dmin R where
  stages := stagesA specs C.Ts C.Bs
  wf := stagesA_wf hwf C.Ts C.Bs
  cover := fun d h => stagesA_cover hwf hc C.Ts C.Bs d (le_trans hd h)
  accepted := C.accepted
  obound := C.obound

end

end BoydTeam.T10
