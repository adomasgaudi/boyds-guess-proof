import Mathlib
import GodelMonodromy.BoydTeam.T10.Rows
import GodelMonodromy.BoydTeam.T2.Adaptive
import GodelMonodromy.BoydTeam.T1.NoUnimodular

/-!
# T10: rows k = 2..5 over the programs' stages (T2's adaptive cell model)

AI-only (Lean team member T10, integrator, 12 Dec 2026), unrefereed.  New file; edits nothing.

T2's `progStage k slo shi ns nx T B` is exactly the cell family of `unified/spec_region.py` (uniform grid, each
grid cell refined by a split tree `T i j`, `sh = R(sinh_up(x2))` per leaf), with the cover lemma and the
`sinh` bounds PROVED (`progStage_covers`, `progStage_sh`) and `L0`, `p2` the programs' rationals.

* `AFRowRest θ k dmin R`: T2's `AFRowInputs` with the reduction datum `R` fixed (so that `R := chooserRD5 S_k`
  records that the datum comes from Schur chains with the PROVED affine formula).
* `K2ARest θ dmin R`: the k = 2 row over program stages, with the per-cell condition split into the program's
  acceptance test `K2Accept` (output of `spec_region.py`) and the certificate bounds `sig O_n ≤ B(n, sig)`;
  `K2ARest.toAF` PROVES the per-cell `Mode` from these (`mode_k2`), given the Schur closed forms and `m ≤ 2`.
-/

namespace BoydTeam.T10

open Polynomial BoydAssembly BoydF345Chain BoydTeam.T2

noncomputable section

/-- A program stage: `(slo, shi, ns, nx, split trees T, per-leaf bounds B)`. -/
abbrev PStage : Type := ℚ × ℚ × ℕ × ℕ × (ℕ → ℕ → SplitTree) × (CellQ → ℕ → ℝ → ℝ)

/-- The cell family of a program stage for row `k`. -/
abbrev PStage.st (k : ℕ) (s : PStage) : AStage := progStage k s.1 s.2.1 s.2.2.1 s.2.2.2.1 s.2.2.2.2.1 s.2.2.2.2.2

/-- What remains of certificate row `k` (adaptive program stages) once the reduction datum `R` is fixed:
the stage list, well-formedness (`ns, nx > 0`, `0 ≤ slo ≤ shi`, `k · shi ≤ 1`: rational comparisons), the cover
of the degrees `d ≥ dmin`, and per leaf containing a counterexample: `sig O_m ≤ B(m, sig)` and acceptance in a
mode of `Chain.Mode` (program output + certificate lemma). -/
structure AFRowRest (θ : ℝ) (k dmin : ℕ)
    (R : ∀ P : ℤ[X], Admissible P → IsUnit (P.coeff 0) → ¬ Reciprocal P → kIn P = k → ReductionData P) where
  stages : List PStage
  wf : ∀ st ∈ stages, 0 < st.2.2.1 ∧ 0 < st.2.2.2.1 ∧ 0 ≤ st.1 ∧ st.1 ≤ st.2.1 ∧ (k : ℚ) * st.2.1 ≤ 1
  cover : ∀ d : ℕ, dmin ≤ d → ∃ st ∈ stages, (st.1 : ℝ) ≤ 1 / (d : ℝ) ∧ 1 / (d : ℝ) ≤ (st.2.1 : ℝ)
  cells : ∀ st ∈ stages, ∀ P hP hu hr hk,
    (st.1 : ℝ) ≤ 1 / (P.natDegree : ℝ) → 1 / (P.natDegree : ℝ) ≤ (st.2.1 : ℝ) → ¬ BoydIneq θ P →
    ACellsValid (PStage.st k st) P.natDegree (xOut P)
      (R P hP hu hr hk).m (sigOf (R P hP hu hr hk)) (((R P hP hu hr hk).S (R P hP hu hr hk).m : ℚ) : ℝ)
      ((R P hP hu hr hk).I (R P hP hu hr hk).m) ((R P hP hu hr hk).O (R P hP hu hr hk).m)

def AFRowRest.toAF {θ : ℝ} {k dmin : ℕ}
    {R : ∀ P : ℤ[X], Admissible P → IsUnit (P.coeff 0) → ¬ Reciprocal P → kIn P = k → ReductionData P}
    (F : AFRowRest θ k dmin R) : AFRowInputs θ k dmin :=
  ⟨R, F.stages, F.wf, F.cover, F.cells⟩

/-- The k = 2 row over program stages.  In plain terms: the stage list and its well-formedness, the cover of
`d ≥ dmin`; `accepted`: every leaf passes the program's k = 2 test `K2Accept` (output of `spec_region.py`);
`obound`: on the leaf of a counterexample, `sig O_n ≤ B(n, sig)` for `n = 1, 2`, both signs (certificate lemma). -/
structure K2ARest (θ : ℝ) (dmin : ℕ) (R : K2Chooser) where
  stages : List PStage
  wf : ∀ st ∈ stages, 0 < st.2.2.1 ∧ 0 < st.2.2.2.1 ∧ 0 ≤ st.1 ∧ st.1 ≤ st.2.1 ∧ (2 : ℚ) * st.2.1 ≤ 1
  cover : ∀ d : ℕ, dmin ≤ d → ∃ st ∈ stages, (st.1 : ℝ) ≤ 1 / (d : ℝ) ∧ 1 / (d : ℝ) ≤ (st.2.1 : ℝ)
  accepted : ∀ st ∈ stages, ∀ c, (PStage.st 2 st).mem c →
    K2Accept ((PStage.st 2 st).sh c) (c.x2 : ℝ) ((PStage.st 2 st).B c)
  obound : ∀ st ∈ stages, ∀ P hP hu hr hk,
    (st.1 : ℝ) ≤ 1 / (P.natDegree : ℝ) → 1 / (P.natDegree : ℝ) ≤ (st.2.1 : ℝ) → ¬ BoydIneq θ P →
    ∀ c, (PStage.st 2 st).mem c → (c.s1 : ℝ) ≤ 1 / (P.natDegree : ℝ) → 1 / (P.natDegree : ℝ) ≤ c.s2 →
      (c.x1 : ℝ) ≤ xOut P → xOut P ≤ c.x2 →
      ∀ n, 1 ≤ n → n ≤ 2 → ∀ sg : ℝ, (sg = 1 ∨ sg = -1) → sg * (R P hP hu hr hk).O n ≤ (PStage.st 2 st).B c n sg

/-- **k = 2: program acceptance ⟹ per-leaf modes** (uses `mode_k2`). -/
def K2ARest.toAF {θ : ℝ} {dmin : ℕ} {R : K2Chooser} (F : K2ARest θ dmin R)
    (hS : ∀ P hP hu hr hk, K2Schur (R P hP hu hr hk)) (hI : ∀ P hP hu hr hk, (R P hP hu hr hk).m ≤ 2) :
    AFRowInputs θ 2 dmin where
  R := R
  stages := F.stages
  wf := F.wf
  cover := F.cover
  cells := by
    intro st hst P hP hu hr hk hlo hhi hB c hc a1 a2 a3 a4
    obtain ⟨β0, hβ0, hmax⟩ := exists_max_root hP
    have hx0 := xOut_pos hβ0 (one_le_max hP hu hmax) (BoydTeam.T1.noUnimodularInput P hP hr)
    have hO := F.obound st hst P hP hu hr hk hlo hhi hB c hc a1 a2 a3 a4
    refine ⟨hO _ (R P hP hu hr hk).hm1 (hI P hP hu hr hk) _ (sigOf_spec _).1, ?_⟩
    exact mode_k2 _ (hS P hP hu hr hk) (hI P hP hu hr hk) hx0 a4 hO (F.accepted st hst c hc)

end

end BoydTeam.T10

#print axioms BoydTeam.T10.K2ARest.toAF
