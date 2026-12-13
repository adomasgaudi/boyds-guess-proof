import Mathlib
import GodelMonodromy.BoydTeam.T10.K2Glue
import GodelMonodromy.BoydTeam.T10.FRowG
import GodelMonodromy.BoydTeam.T2.Choosers
import GodelMonodromy.BoydTeam.T3.Affine5

/-!
# T10: certificate rows k = 2..5 fed by Schur chains (m ≤ 5)

AI-only (Lean team member T10, integrator, 12 Dec 2026), unrefereed.  New file; edits nothing.

* `CenAll5`, `affineAll5`: the centre `C_m` for every `1 ≤ m ≤ 5` (T2's `CenAll` for `m ≤ 4`, T3's `Cen5`), with
  the affine formula (T2 `affine1..4`, T3 `affine5`).
* `chooserRD5 Hs hk`: from a chooser of Schur chains (`T2.SchurChooser k`, `k ≤ 5`), one reduction datum per `P`
  (affine formula, slope, centre, `O_m = -I'_m` proved), and `chooserRD5_index`: `m ≤ k`.
* `K2Rest`, `FRowRest`: what is left of `K2RowInputs` / `FRowGInputs` once the datum is fixed — the stage list
  and the per-cell facts (program output and certificate lemma).
-/

namespace BoydTeam.T10

open Polynomial BoydAssembly BoydTeam.T2

noncomputable section

/-- The centre `C_m` for `1 ≤ m ≤ 5`. -/
def CenAll5 (m : ℕ) : ℝ → ℝ → (ℕ → ℝ) → ℝ := if m = 5 then BoydTeam.T3.Cen5 else CenAll m

theorem affineAll5 (m : ℕ) (h1 : 1 ≤ m) (h5 : m ≤ 5) :
    CenLocal m (CenAll5 m) ∧ AffineFormula m (CenAll5 m) := by
  by_cases h : m = 5
  · subst h; simp only [CenAll5, ite_true]; exact ⟨BoydTeam.T3.cenLocal5, BoydTeam.T3.affine5⟩
  · simp only [CenAll5, h, ite_false]; exact affineAll m h1 (by omega)

/-- The reduction datum of `P` from its Schur chains, for `m ≤ 5`. -/
def toRD5 {P : ℤ[X]} (R : SchurReductionData P) (h : R.m ≤ 5) : ReductionData P :=
  R.toRD (CenAll5 R.m) (affineAll5 R.m R.hm1 h).1 (affineAll5 R.m R.hm1 h).2

/-- Field `R` of `FRowGInputs θ k dmin` / `K2RowInputs θ dmin` from Schur chains, `k ≤ 5`. -/
def chooserRD5 {k : ℕ} (Hs : SchurChooser k) (hk : k ≤ 5) :
    ∀ P : ℤ[X], Admissible P → IsUnit (P.coeff 0) → ¬ Reciprocal P → kIn P = k → ReductionData P :=
  fun P hP hu hr hkP => toRD5 (Hs P hP hu hr hkP) (le_trans (Hs P hP hu hr hkP).hmk (hkP ▸ hk))

theorem chooserRD5_index {k : ℕ} (Hs : SchurChooser k) (hk : k ≤ 5) :
    ∀ P hP hu hr hkP, (chooserRD5 Hs hk P hP hu hr hkP).m ≤ k :=
  fun P hP hu hr hkP => hkP ▸ (Hs P hP hu hr hkP).hmk

/-- For `m ≤ 4` the datum agrees with T2's `toRD4` (same centre). -/
theorem toRD5_eq_toRD4 {P : ℤ[X]} (R : SchurReductionData P) (h : R.m ≤ 4) :
    toRD5 R (by omega) = R.toRD4 h := by
  unfold toRD5 SchurReductionData.toRD4
  have : CenAll5 R.m = CenAll R.m := by simp [CenAll5, show R.m ≠ 5 by omega]
  congr 1

/-- `K2Schur` for the k = 2 datum (from T2's `k2schur_toRD4`). -/
theorem chooserRD5_k2schur (Hs : SchurChooser 2) :
    ∀ P hP hu hr hkP, K2Schur (chooserRD5 Hs (by norm_num) P hP hu hr hkP) := by
  intro P hP hu hr hkP
  have h4 : (Hs P hP hu hr hkP).m ≤ 4 := le_trans (Hs P hP hu hr hkP).hmk (by omega)
  show K2Schur (toRD5 (Hs P hP hu hr hkP) _)
  rw [toRD5_eq_toRD4 _ h4]
  exact k2schur_toRD4 _ h4

/-- What remains of the k = 2 row once the reduction datum `R` is fixed: stage list, numerics, cover, the
program's acceptance, and the per-cell certificate bounds `sig O_n ≤ B(n, sig)` for that datum. -/
structure K2Rest (θ : ℝ) (dmin : ℕ) (R : K2Chooser) where
  stages : List K2Stage
  numerics : ∀ st ∈ stages, StageNumerics (st.toStage 0 0)
  accepted : ∀ st ∈ stages, K2Accepted st
  cover : ∀ d : ℕ, dmin ≤ d → ∃ st ∈ stages, st.slo ≤ 1 / (d : ℝ) ∧ 1 / (d : ℝ) ≤ st.shi
  obound : ∀ st ∈ stages, ∀ P hP hu hr hk,
    st.slo ≤ 1 / (P.natDegree : ℝ) → 1 / (P.natDegree : ℝ) ≤ st.shi →
    ¬ BoydIneq θ P → K2OBound st (R P hP hu hr hk)

def K2Rest.toK2 {θ : ℝ} {dmin : ℕ} {R : K2Chooser} (F : K2Rest θ dmin R)
    (hS : ∀ P hP hu hr hk, K2Schur (R P hP hu hr hk)) (hI : ∀ P hP hu hr hk, (R P hP hu hr hk).m ≤ 2) :
    K2RowInputs θ dmin :=
  ⟨R, hS, hI, F.stages, F.numerics, F.accepted, F.cover, F.obound⟩

/-- What remains of certificate row `k` once the reduction datum `R` is fixed: stage list (bounds per
`(m, sig)`), numerics, cover, and per cell: `sig O_m ≤ B(m, sig)` and acceptance in a mode of `Chain.Mode`. -/
structure FRowRest (θ : ℝ) (k dmin : ℕ)
    (R : ∀ P : ℤ[X], Admissible P → IsUnit (P.coeff 0) → ¬ Reciprocal P → kIn P = k → ReductionData P) where
  stages : List StageG
  numerics : ∀ st ∈ stages, StageNumerics (st.toStage 0 0) ∧ st.k = k
  cover : ∀ d : ℕ, dmin ≤ d → ∃ st ∈ stages, st.slo ≤ 1 / (d : ℝ) ∧ 1 / (d : ℝ) ≤ st.shi
  cells : ∀ st ∈ stages, ∀ P hP hu hr hk,
    st.slo ≤ 1 / (P.natDegree : ℝ) → 1 / (P.natDegree : ℝ) ≤ st.shi → ¬ BoydIneq θ P →
    CellsValid (st.toStage (R P hP hu hr hk).m (sigOf (R P hP hu hr hk))) P.natDegree (xOut P)
      (R P hP hu hr hk).m (sigOf (R P hP hu hr hk)) (((R P hP hu hr hk).S (R P hP hu hr hk).m : ℚ) : ℝ)
      ((R P hP hu hr hk).I (R P hP hu hr hk).m) ((R P hP hu hr hk).O (R P hP hu hr hk).m)

def FRowRest.toG {θ : ℝ} {k dmin : ℕ}
    {R : ∀ P : ℤ[X], Admissible P → IsUnit (P.coeff 0) → ¬ Reciprocal P → kIn P = k → ReductionData P}
    (F : FRowRest θ k dmin R) (hI : ∀ P hP hu hr hk, (R P hP hu hr hk).m ≤ k) : FRowGInputs θ k dmin :=
  ⟨R, hI, F.stages, F.numerics, F.cover, F.cells⟩

end

end BoydTeam.T10

#print axioms BoydTeam.T10.affineAll5
#print axioms BoydTeam.T10.chooserRD5_index
#print axioms BoydTeam.T10.chooserRD5_k2schur
