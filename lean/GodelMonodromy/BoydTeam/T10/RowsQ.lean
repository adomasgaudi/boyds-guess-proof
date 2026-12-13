import Mathlib
import GodelMonodromy.BoydTeam.T10.RowsS
import GodelMonodromy.BoydTeam.T7.Region3Std
import GodelMonodromy.BoydTeam.T2.CertDataK2
import GodelMonodromy.BoydTeam.T2.CertDataK4
import GodelMonodromy.BoydTeam.T2.CertDataK5

/-!
# T10: the per-cell bounds fixed to the programs' own bounds (audit suggestion §18)

AI-only (Lean team member T10, integrator, 12 Dec 2026), unrefereed.  New file; edits nothing.

In `CellsK` / `CellsK2` the cell bounds `Bs` were free data ("there exist bounds such that …").  Here they are
FIXED to the bounds the programs compute: `B(c, n, sig) = cellBQstd certs k s1 s2 x1 x2 n sig` (T7's
exact-rational transcription of `spec_region.cell_B`, standard certificates only: rounded-up minimum of the trivial bound `2 n shc_up(n L0 s2) x2` and the
corner maxima of the stage's Arb-proved certificates with the same `(n, sig)` and `s2·d0 ≤ 1`), with the
certificate lists `certsK2 .. certsK5` (T2's transcription of the certificate files, aligned with the stage lists
`specsK2 .. specsK5`).  So the remaining per-cell hypotheses speak about explicit rationals that a reader can
recompute.  Only the split trees `Ts` remain free data (the adaptive runs did not log them).
-/

namespace BoydTeam.T10

open Polynomial BoydAssembly BoydTeam.T2 BoydTeam.T2.CertData

noncomputable section

/-- Equality of stage specs, as a Boolean. -/
def specEqB (a b : StageSpec) : Bool := a.d0 == b.d0 && a.d1 == b.d1 && a.ns == b.ns && a.nx == b.nx

/-- The certificate list of a stage (looked up in the aligned lists `specs`, `certs`). -/
def certsOf (specs : List StageSpec) (certs : List (List CertRaw)) (sp : StageSpec) : List CertRaw :=
  (((specs.zip certs).find? (fun p => specEqB p.1 sp)).map Prod.snd).getD []

/-- **The programs' cell bounds, as rationals**: `cell_B` of `spec_region.py` / `fc_region.py`, computed from the
stage's STANDARD certificates (`ann = none`; T7's `cellBQstd`, audit C8 (i)). -/
def progBQ (k : ℕ) (specs : List StageSpec) (certs : List (List CertRaw)) (sp : StageSpec) (c : CellQ)
    (n : ℕ) (sg : ℤ) : ℚ :=
  BoydTeam.T7.Region3.cellBQstd (certsOf specs certs sp) k c.s1 c.s2 c.x1 c.x2 n sg

/-- The same bounds as reals, with a real sign (`sig = 1` or `-1`). -/
def progB (k : ℕ) (specs : List StageSpec) (certs : List (List CertRaw)) :
    StageSpec → CellQ → ℕ → ℝ → ℝ :=
  fun sp c n sg => ((progBQ k specs certs sp c n (if sg = 1 then 1 else -1) : ℚ) : ℝ)

/-- Row `k` with the programs' bounds: only the split trees `Ts` and the per-cell facts remain. -/
structure CellsKQ (θ : ℝ) (k : ℕ) (specs : List StageSpec) (certs : List (List CertRaw))
    (R : ∀ P : ℤ[X], Admissible P → IsUnit (P.coeff 0) → ¬ Reciprocal P → kIn P = k → ReductionData P) where
  Ts : StageSpec → ℕ → ℕ → SplitTree
  cells : ∀ st ∈ stagesA specs Ts (progB k specs certs), ∀ P hP hu hr hk,
    (st.1 : ℝ) ≤ 1 / (P.natDegree : ℝ) → 1 / (P.natDegree : ℝ) ≤ (st.2.1 : ℝ) → ¬ BoydIneq θ P →
    ACellsValid (PStage.st k st) P.natDegree (xOut P)
      (R P hP hu hr hk).m (sigOf (R P hP hu hr hk)) (((R P hP hu hr hk).S (R P hP hu hr hk).m : ℚ) : ℝ)
      ((R P hP hu hr hk).I (R P hP hu hr hk).m) ((R P hP hu hr hk).O (R P hP hu hr hk).m)

def CellsKQ.toK {θ : ℝ} {k : ℕ} {specs : List StageSpec} {certs : List (List CertRaw)}
    {R : ∀ P : ℤ[X], Admissible P → IsUnit (P.coeff 0) → ¬ Reciprocal P → kIn P = k → ReductionData P}
    (C : CellsKQ θ k specs certs R) : CellsK θ k specs R :=
  ⟨C.Ts, progB k specs certs, C.cells⟩

/-- The k = 2 row with the programs' bounds: split trees, program acceptance (`K2Accept` with these bounds) and
the certificate bounds for the actual outside sums of `P`. -/
structure CellsK2Q (θ : ℝ) (specs : List StageSpec) (certs : List (List CertRaw)) (R : K2Chooser) where
  Ts : StageSpec → ℕ → ℕ → SplitTree
  accepted : ∀ st ∈ stagesA specs Ts (progB 2 specs certs), ∀ c, (PStage.st 2 st).mem c →
    K2Accept ((PStage.st 2 st).sh c) (c.x2 : ℝ) ((PStage.st 2 st).B c)
  obound : ∀ st ∈ stagesA specs Ts (progB 2 specs certs), ∀ P hP hu hr hk,
    (st.1 : ℝ) ≤ 1 / (P.natDegree : ℝ) → 1 / (P.natDegree : ℝ) ≤ (st.2.1 : ℝ) → ¬ BoydIneq θ P →
    ∀ c, (PStage.st 2 st).mem c → (c.s1 : ℝ) ≤ 1 / (P.natDegree : ℝ) → 1 / (P.natDegree : ℝ) ≤ c.s2 →
      (c.x1 : ℝ) ≤ xOut P → xOut P ≤ c.x2 →
      ∀ n, 1 ≤ n → n ≤ 2 → ∀ sg : ℝ, (sg = 1 ∨ sg = -1) → sg * (R P hP hu hr hk).O n ≤ (PStage.st 2 st).B c n sg

def CellsK2Q.toK {θ : ℝ} {specs : List StageSpec} {certs : List (List CertRaw)} {R : K2Chooser}
    (C : CellsK2Q θ specs certs R) : CellsK2 θ specs R :=
  ⟨C.Ts, progB 2 specs certs, C.accepted, C.obound⟩

end

end BoydTeam.T10
