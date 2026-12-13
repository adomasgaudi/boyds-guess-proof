import GodelMonodromy.BoydClean.Appendix.ProgramCellBound
import GodelMonodromy.BoydClean.Appendix.ProgramVocabulary
import GodelMonodromy.BoydClean.Appendix.StageCover
import GodelMonodromy.BoydClean.Rows.CertRow.Region
import GodelMonodromy.BoydClean.Rows.CertRow.Row

namespace BoydClean

open BoydTeam.T2 (StageSpec CellQ CertRaw SplitTree progMem Rup sinhUpQ L0q specsK2 specsK3)
open Polynomial

noncomputable section

theorem StageGroup.outsideTrace_le_cellBound {G : StageGroup}
    (hG : ∀ l ∈ G.certs, ∀ c ∈ l, c.annulusRadii = none → StandardCertificateHolds c)
    (hwf : G.specs.all (StageSpec.wfB G.k) = true) (T : SplitTrees)
    {sp : StageSpec} (hsp : sp ∈ G.specs) {P : ℤ[X]} (hP : NonReciprocalUnit P)
    (hk : kIn P = G.k) (hB : ¬ BoydIneq plastic P) {c : CellQ}
    (hc : progMem G.k sp.slo sp.shi sp.ns sp.nx (T sp) c)
    (a1 : (c.s1 : ℝ) ≤ 1 / (P.natDegree : ℝ)) (a2 : 1 / (P.natDegree : ℝ) ≤ c.s2)
    (a3 : (c.x1 : ℝ) ≤ logMahler P) (a4 : logMahler P ≤ c.x2) :
    ∀ n, 1 ≤ n → n ≤ G.k → ∀ sg : ℤ, (sg = 1 ∨ sg = -1) →
      (sg : ℝ) * outsideTrace P n ≤ toRealTable (G.cellBound sp c) n sg := by
  intro n hn1 hnk sg hsg
  have hL := degree_mul_log_house_lt hP hB
  rw [certL0_eq_cast] at hL
  have hval : ∀ c ∈ stageCertificates G.specs G.certs sp, c.annulusRadii = none →
      StandardCertificateHolds c := fun c hc hn => by
    obtain ⟨l, hl, hcl⟩ := exists_mem_of_mem_stageCertificates hc
    exact hG l hl c hcl hn
  have h := outsideTrace_le_tableBound hval hP.admissible hP.unit
    (noCircleRoot_of_not_reciprocal hP.admissible hP.notReciprocal) hL
    a1 a2 a3 a4 hn1 hsg (cellWidth_le_one (List.all_eq_true.mp hwf sp hsp) hc hnk)
  rw [hk] at h
  exact h

def StageGroup.LeavesAccepted (G : StageGroup) (Ts : SplitTrees) : Prop :=
  ∀ sp ∈ G.specs, ∀ c, progMem G.k sp.slo sp.shi sp.ns sp.nx (Ts sp) c →
    CellAccepted G.k (cellSinhUpper c) c.x1 c.x2 (toRealTable (G.cellBound sp c))

theorem StageGroup.cellCertificate_of_stage {G : StageGroup}
    {Ts : SplitTrees} (hacc : G.LeavesAccepted Ts)
    (hcert : ∀ l ∈ G.certs, ∀ c ∈ l, c.annulusRadii = none → StandardCertificateHolds c)
    (hwf : G.specs.all (StageSpec.wfB G.k) = true) {sp : StageSpec} (hsp : sp ∈ G.specs)
    {P : ℤ[X]} (hP : NonReciprocalUnit P) (hkP : kIn P = G.k)
    (hlo : ((sp.slo : ℚ) : ℝ) ≤ 1 / (P.natDegree : ℝ))
    (hhi : 1 / (P.natDegree : ℝ) ≤ ((sp.shi : ℚ) : ℝ)) (hB : ¬ BoydIneq plastic P) :
    CellCertificate P := by
  obtain ⟨hns, hnx, h0, h1, hks⟩ := gridBounds_of_wellFormed (List.all_eq_true.mp hwf sp hsp)
  have hxt := logMahler_le_triangle_top hP hB
  rw [hkP, certL0_eq_cast] at hxt
  obtain ⟨c, hc, a1, a2, a3, a4⟩ := exists_leaf_containing (Ts sp) hns hnx hlo hhi
    (logMahler_pos hP) hxt
  have hsh := sinh_le_cellSinhBound h0 h1 hks hc
  have hO := G.outsideTrace_le_cellBound hcert hwf Ts hsp hP hkP hB hc a1 a2 a3 a4
  have hmk : firstIndex P ≤ G.k := hkP ▸ (index_bound hP).1
  exact ⟨_, _, (Real.sinh_le_sinh.mpr a4).trans hsh,
    hO _ (hP.one_le_firstIndex) hmk _ (skewSign_eq_one_or P),
    verdict_of_cellAccepted hP hmk a3 a4 hO (hacc sp hsp c hc)⟩

theorem StageGroup.cellCertificate {G : StageGroup}
    {Ts : SplitTrees} (hacc : G.LeavesAccepted Ts)
    (hcert : ∀ l ∈ G.certs, ∀ c ∈ l, c.annulusRadii = none → StandardCertificateHolds c)
    (hwf : G.specs.all (StageSpec.wfB G.k) = true) {dmin D : ℕ}
    (hcov : BoydTeam.T2.coverB G.specs dmin D = true) {P : ℤ[X]} (hP : NonReciprocalUnit P)
    (hkP : kIn P = G.k) (hd : dmin ≤ P.natDegree) (hB : ¬ BoydIneq plastic P) :
    CellCertificate P := by
  obtain ⟨sp, hsp, hlo, hhi⟩ := exists_stage_of_coverB hwf hcov hd
  exact G.cellCertificate_of_stage hacc hcert hwf hsp hP hkP hlo hhi hB

theorem TrustedInputs.leavesAccepted_standard {trees : SplitTrees}
    (H : TrustedInputs trees) {G : StageGroup} (hG : G ∈ standardGroups)
    (hchk : G.kernelChecked = []) : G.LeavesAccepted trees :=
  fun sp hsp c hc => H.leavesAccepted G hG sp hsp (by rw [hchk]; exact List.not_mem_nil) c
    (StageGroup.leaf_of_progMem hc)

def StageGroup.KernelAccepted (G : StageGroup) : Prop :=
  ∀ sp ∈ G.kernelChecked, ∀ c, progMem G.k sp.slo sp.shi sp.ns sp.nx (fun _ _ => SplitTree.leaf) c →
    BoydTeam.T10.LeafAccept G.k (Rup (sinhUpQ c.x2)) c.x1 c.x2
      (BoydTeam.T10.progBQ G.k G.specs G.certs sp c)

theorem TrustedInputs.leavesAccepted_of_kernel {trees : SplitTrees}
    (H : TrustedInputs trees) {G : StageGroup} (hG : G ∈ standardGroups) (hk : G.k ≤ 5)
    (hdone : G.KernelAccepted) :
    G.LeavesAccepted (BoydTeam.T10b.tsC G.kernelChecked trees) := by
  intro sp hsp c hc
  by_cases h : sp ∈ G.kernelChecked
  · simp only [BoydTeam.T10b.tsC, h, ite_true] at hc
    refine (leafAccept_iff_cellAccepted hk _ _ _ _).mp ?_
    rw [StageGroup.cellBound_eq_progBQ]
    exact hdone sp h c hc
  · simp only [BoydTeam.T10b.tsC, h, ite_false] at hc
    exact H.leavesAccepted G hG sp hsp h c (StageGroup.leaf_of_progMem hc)

theorem groupK2_kernelAccepted : groupK2.KernelAccepted := by
  have e : groupK2.specs = specsK2.drop 3 := by rw [← searchStagesK2_eq]; rfl
  have e' : groupK2.certs = BoydTeam.T2.CertData.certsK2.drop 3 := by
    rw [← searchStagesK2_eq]; rfl
  intro sp hsp c hc
  show BoydTeam.T10.LeafAccept 2 _ _ _ (BoydTeam.T10.progBQ 2 groupK2.specs groupK2.certs sp c)
  rw [e, e']
  exact BoydTeam.T2.k2_doneA sp hsp c hc

theorem groupK3_kernelAccepted : groupK3.KernelAccepted := by
  have e : groupK3.specs = specsK3.drop 1 := by rw [← searchStagesK3_eq]; rfl
  have e' : groupK3.certs = BoydTeam.T2.CertData.certsK3.drop 1 := by
    rw [← searchStagesK3_eq]; rfl
  intro sp hsp c hc
  show BoydTeam.T10.LeafAccept 3 _ _ _ (BoydTeam.T10.progBQ 3 groupK3.specs groupK3.certs sp c)
  rw [e, e']
  exact BoydTeam.T10b.k3_done sp hsp c hc

end

end BoydClean
