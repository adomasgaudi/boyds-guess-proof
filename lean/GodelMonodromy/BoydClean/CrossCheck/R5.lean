import GodelMonodromy.BoydClean.MainTheorem
import GodelMonodromy.BoydClean.CrossCheck.ProgramRowInputs
import GodelMonodromy.BoydAssembly2

namespace BoydClean.CrossCheck.R5

open BoydClean
open BoydTeam.T2 (StageSpec SplitTree)
open Polynomial

noncomputable section

theorem verdict_of_leafAccept {P : ℤ[X]} (hP : NonReciprocalUnit P) {k : ℕ} (hk5 : k ≤ 5)
    (hk : firstIndex P ≤ k) {sh x1 x2 : ℚ} {B : ℕ → ℤ → ℚ}
    (hx1 : (x1 : ℝ) ≤ logMahler P) (hx2 : logMahler P ≤ (x2 : ℝ))
    (hO : ∀ n, 1 ≤ n → n ≤ k → ∀ sig : ℤ, (sig = 1 ∨ sig = -1) →
      (sig : ℝ) * outsideTrace P n ≤ (B n sig : ℝ))
    (h : BoydTeam.T10.LeafAccept k sh x1 x2 B) :
    CellVerdict P sh (B (firstIndex P) (skewSign P)) :=
  verdict_of_cellAccepted hP hk hx1 hx2 hO ((leafAccept_iff_cellAccepted hk5 _ _ _ _).mp h)

def toCellsKP {θ : ℝ} (hθ : θ ^ 3 = θ + 1)
    {trees : SplitTrees} (H : TrustedInputs trees)
    (G : StageGroup) (hG : G ∈ standardGroups) (hchk : G.kernelChecked = []) (hk5 : G.k ≤ 5)
    (hwf : G.specs.all (StageSpec.wfB G.k) = true) :
    BoydTeam.T10.CellsKP θ G.k G.specs G.certs where
  Ts := trees
  accepted sp hsp c hc := by
    rw [← G.cellBound_eq_progBQ]
    exact (leafAccept_iff_cellAccepted hk5 _ _ _ _).mpr
      (H.leavesAccepted G hG sp hsp (by rw [hchk]; exact List.not_mem_nil) c
        (StageGroup.leaf_of_progMem hc))
  obound := G.outsideTrace_le_cellBound_working hθ
    (H.allStandardCertificates G (List.mem_cons_of_mem _ hG)) hwf trees

def toCellsKC {θ : ℝ} (hθ : θ ^ 3 = θ + 1)
    {trees : SplitTrees} (H : TrustedInputs trees) :
    BoydTeam.T10b.CellsKC θ 3 groupK3.specs groupK3.certs groupK3.kernelChecked where
  Ts := trees
  accepted sp hsp hnd c hc := by
    rw [show BoydTeam.T10.progBQ 3 groupK3.specs groupK3.certs sp c = groupK3.cellBound sp c
      from (groupK3.cellBound_eq_progBQ sp c).symm]
    exact (leafAccept_iff_cellAccepted (by decide) _ _ _ _).mpr
      (H.leavesAccepted groupK3 (by simp [standardGroups]) sp hsp hnd c
        (StageGroup.leaf_of_progMem hc))
  obound := groupK3.outsideTrace_le_cellBound_working hθ
    (H.allStandardCertificates groupK3 (by simp [allGroups, standardGroups])) groupK3_wellFormed
    (BoydTeam.T10b.tsC groupK3.kernelChecked trees)

def clean_inputs_give_working {θ : ℝ} (hθ : θ ^ 3 = θ + 1)
    {trees : SplitTrees} (H : TrustedInputs trees) :
    BoydAssembly2.RowInputs2 θ where
  thmT := citedTheoremT_iff_working.mp H.citedTheoremT
  search := H.workingSearch
  F2 :=
    { Ts := trees
      accepted := fun sp hsp hnd c hc => by
        show BoydTeam.T10.LeafAccept 2 _ _ _
          (BoydTeam.T10.progBQ groupK2.k groupK2.specs groupK2.certs sp c)
        rw [← groupK2.cellBound_eq_progBQ]
        exact (leafAccept_iff_cellAccepted (by decide) _ _ _ _).mpr
          (H.leavesAccepted groupK2 (by simp [standardGroups]) sp hsp hnd c
            (StageGroup.leaf_of_progMem hc))
      obound := fun sp hsp _ => groupK2.outsideTrace_le_cellBound_working hθ
        (H.allStandardCertificates groupK2 (List.mem_cons_of_mem _ (by simp [standardGroups])))
        groupK2_wellFormed (BoydTeam.T10b.tsC BoydTeam.T2.k2DoneA trees) sp hsp }
  F3 := toCellsKC hθ H
  fc4448 := toCellsEP hθ H
  F4 := toCellsKP hθ H groupK4 (by simp [standardGroups]) rfl (by decide)
    groupK4_wellFormed
  F5 := toCellsKP hθ H groupK5 (by simp [standardGroups]) rfl (by decide)
    groupK5_wellFormed

theorem mainTheoremStatement_iff_working {θ : ℝ} (hθ : θ ^ 3 = θ + 1) :
    MainTheoremStatement ↔ ∀ P : Polynomial ℤ, BoydAssembly.Admissible P →
      BoydAssembly.ProvedRow P → BoydAssembly.BoydIneq θ P := by
  constructor
  · intro h P hP hrow
    exact (boydIneq_iff_plastic hθ P).mpr (h P ((admissible_iff_working P).mpr hP) hrow)
  · intro h P hP hrow
    exact (boydIneq_iff_plastic hθ P).mp (h P ((admissible_iff_working P).mp hP) hrow)

theorem working_from_clean {θ : ℝ} (hθ : θ ^ 3 = θ + 1)
    {trees : SplitTrees} (H : TrustedInputs trees) :
    ∀ P : Polynomial ℤ, BoydAssembly.Admissible P → BoydAssembly.ProvedRow P →
      BoydAssembly.BoydIneq θ P :=
  (mainTheoremStatement_iff_working hθ).mp (mainTheorem_of_trustedInputs H)

theorem working_theorem_on_clean_inputs {θ : ℝ} (hθ : θ ^ 3 = θ + 1)
    {trees : SplitTrees} (H : TrustedInputs trees)
    {P : Polynomial ℤ} (hP : BoydAssembly.Admissible P) (hrow : BoydAssembly.ProvedRow P) :
    BoydAssembly.BoydIneq θ P :=
  BoydAssembly2.boyd_on_proved_rows2 hθ (clean_inputs_give_working hθ H) hP hrow

end

end BoydClean.CrossCheck.R5

#print axioms BoydClean.mainTheorem
#print axioms BoydClean.CrossCheck.R5.verdict_of_leafAccept
#print axioms BoydClean.CrossCheck.R5.clean_inputs_give_working
#print axioms BoydClean.CrossCheck.R5.working_from_clean
#print axioms BoydClean.CrossCheck.R5.mainTheoremStatement_iff_working
