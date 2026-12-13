import GodelMonodromy.BoydClean.Rows.Reciprocal.FromPotentialTheory
import GodelMonodromy.BoydClean.Rows.Search.Certificate
import GodelMonodromy.BoydClean.Rows.Search.Radii
import GodelMonodromy.BoydClean.Certificate.AnnulusCert
import GodelMonodromy.BoydTeam.T10b.AnnStageP
import GodelMonodromy.BoydTeam.T10b.K3Stages
import GodelMonodromy.BoydTeam.T2.K2Accept
import GodelMonodromy.BoydClean.Rows.CertRow.Accept
import GodelMonodromy.BoydClean.Appendix.CellBoundTable
import GodelMonodromy.BoydClean.Appendix.ProgramDefinitions
import GodelMonodromy.BoydClean.Schur.Confinement
import GodelMonodromy.BoydClean.Schur.ParamFraction
import GodelMonodromy.BoydClean.Rows.CertRow.Region

namespace BoydClean

open BoydTeam.T2 (StageSpec CellQ CertRaw SplitTree QR specsK2 specsK3 specsK4 specsK5)

noncomputable section

theorem certL0_eq_cast : certL0 = ((certL0q : ℚ) : ℝ) := rfl

def RealisesCertificate (c : CertRaw) (C : CertData) : Prop :=
  C.n = c.n ∧ C.sign = c.sign ∧ C.minDegree = c.minDegree ∧ C.toBudgetCoeffs = c.budget

theorem budget_eq_iff (c : CertRaw) (B : BudgetCoeffs) :
    B = c.budget ↔ B.outerLevel = ratioValue c.a ∧ B.outerSlope = ratioValue c.lam ∧
      B.innerLevel = ratioValue c.w0 ∧ B.innerSlope = ratioValue c.w1 := by
  cases B
  simp only [CertRaw.budget, BudgetCoeffs.mk.injEq, CertRaw.outerLevelQ, CertRaw.outerSlopeQ,
    CertRaw.innerLevelQ, CertRaw.innerSlopeQ]

def StandardCertificateHolds (c : CertRaw) : Prop :=
  ∃ C : CertData, RealisesCertificate c C ∧ CertValid certL0 C

def AnnulusCertificateHolds (c : CertRaw) (ρo ρi : ℝ) : Prop :=
  ∃ C : CertData, RealisesCertificate c C ∧ AnnulusValid certL0 C ρo ρi

structure StageGroup where
  k : ℕ
  specs : List StageSpec
  certs : List (List CertRaw)
  kernelChecked : List StageSpec

def StageGroup.cellBound (G : StageGroup) (sp : StageSpec) (c : CellQ) : ℕ → ℤ → ℚ :=
  tableBound (stageCertificates G.specs G.certs sp) G.k c

def StageGroup.Leaf (G : StageGroup) (trees : SplitTrees) (sp : StageSpec) (c : CellQ) : Prop :=
  GridLeaf G.k (stageLowS sp) (stageHighS sp) sp.ns sp.nx (trees sp) c

theorem StageGroup.leaf_of_progMem {G : StageGroup} {trees : SplitTrees} {sp : StageSpec}
    {c : CellQ} (h : BoydTeam.T2.progMem G.k sp.slo sp.shi sp.ns sp.nx (trees sp) c) :
    G.Leaf trees sp c := by
  rw [StageGroup.Leaf, gridLeaf_eq]
  exact h

def stageEndsBy (sp : StageSpec) (d : ℕ) : Bool :=
  match sp.d1 with
  | some e => decide (e ≤ d)
  | none => false

def stagesEndingBy (specs : List StageSpec) (d : ℕ) : ℕ :=
  (specs.takeWhile (fun sp => stageEndsBy sp d)).length

def searchStagesK2 : ℕ := stagesEndingBy specsK2 31

def searchStagesK3 : ℕ := stagesEndingBy specsK3 31

def annulusStagesK4 : ℕ := stagesEndingBy specsK4 48

def groupK2 : StageGroup :=
  ⟨2, specsK2.drop searchStagesK2, BoydTeam.T2.CertData.certsK2.drop searchStagesK2,
    BoydTeam.T2.k2DoneA⟩

def groupK3 : StageGroup :=
  ⟨3, specsK3.drop searchStagesK3, BoydTeam.T2.CertData.certsK3.drop searchStagesK3,
    BoydTeam.T10b.k3Done⟩

def groupK4Annulus : StageGroup :=
  ⟨4, specsK4.take annulusStagesK4, BoydTeam.T2.CertData.certsK4.take annulusStagesK4, []⟩

def groupK4 : StageGroup :=
  ⟨4, specsK4.drop annulusStagesK4, BoydTeam.T2.CertData.certsK4.drop annulusStagesK4, []⟩

def groupK5 : StageGroup := ⟨5, specsK5, BoydTeam.T2.CertData.certsK5, []⟩

def standardGroups : List StageGroup := [groupK2, groupK3, groupK4, groupK5]

def allGroups : List StageGroup := groupK4Annulus :: standardGroups

def ConfinedToAnnulus (γ : ℕ → ℝ) (ρo ρi : ℝ) : Prop :=
  ∀ s : ℝ, (s = 1 ∨ s = -1) →
    (paramNumerator γ s 4).natDegree = 4 ∧ RootsInAnnulus (paramNumerator γ s 4) ρi ρo

def AnnulusTopBox (sg : ℤ) (c : CellQ) (B : ℕ → ℤ → ℚ) (cands : List CertRaw) : Prop :=
  ∀ (x : ℝ) (γ : ℕ → ℝ), (c.x1 : ℝ) ≤ x → x ≤ (c.x2 : ℝ) → (∀ j, 1 ≤ j → j ≤ 4 → |γ j| ≤ 1) →
    (∀ n, 1 ≤ n → n < 4 → -toRealTable B n 1 ≤ paramTrace x γ n ∧
      paramTrace x γ n ≤ toRealTable B n (-1)) →
    ParamVerdict 4 sg x γ (verdictThreshold 4 (B 4 sg) (cellSinhUpper c)) ∨
    ∃ a ∈ cands, ∃ ro ri : QR, a.annulusRadii = some (ro, ri) ∧
      ConfinedToAnnulus (Function.update γ 0 (Real.exp (-x))) (ratioValue ro) (ratioValue ri) ∧
      ParamVerdict 4 sg x γ (verdictThreshold 4 (annulusCornerBound a 4 c) (cellSinhUpper c))

def kernelCheckedCertificates : List (List CertRaw) := [BoydTeam.T2.CertData.k2_31_41]

structure TrustedInputs (splitTrees : SplitTrees) : Prop where
  potentialTheory : PotentialTheoryInput
  searchOutput : ∀ d : ℕ, 10 ≤ d → d ≤ 31 → ∃ cert : List (List ℤ × Tag),
    CertOK d cert = true ∧ SearchProgramOutput d (rhoTab d) (cert.map Prod.fst)
  standardCertificates : ∀ G ∈ allGroups, ∀ l ∈ G.certs, l ∉ kernelCheckedCertificates →
    ∀ c ∈ l, c.annulusRadii = none → StandardCertificateHolds c
  annulusCertificates : ∀ l ∈ groupK4Annulus.certs, ∀ c ∈ l, ∀ ro ri : QR,
    c.annulusRadii = some (ro, ri) → AnnulusCertificateHolds c (ratioValue ro) (ratioValue ri)
  leavesAccepted : ∀ G ∈ standardGroups, ∀ sp ∈ G.specs, sp ∉ G.kernelChecked →
    ∀ c, G.Leaf splitTrees sp c →
      CellAccepted G.k (cellSinhUpper c) c.x1 c.x2 (toRealTable (G.cellBound sp c))
  annulusLeavesAccepted : ∀ sp ∈ groupK4Annulus.specs, ∀ c, groupK4Annulus.Leaf splitTrees sp c →
    CellAccepted 3 (cellSinhUpper c) c.x1 c.x2 (toRealTable (groupK4Annulus.cellBound sp c))
  annulusTopAccepted : ∀ sp ∈ groupK4Annulus.specs, ∀ c, groupK4Annulus.Leaf splitTrees sp c →
    ∀ sg : ℤ, (sg = 1 ∨ sg = -1) →
      IndexAccepted 4 sg (cellSinhUpper c) c.x1 c.x2 (toRealTable (groupK4Annulus.cellBound sp c)) ∨
      AnnulusTopBox sg c (groupK4Annulus.cellBound sp c)
        (annulusCandidates (stageCertificates groupK4Annulus.specs groupK4Annulus.certs sp) 4 c sg)

theorem TrustedInputs.citedTheoremT {trees : SplitTrees} (H : TrustedInputs trees) :
    CitedTheoremT :=
  citedTheoremT_of_potentialTheory H.potentialTheory

end

end BoydClean
