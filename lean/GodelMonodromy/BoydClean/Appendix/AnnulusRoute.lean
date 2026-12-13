import GodelMonodromy.BoydClean.Appendix.CertRowRoute
import GodelMonodromy.BoydClean.Certificate.InsideConfinement
import GodelMonodromy.BoydClean.Appendix.KernelCertificates

namespace BoydClean

open BoydTeam.T2 (StageSpec CellQ CertRaw SplitTree QR qv progMem L0q)
open Polynomial

noncomputable section

theorem outsideTrace_le_annulusBound {P : ℤ[X]} (hP : NonReciprocalUnit P)
    (hB : ¬ BoydIneq plastic P) {a : CertRaw} {ρo ρi : ℝ}
    (hcert : AnnulusCertificateHolds a ρo ρi)
    (hann : ∀ β ∈ insideRoots P, ‖β‖ ∈ Set.Icc ρi ρo) {c : CellQ}
    (a1 : (c.s1 : ℝ) ≤ 1 / (P.natDegree : ℝ)) (a2 : 1 / (P.natDegree : ℝ) ≤ c.s2)
    (a3 : (c.x1 : ℝ) ≤ logMahler P) (a4 : logMahler P ≤ c.x2) (hd0 : c.s2 * a.minDegree ≤ 1) :
    (a.sign : ℝ) * outsideTrace P a.n ≤ (annulusCornerBound a (kIn P) c : ℝ) := by
  obtain ⟨C, ⟨hCn, hCs, hCd, hb⟩, hv⟩ := hcert
  have hL := degree_mul_log_house_lt hP hB
  rw [certL0_eq_cast] at hL
  have hd : (0 : ℝ) < P.natDegree := by exact_mod_cast hP.admissible.natDegree_pos
  have hdeg : C.minDegree ≤ P.natDegree := by
    rw [hCd]
    have h1 : ((c.s2 : ℚ) : ℝ) * (a.minDegree : ℝ) ≤ 1 := by exact_mod_cast hd0
    have h2 : (a.minDegree : ℝ) / P.natDegree ≤ 1 := by
      have h0 : (0 : ℝ) ≤ a.minDegree := Nat.cast_nonneg _
      calc (a.minDegree : ℝ) / P.natDegree = 1 / P.natDegree * a.minDegree := by ring
        _ ≤ (c.s2 : ℝ) * a.minDegree := mul_le_mul_of_nonneg_right a2 h0
        _ ≤ 1 := h1
    rwa [div_le_one hd] at h2
  have h := cert_lemma_annulus hP.admissible hP.unit
    (noCircleRoot_of_not_reciprocal hP.admissible hP.notReciprocal) certL0_pos hv hL hdeg hann
  rw [hCn, hCs, hb] at h
  have hcorner := certBound_le_cornerMax (a.budget) certL0_pos.le a1 a2 a3 a4 (k := kIn P)
  have hround : ((cornerBound a (kIn P) c : ℚ) : ℝ) < (annulusCornerBound a (kIn P) c : ℝ) := by
    exact_mod_cast lt_roundUp7 _
  rw [cornerBound_cast] at hround
  linarith

theorem TrustedInputs.annulusCellCertificate {trees : SplitTrees}
    (H : TrustedInputs trees) {P : ℤ[X]} (hP : NonReciprocalUnit P) (hkP : kIn P = 4)
    (h44 : 44 ≤ P.natDegree) (h48 : P.natDegree ≤ 48) (hB : ¬ BoydIneq plastic P) :
    CellCertificate P := by
  have hC := hP.toCircleFreeUnit
  have hwf := groupK4Annulus_wellFormed
  have hcert := H.allStandardCertificates groupK4Annulus List.mem_cons_self
  obtain ⟨sp, hsp, hcont⟩ := groupK4Annulus_contains _ h44 h48
  obtain ⟨hlo, hhi⟩ := inverseDegree_mem_of_contains (groupK4Annulus_minDegree_pos sp hsp) hcont
  obtain ⟨hns, hnx, h0, h1, hks⟩ := gridBounds_of_wellFormed (List.all_eq_true.mp hwf sp hsp)
  have hkG : kIn P = groupK4Annulus.k := hkP
  have hxt := logMahler_le_triangle_top hP hB
  rw [hkG, certL0_eq_cast] at hxt
  obtain ⟨c, hc, a1, a2, a3, a4⟩ := exists_leaf_containing (trees sp) hns hnx hlo hhi
    (logMahler_pos hP) hxt
  have hsh := (Real.sinh_le_sinh.mpr a4).trans (sinh_le_cellSinhBound h0 h1 hks hc)
  have hO := groupK4Annulus.outsideTrace_le_cellBound hcert hwf trees hsp hP hkG hB hc a1 a2 a3 a4
  have hm4 : firstIndex P ≤ 4 := hkP ▸ (index_bound hP).1
  have hm1 := hP.one_le_firstIndex
  have hsg := skewSign_eq_one_or P
  by_cases hm3 : firstIndex P ≤ 3
  · exact ⟨_, _, hsh, hO _ hm1 hm4 _ hsg, verdict_of_cellAccepted hP hm3 a3 a4
      (fun n h1 h2 => hO n h1 (by omega))
      (H.annulusLeavesAccepted sp hsp c (StageGroup.leaf_of_progMem hc))⟩
  have hm : firstIndex P = 4 := by omega
  have hOm : ∀ n, 1 ≤ n → n ≤ firstIndex P → ∀ sig : ℤ, (sig = 1 ∨ sig = -1) →
      (sig : ℝ) * outsideTrace P n ≤ toRealTable (groupK4Annulus.cellBound sp c) n sig :=
    fun n h1 h2 => hO n h1 (by omega)
  rcases H.annulusTopAccepted sp hsp c (StageGroup.leaf_of_progMem hc) _ hsg with hacc | hbox
  · rw [← hm] at hacc
    exact ⟨_, _, hsh, hO _ hm1 hm4 _ hsg, verdict_of_indexAccepted hP a3 a4 hOm hacc⟩
  have hlay := schurParamIn_zero hC
  rcases hbox (logMahler P) (schurParamIn P) a3 a4 (fun j _ _ => abs_schurParamIn_le hC j)
      (fun n h1 h4 => by
        rw [← insideTrace_eq_paramTrace hP h1 (by omega),
          insideTrace_eq_neg_outsideTrace hP h1 (by omega)]
        have hp := hO n h1 (by omega) 1 (Or.inl rfl)
        have hn := hO n h1 (by omega) (-1) (Or.inr rfl)
        push_cast at hp hn
        exact ⟨by linarith, by linarith⟩)
    with hstd | ⟨a, ha, ro, ri, hann, hconf, hv⟩
  · rw [← hm] at hstd
    exact ⟨_, _, hsh, hO _ hm1 hm4 _ hsg, verdict_of_paramVerdict hP hstd
      (by rw [hm]; simp only [verdictThreshold, toRealTable]; push_cast; ring)⟩
  have hfil := List.mem_filter.mp ha
  simp only [Bool.and_eq_true, decide_eq_true_eq] at hfil
  obtain ⟨⟨⟨-, han⟩, has⟩, hd0⟩ := hfil.2
  obtain ⟨l, hl, hal⟩ := exists_mem_of_mem_stageCertificates hfil.1
  have hcertA := H.annulusCertificates l hl a hal ro ri hann
  obtain ⟨C, -, hvA⟩ := hcertA
  rw [← hlay, Function.update_eq_self] at hconf
  have hin := insideRoots_mem_annulus hC (fun s hs => by rw [hkP]; exact (hconf s hs).2)
  have hOa := outsideTrace_le_annulusBound hP hB (H.annulusCertificates l hl a hal ro ri hann)
    (fun β hβ => Set.Ioo_subset_Icc_self (hin β hβ)) a1 a2 a3 a4 hd0
  rw [han, has, hkP, ← hm] at hOa
  rw [← hm] at hv
  refine ⟨_, _, hsh, hOa, verdict_of_paramVerdict hP hv ?_⟩
  rw [hm]
  simp only [verdictThreshold]
  push_cast
  ring

end

end BoydClean
