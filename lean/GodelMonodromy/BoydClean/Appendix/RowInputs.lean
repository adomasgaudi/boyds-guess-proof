import GodelMonodromy.BoydClean.Appendix.AnnulusRoute
import GodelMonodromy.BoydClean.Rows.Search.Row
import GodelMonodromy.BoydTeam.T5.SearchSmall

namespace BoydClean

open BoydTeam.T2 (StageSpec SplitTree)
open Polynomial

noncomputable section

theorem TrustedInputs.searchClass {trees : SplitTrees}
    (H : TrustedInputs trees) : ∀ d : ℕ, 1 ≤ d → d ≤ 31 → SearchClass d (rhoTab d) := by
  intro d h1 h31
  by_cases h9 : d ≤ 9
  · rw [rhoTab_eq_working]
    exact BoydTeam.T5.searchClass_le9 h1 h9
  · obtain ⟨cert, hok, hout⟩ := H.searchOutput d (by omega) h31
    exact searchClass_of_cert cert hok hout

theorem TrustedInputs.cellCertificate
    {trees : SplitTrees} (H : TrustedInputs trees)
    {P : ℤ[X]} (hP : NonReciprocalUnit P)
    (hd : 32 ≤ P.natDegree)
    (hk : CertificateRow P) (hB : ¬ BoydIneq plastic P) : CellCertificate P := by
  have hc := fun G (hG : G ∈ allGroups) => H.allStandardCertificates G hG
  rcases hk with h | h | ⟨h, h44⟩ | ⟨h, h75⟩
  · exact groupK2.cellCertificate
      (H.leavesAccepted_of_kernel (by simp [standardGroups]) (by decide) groupK2_kernelAccepted)
      (hc _ (by simp [allGroups, standardGroups])) groupK2_wellFormed groupK2_covers hP h hd hB
  · exact groupK3.cellCertificate
      (H.leavesAccepted_of_kernel (by simp [standardGroups]) (by decide) groupK3_kernelAccepted)
      (hc _ (by simp [allGroups, standardGroups])) groupK3_wellFormed groupK3_covers hP h hd hB
  · by_cases h48 : P.natDegree ≤ 48
    · exact H.annulusCellCertificate hP h h44 h48 hB
    · exact groupK4.cellCertificate
        (H.leavesAccepted_standard (by simp [standardGroups]) rfl)
        (hc _ (by simp [allGroups, standardGroups])) groupK4_wellFormed groupK4_covers hP h
        (by omega) hB
  · exact groupK5.cellCertificate
      (H.leavesAccepted_standard (by simp [standardGroups]) rfl)
      (hc _ (by simp [allGroups, standardGroups])) groupK5_wellFormed groupK5_covers hP h h75 hB

end

end BoydClean
