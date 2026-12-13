import GodelMonodromy.BoydTeam.T2.StageData
import GodelMonodromy.BoydTeam.T10.RowsQ
import GodelMonodromy.BoydTeam.T10b.AnnStageP
import GodelMonodromy.BoydClean.Certificate.CertBound
import GodelMonodromy.BoydClean.Rows.CertRow.Region

namespace BoydClean

open BoydTeam.T2 (QR CertRaw CellQ StageSpec SplitTree)

abbrev SplitTrees : Type := StageSpec → ℕ → ℕ → SplitTree

def ratioValue (p : QR) : ℚ := (p.1 : ℚ) / (p.2 : ℚ)

theorem ratioValue_eq : ratioValue = BoydTeam.T2.qv := rfl

theorem certL0q_eq : certL0q = BoydTeam.T2.L0q := rfl

def _root_.BoydTeam.T2.CertRaw.sign (c : CertRaw) : ℤ := c.sig

def _root_.BoydTeam.T2.CertRaw.minDegree (c : CertRaw) : ℕ := c.d0

def _root_.BoydTeam.T2.CertRaw.annulusRadii (c : CertRaw) : Option (QR × QR) := c.ann

def _root_.BoydTeam.T2.CertRaw.outerLevelQ (c : CertRaw) : ℚ := ratioValue c.a

def _root_.BoydTeam.T2.CertRaw.outerSlopeQ (c : CertRaw) : ℚ := ratioValue c.lam

def _root_.BoydTeam.T2.CertRaw.innerLevelQ (c : CertRaw) : ℚ := ratioValue c.w0

def _root_.BoydTeam.T2.CertRaw.innerSlopeQ (c : CertRaw) : ℚ := ratioValue c.w1

noncomputable def _root_.BoydTeam.T2.CertRaw.budget (c : CertRaw) : BudgetCoeffs :=
  ⟨c.outerLevelQ, c.outerSlopeQ, c.innerLevelQ, c.innerSlopeQ⟩

def toRealTable (B : ℕ → ℤ → ℚ) : ℕ → ℤ → ℝ := fun n s => ((B n s : ℚ) : ℝ)

def verdictThreshold (m : ℕ) (B sh : ℚ) : ℚ := (m : ℚ) - B - 2 * m * sh

def truncTowardZero (y : ℚ) : ℤ := if 0 ≤ y then ⌊y⌋ else ⌈y⌉

theorem truncTowardZero_eq : truncTowardZero = BoydF345Chain.pyTrunc := rfl

def roundUp7 (v : ℚ) : ℚ :=
  ((truncTowardZero (v * ((10 ^ 7 : ℕ) : ℚ)) : ℚ) + 1) / ((10 ^ 7 : ℕ) : ℚ)

theorem roundUp7_eq : roundUp7 = BoydTeam.T2.Rup := rfl

def sinhUpper9 (x : ℚ) : ℚ :=
  x + x ^ 3 / 6 + x ^ 5 / 120 + x ^ 7 / 5040 + 2 * x ^ 9 / 362880

def cellSinhUpper (c : CellQ) : ℚ := roundUp7 (sinhUpper9 c.x2)

theorem sinhUpper9_eq : sinhUpper9 = BoydTeam.T2.sinhUpQ := rfl

def stageLowS (sp : StageSpec) : ℚ := match sp.d1 with | none => 0 | some e => 1 / (e : ℚ)

theorem stageLowS_eq : stageLowS = StageSpec.slo := rfl

def stageHighS (sp : StageSpec) : ℚ := 1 / (sp.d0 : ℚ)

theorem stageHighS_eq : stageHighS = StageSpec.shi := rfl

def stageContains (sp : StageSpec) (d : ℕ) : Bool :=
  decide (sp.d0 ≤ d) && (match sp.d1 with | none => true | some e => decide (d ≤ e))

theorem stageContains_eq : stageContains = StageSpec.contains := rfl

def stageWellFormed (k : ℕ) (sp : StageSpec) : Bool :=
  decide (0 < sp.ns) && decide (0 < sp.nx) && decide (0 < sp.d0) && decide (k ≤ sp.d0) &&
    (match sp.d1 with | none => true | some e => decide (sp.d0 ≤ e))

theorem stageWellFormed_eq : stageWellFormed = StageSpec.wfB := rfl

def stagesCover (specs : List StageSpec) (dmin D : ℕ) : Bool :=
  (List.range (D + 1)).all (fun d => decide (d < dmin) || specs.any (fun sp => stageContains sp d))
    && specs.any (fun sp => sp.d1.isNone && decide (sp.d0 ≤ D))

theorem stagesCover_eq : stagesCover = BoydTeam.T2.coverB := rfl

def gridS1 (slo shi : ℚ) (ns i : ℕ) : ℚ := slo + (shi - slo) * i / ns

theorem gridS1_eq : gridS1 = BoydTeam.T2.s1Q := rfl

def gridS2 (slo shi : ℚ) (ns i : ℕ) : ℚ := slo + (shi - slo) * (i + 1) / ns

theorem gridS2_eq : gridS2 = BoydTeam.T2.s2Q := rfl

def gridX1 (k : ℕ) (slo shi : ℚ) (ns nx i j : ℕ) : ℚ :=
  certL0q * (1 - k * gridS1 slo shi ns i) * j / nx

theorem gridX1_eq : gridX1 = BoydTeam.T2.x1Q := rfl

def gridX2 (k : ℕ) (slo shi : ℚ) (ns nx i j : ℕ) : ℚ :=
  certL0q * (1 - k * (slo + (shi - slo) * i / ns)) * (j + 1) / nx

theorem gridX2_eq : gridX2 = BoydTeam.T2.x2Q := rfl

def splitLeaves : SplitTree → ℚ → ℚ → List (ℚ × ℚ)
  | .leaf, a, b => [(a, b)]
  | .node l r, a, b => splitLeaves l a ((a + b) / 2) ++ splitLeaves r ((a + b) / 2) b

theorem splitLeaves_eq : splitLeaves = SplitTree.leaves := by
  funext t
  induction t with
  | leaf => rfl
  | node l r ihl ihr =>
    funext a b
    rw [splitLeaves, SplitTree.leaves, ihl, ihr]

def GridLeaf (k : ℕ) (slo shi : ℚ) (ns nx : ℕ) (T : ℕ → ℕ → SplitTree) (c : CellQ) : Prop :=
  ∃ i < ns, ∃ j < nx, c.s1 = gridS1 slo shi ns i ∧ c.s2 = gridS2 slo shi ns i ∧
    (c.x1, c.x2) ∈ splitLeaves (T i j) (gridX1 k slo shi ns nx i j) (gridX2 k slo shi ns nx i j)

theorem gridLeaf_eq : GridLeaf = BoydTeam.T2.progMem := by
  funext k slo shi ns nx T c
  rw [GridLeaf, BoydTeam.T2.progMem, splitLeaves_eq]
  rfl

def sameStage (a b : StageSpec) : Bool :=
  a.d0 == b.d0 && a.d1 == b.d1 && a.ns == b.ns && a.nx == b.nx

theorem sameStage_eq : sameStage = BoydTeam.T10.specEqB := rfl

def stageCertificates (specs : List StageSpec) (certs : List (List CertRaw)) (sp : StageSpec) :
    List CertRaw :=
  (((specs.zip certs).find? (fun p => sameStage p.1 sp)).map Prod.snd).getD []

theorem stageCertificates_eq : stageCertificates = BoydTeam.T10.certsOf := rfl

def annulusCandidates (L : List CertRaw) (k : ℕ) (c : CellQ) (sg : ℤ) : List CertRaw :=
  L.filter (fun a => a.annulusRadii.isSome && decide (a.n = k) && decide (a.sign = sg) &&
    decide (c.s2 * a.minDegree ≤ 1))

theorem annulusCandidates_eq : annulusCandidates = BoydTeam.T10b.annCands := rfl

end BoydClean
