import GodelMonodromy.BoydClean.Appendix.ProgramCellBound
import GodelMonodromy.BoydClean.CrossCheck.WorkingIdentities
import GodelMonodromy.BoydClean.Appendix.StageCover
import GodelMonodromy.BoydClean.Appendix.ProgramVocabulary
import GodelMonodromy.BoydClean.CrossCheck.ConfinementTest
import GodelMonodromy.BoydClean.Appendix.KernelCertificates
import GodelMonodromy.BoydTeam.T6.CellB

namespace BoydClean

open BoydTeam.T2 (StageSpec CellQ CertRaw SplitTree QR qv progMem Rup sinhUpQ L0q)
open Polynomial

noncomputable section

theorem shcUpQ_cast (y : ℚ) : ((BoydTeam.T7.Region3.shcUpQ y : ℚ) : ℝ) =
    1 + (y : ℝ) ^ 2 / 6 + (y : ℝ) ^ 4 / 120 + 2 * (y : ℝ) ^ 6 / 5040 := by
  unfold BoydTeam.T7.Region3.shcUpQ; push_cast; ring

theorem outsideTrace_le_programBound {certs : List CertRaw}
    (hval : ∀ c ∈ certs, c.ann = none → StandardCertificateHolds c)
    {P : ℤ[X]} (hP : Admissible P) (hu : IsUnit (P.coeff 0)) (hc : NoCircleRoot P)
    (hL : (P.natDegree : ℝ) * Real.log (house P) < certL0) {s1 s2 x1 x2 : ℚ}
    (hs1 : (s1 : ℝ) ≤ 1 / (P.natDegree : ℝ)) (hs2 : 1 / (P.natDegree : ℝ) ≤ s2)
    (hx1 : (x1 : ℝ) ≤ logMahler P) (hx2 : logMahler P ≤ x2) {n : ℕ} (hn : 1 ≤ n) {sg : ℤ}
    (hsg : sg = 1 ∨ sg = -1) (hy : (n : ℚ) * L0q * s2 ≤ 1) :
    (sg : ℝ) * outsideTrace P n ≤
      ((BoydTeam.T7.Region3.cellBQstd certs (kIn P) s1 s2 x1 x2 n sg : ℚ) : ℝ) := by
  have hd : (0 : ℝ) < P.natDegree := by exact_mod_cast hP.natDegree_pos
  have hs2p : (0 : ℝ) < s2 := lt_of_lt_of_le (by positivity) hs2
  have hyR : (((n : ℚ) * L0q * s2 : ℚ) : ℝ) = (n : ℝ) * certL0 * s2 := by
    rw [certL0_eq_cast, certL0q_eq]; push_cast; ring
  have hy0 : (0 : ℝ) < n * certL0 * s2 := by
    have : (0 : ℝ) < n := by exact_mod_cast hn
    have := certL0_pos
    positivity
  have hy1 : (n : ℝ) * certL0 * s2 ≤ 1 := by rw [← hyR]; exact_mod_cast hy
  have hshc : Real.sinh (n * certL0 * s2) / (n * certL0 * s2) ≤
      ((BoydTeam.T7.Region3.shcUpQ ((n : ℚ) * L0q * s2) : ℚ) : ℝ) := by
    rw [shcUpQ_cast, hyR]; exact BoydF345A.Elementary.sinh_div_le_up hy0 hy1
  refine outsideTrace_le_cell_bound hP hu hc certL0_pos hL hn (sig := (sg : ℝ))
    (by rcases hsg with h | h <;> simp [h]) hs1 hs2 hx1 hx2 hshc ?_
  unfold BoydTeam.T7.Region3.cellBQstd
  rcases BoydTeam.T6.Raw.cellBQ_choice (BoydTeam.T7.Region3.stdCerts certs) (kIn P) s1 s2 x1 x2 n sg
    with h | ⟨c, hc, hcn, hcs, hcd, hle⟩
  · refine CellEvidence.trivial ?_
    have := (Rat.cast_le (K := ℝ)).mpr h
    push_cast at this
    linarith
  · have hc' := List.mem_filter.mp hc
    obtain ⟨C, ⟨hCn, hCs, hCd, hb⟩, hv⟩ :=
      hval c hc'.1 (Option.isNone_iff_eq_none.mp hc'.2)
    refine CellEvidence.certificate C hv (by rw [hCn, hcn]) (by rw [hCs]; exact_mod_cast hcs) ?_ ?_
    · rw [hCd]; exact_mod_cast hcd
    · have := (Rat.cast_le (K := ℝ)).mpr hle
      rw [BoydTeam.T10b.cornerQ_cast] at this
      have hB : C.toBudgetCoeffs = ⟨qv c.a, qv c.lam, qv c.w0, qv c.w1⟩ := hb
      rw [hB]
      exact this

theorem leafAcceptLow_iff_cellAccepted {k : ℕ} (hk : k ≤ 5) (sh x1 x2 : ℚ) (B : ℕ → ℤ → ℚ) :
    BoydTeam.T10b.LeafAcceptLow (k + 1) sh x1 x2 B ↔ CellAccepted k sh x1 x2 (toRealTable B) := by
  unfold BoydTeam.T10b.LeafAcceptLow CellAccepted
  refine or_congr ⟨fun h => by exact_mod_cast h, fun h => by exact_mod_cast h⟩
    (forall_congr' fun m => imp_congr_right fun _ => ?_)
  have e : (m < k + 1) ↔ m ≤ k := Nat.lt_succ_iff
  rw [e]
  exact imp_congr_right fun hmk => forall_congr' fun sg => imp_congr_right fun hsg =>
    accMS_iff_indexAccepted (by omega) sg hsg ..


theorem StageGroup.outsideTrace_le_cellBound_working {θ : ℝ} (hθ : θ ^ 3 = θ + 1) {G : StageGroup}
    (hG : ∀ l ∈ G.certs, ∀ c ∈ l, c.ann = none → StandardCertificateHolds c)
    (hwf : G.specs.all (StageSpec.wfB G.k) = true) (T : SplitTrees) :
    ∀ sp ∈ G.specs, ∀ P : ℤ[X], BoydAssembly.Admissible P → IsUnit (P.coeff 0) →
      ¬ BoydAssembly.Reciprocal P → BoydAssembly.kIn P = G.k → ¬ BoydAssembly.BoydIneq θ P →
      ∀ c, progMem G.k sp.slo sp.shi sp.ns sp.nx (T sp) c →
      (c.s1 : ℝ) ≤ 1 / (P.natDegree : ℝ) → 1 / (P.natDegree : ℝ) ≤ c.s2 →
      (c.x1 : ℝ) ≤ BoydAssembly.xOut P → BoydAssembly.xOut P ≤ c.x2 →
      ∀ n, 1 ≤ n → n ≤ G.k → ∀ sg : ℤ, (sg = 1 ∨ sg = -1) →
        (sg : ℝ) * BoydTeam.T4.Oout P n ≤ BoydTeam.T10.progBQ G.k G.specs G.certs sp c n sg := by
  intro sp hsp P hP hu hr hk hB c hc a1 a2 a3 a4 n hn1 hnk sg hsg
  obtain ⟨β₀, hβ₀, hmax, hL⟩ := BoydTeam.T10b.L_lt_of_not_boyd hθ hP hu hB
  have hP' := admissible_iff_working P |>.mpr hP
  have hwfs : sp.wfB G.k = true := List.all_eq_true.mp hwf sp hsp
  have hval : ∀ c ∈ BoydTeam.T10.certsOf G.specs G.certs sp, c.ann = none →
      StandardCertificateHolds c := fun c hc hn => by
    obtain ⟨l, hl, hcl⟩ := exists_mem_of_mem_stageCertificates hc
    exact hG l hl c hcl hn
  have h := outsideTrace_le_programBound hval hP' hu (noCircleRoot_of_not_reciprocal hP' hr)
    (house_eq_norm hβ₀ hmax ▸ hL) a1 a2
    a3 a4 hn1 hsg (cellWidth_le_one hwfs hc hnk)
  rw [show kIn P = G.k from hk] at h
  exact h

def CertData.toWorking (C : CertData) : BoydTeam.T4.CertData :=
  ⟨C.n, C.sign, C.minDegree, C.outerLevel, C.outerSlope, C.innerLevel, C.innerSlope, C.outerRadius,
    C.innerRadius, C.innerLogRadius, C.sinhRatio, C.denom, C.F⟩

theorem AnnulusValid.toWorking {L0 ρo ρi : ℝ} {C : CertData} (hv : AnnulusValid L0 C ρo ρi) :
    BoydTeam.T4.CertValidAnn L0 C.toWorking ρo ρi where
  hN := hv.denom_pos
  hn := hv.n_pos
  hF0 := hv.F_ne_zero
  hFroots := hv.roots_on_circle
  hd0 := hv.minDegree_pos
  hR1 := hv.outerRadius_ge
  hkap := hv.sinhRatio_ge
  C0a := hv.onUnitCircle_outer
  C1 := hv.onOuterCircle
  hρi := hv.innerAnnulus_pos
  hρ := hv.inner_lt_outer
  hρo := hv.outer_le_one
  C2o := hv.onAnnulusOuterCircle
  C2i := hv.onAnnulusInnerCircle

theorem certMatch_toWorking {c : CertRaw} {C : CertData} (h : RealisesCertificate c C) :
    BoydTeam.T10b.CertMatch c C.toWorking := by
  obtain ⟨hn, hs, hd, hb⟩ := h
  obtain ⟨ha, hl, h0, h1⟩ := (budget_eq_iff c _).mp hb
  exact ⟨hn, hs, hd, hl, ha, h0, h1⟩

theorem cap_lt_four {x Sm γ1 γ2 γ3 : ℝ} (hx0 : 0 ≤ x) (h1 : |γ1| ≤ 1) (h2 : |γ2| ≤ 1)
    (h3 : |γ3| ≤ 1)
    (hS0 : |Sm| ≤ 4 * 4 * Real.sinh x * ((1 - γ1 ^ 2) * (1 - γ2 ^ 2) * (1 - γ3 ^ 2)))
    (hcap : 4 * Real.sinh x * (1 - γ1 ^ 2) * (1 - γ2 ^ 2) < 1) : |Sm| < 4 := by
  obtain ⟨a1, -⟩ := BoydTeam.T3.one_sub_sq_mem h1
  obtain ⟨a2, -⟩ := BoydTeam.T3.one_sub_sq_mem h2
  obtain ⟨-, b3⟩ := BoydTeam.T3.one_sub_sq_mem h3
  have hsh : 0 ≤ Real.sinh x := Real.sinh_nonneg_iff.mpr hx0
  have hA : 0 ≤ 4 * Real.sinh x * (1 - γ1 ^ 2) * (1 - γ2 ^ 2) := by positivity
  have := mul_le_mul_of_nonneg_left b3 hA
  nlinarith

theorem mode_of_paramVerdict {P : ℤ[X]} (hP : BoydAssembly.Admissible P)
    (hu : IsUnit (P.coeff 0)) (hr : ¬ BoydAssembly.Reciprocal P) (hk : BoydAssembly.kIn P = 4)
    (hm : (BoydTeam.T10.datum 4 (by norm_num) P hP hu hr hk).m = 4) {sg : ℤ} {Bq sh : ℚ}
    (h : ParamVerdict 4 sg (BoydAssembly.xOut P) (BoydTeam.T3.dcin 4 P hP hu hr hk).γ
      (verdictThreshold 4 Bq sh)) :
    BoydF345Chain.Mode 4 (BoydAssembly.xOut P) (sh : ℝ) (Bq : ℝ)
      (((BoydTeam.T10.datum 4 (by norm_num) P hP hu hr hk).S 4 : ℚ) : ℝ)
      ((BoydTeam.T10.datum 4 (by norm_num) P hP hu hr hk).I 4) (sg : ℝ) := by
  refine BoydF345Chain.Mode.bb ((verdictThreshold 4 Bq sh : ℚ) : ℝ)
    (by unfold verdictThreshold; push_cast; ring) ?_
  have hg := fun j (h1 : 1 ≤ j) (h2 : j ≤ 4) =>
    BoydTeam.T3.datum_gam_le (by norm_num) P hP hu hr hk j h1 (by omega)
  rcases h with h | h
  · left
    rw [← In4_eq_trace rfl rfl rfl rfl] at h
    push_cast at h
    rw [BoydTeam.T3.datum_In4 (by norm_num) P hP hu hr hk (by omega)]
    push_cast
    linarith
  · right
    rw [paramRadiusCap_four] at h
    have hS0 := BoydTeam.T3.datum_S0 (by norm_num) P hP hu hr hk
    rw [hm, (BoydTeam.T3.prod_Ico1 _).2.2.2.1] at hS0
    push_cast at hS0 ⊢
    exact cap_lt_four (BoydTeam.T3.xOut_pos_of hP hu hr).le (hg 1 le_rfl (by norm_num))
      (hg 2 (by norm_num) (by norm_num)) (hg 3 (by norm_num) (by norm_num)) hS0 h

theorem confinedToAnnulus_iff_scOK {γ : ℕ → ℝ} {ρo ρi : ℝ} (ho : 0 < ρo) (hi : 0 < ρi) :
    ConfinedToAnnulus γ ρo ρi ↔ ∀ s : ℝ, (s = 1 ∨ s = -1) →
      BoydTeam.T4.scOK 4 (BoydTeam.T4.scale ρo (BoydTeam.T4.PQ γ s 4 0).1) ∧
      BoydTeam.T4.scOK 4 (Polynomial.reflect 4 (BoydTeam.T4.scale ρi (BoydTeam.T4.PQ γ s 4 0).1)) :=
  forall_congr' fun s => imp_congr_right fun _ => by
    rw [PQ_fst_eq_paramNumerator]
    exact (annulusTest_iff_rootsInAnnulus (by norm_num) (natDegree_paramNumerator_le _ _ _) ho
      hi).symm

theorem bChain_γ_eq {P : ℤ[X]} {deg : ℕ} {L : ℕ → ℝ} (B : BoydTeam.T4.BSeries P deg L) {m m' : ℕ}
    (hm : m ≤ deg) (hm' : m' ≤ deg) (j : ℕ) :
    (BoydTeam.T4.bChain B m hm).γ j = (BoydTeam.T4.bChain B m' hm').γ j := by
  simp only [BoydTeam.T4.bChain, BoydTeam.T4.SchurTrunc.withI, BoydTeam.T4.rawChain]
  split_ifs <;> rfl

theorem annConfirmed_of_confined {P : ℤ[X]} (hP : BoydAssembly.Admissible P)
    (hu : IsUnit (P.coeff 0)) (hr : ¬ BoydAssembly.Reciprocal P) (hk : BoydAssembly.kIn P = 4)
    {ρo ρi : ℝ} (ho : 0 < ρo) (hi : 0 < ρi)
    (h : ConfinedToAnnulus (Function.update (BoydTeam.T3.dcin 4 P hP hu hr hk).γ 0
      (Real.exp (-BoydAssembly.xOut P))) ρo ρi) :
    BoydTeam.T10b.AnnConfirmed hP hu hr 4 hk.symm.le ρo ρi := by
  intro s hs
  have key : ∀ g : ℕ → ℝ, (∀ i, i < 4 → g i = Function.update (BoydTeam.T3.dcin 4 P hP hu hr hk).γ
      0 (Real.exp (-BoydAssembly.xOut P)) i) → ∀ n, n = 4 →
      BoydTeam.T4.scOK n (BoydTeam.T4.scale ρo (BoydTeam.T4.PQ g s n 0).1) ∧
      BoydTeam.T4.scOK n
        (Polynomial.reflect n (BoydTeam.T4.scale ρi (BoydTeam.T4.PQ g s n 0).1)) := by
    rintro g hg n rfl
    rw [PQ_fst_eq_paramNumerator, paramNumerator, paramFraction_congr s 4 hg,
      ← paramNumerator, ← PQ_fst_eq_paramNumerator]
    exact (confinedToAnnulus_iff_scOK ho hi).mp h s hs
  refine key _ (fun i hi => ?_) _ hk
  have hnu := BoydTeam.T1.noUnimodularRoot_of_not_reciprocal hP hr
  rcases Nat.eq_zero_or_pos i with rfl | hi0
  · rw [Function.update_self]
    exact BoydTeam.T4.bChain_γ0 _ _ _
  · rw [Function.update_of_ne (by omega)]
    exact bChain_γ_eq (BoydTeam.T4.cIn hP.monic hu hnu) _
      (BoydTeam.T4.index_bound' hP hu hr).1 _

theorem annBQ_eq_annulusBound (a : CertRaw) (k : ℕ) (c : CellQ) :
    BoydTeam.T10b.annBQ a k c = annulusCornerBound a k c := by
  have hmax : BoydTeam.T7.Region3.qmax = max := by
    funext a b; rw [BoydTeam.T7.Region3.qmax, max_def]
  simp only [BoydTeam.T10b.annBQ, annulusCornerBound, cornerBound, certificateBound,
    BoydTeam.T7.Region3.cornerQ, BoydTeam.T7.Region3.certBoundQ, hmax]
  rfl

def toCellsEP {θ : ℝ} (hθ : θ ^ 3 = θ + 1)
    {trees : SplitTrees} (H : TrustedInputs trees) :
    BoydTeam.T10b.CellsEP θ groupK4Annulus.specs groupK4Annulus.certs where
  Ts := trees
  acceptedLow sp hsp c hc := by
    have h := (leafAcceptLow_iff_cellAccepted (k := 3) (by norm_num) _ _ _ _).mpr
      (H.annulusLeavesAccepted sp hsp c (StageGroup.leaf_of_progMem hc))
    rwa [StageGroup.cellBound_eq_progBQ] at h
  annValid sp _ a ha ro ri hann := by
    obtain ⟨l, hl, hal⟩ := exists_mem_of_mem_stageCertificates ha
    obtain ⟨C, hm, hv⟩ := H.annulusCertificates l hl a hal ro ri hann
    exact ⟨C.toWorking, certMatch_toWorking hm, hv.toWorking⟩
  obound := groupK4Annulus.outsideTrace_le_cellBound_working hθ
    (H.allStandardCertificates groupK4Annulus List.mem_cons_self) groupK4Annulus_wellFormed trees
  top sp hsp P hP hu hr hk hB c hc a1 a2 a3 a4 hm sg hsg _ := by
    have e4 : BoydTeam.T10.progBQ 4 groupK4Annulus.specs groupK4Annulus.certs sp c =
        groupK4Annulus.cellBound sp c := (StageGroup.cellBound_eq_progBQ _ _ _).symm
    rw [e4]
    rcases H.annulusTopAccepted sp hsp c (StageGroup.leaf_of_progMem hc) sg hsg with hacc | hbox
    · exact Or.inl ((accMS_iff_indexAccepted (by norm_num) sg hsg _ _ _ _).mpr hacc)
    have hO := groupK4Annulus.outsideTrace_le_cellBound_working hθ
      (H.allStandardCertificates groupK4Annulus List.mem_cons_self) groupK4Annulus_wellFormed trees
      sp hsp P hP hu hr hk hB c hc a1 a2 a3 a4
    have hp : ∀ n, 1 ≤ n → n ≤ 4 →
        BoydTeam.T4.Oout P n ≤ (groupK4Annulus.cellBound sp c n 1 : ℝ) := fun n h1 h2 => by
      have := hO n h1 h2 1 (Or.inl rfl); simpa [StageGroup.cellBound_eq_progBQ] using this
    have hn : ∀ n, 1 ≤ n → n ≤ 4 →
        -BoydTeam.T4.Oout P n ≤ (groupK4Annulus.cellBound sp c n (-1) : ℝ) := fun n h1 h2 => by
      have := hO n h1 h2 (-1) (Or.inr rfl); push_cast at this
      simp only [StageGroup.cellBound_eq_progBQ]; linarith
    have e : ∀ n, 1 ≤ n → n < 4 → (BoydTeam.T10.datum 4 (by norm_num) P hP hu hr hk).I n =
        -BoydTeam.T4.Oout P n := fun n h1 h2 =>
      BoydTeam.T3.datum_I_neg_O (by norm_num) P hP hu hr hk n h1 (by omega)
    have e1 := (BoydTeam.T3.datum_In1 (by norm_num) P hP hu hr hk (by omega)).symm.trans
      (e 1 le_rfl (by norm_num))
    have e2 := (BoydTeam.T3.datum_In2 (by norm_num) P hP hu hr hk (by omega)).symm.trans
      (e 2 (by norm_num) (by norm_num))
    have e3 := (BoydTeam.T3.datum_In3 (by norm_num) P hP hu hr hk (by omega)).symm.trans
      (e 3 (by norm_num) (by norm_num))
    have hg := fun j (h1 : 1 ≤ j) (h2 : j ≤ 4) =>
      BoydTeam.T3.datum_gam_le (by norm_num) P hP hu hr hk j h1 (by omega)
    rcases hbox (BoydAssembly.xOut P) (BoydTeam.T3.dcin 4 P hP hu hr hk).γ a3 a4 hg
      (fun n h1 h4 => by
        simp only [toRealTable]
        interval_cases n
        · rw [← In1_eq_trace rfl, e1]
          exact ⟨by linarith [hp 1 le_rfl (by norm_num)], hn 1 le_rfl (by norm_num)⟩
        · rw [← In2_eq_trace rfl rfl, e2]
          exact ⟨by linarith [hp 2 (by norm_num) (by norm_num)],
            hn 2 (by norm_num) (by norm_num)⟩
        · rw [← In3_eq_trace rfl rfl rfl, e3]
          exact ⟨by linarith [hp 3 (by norm_num) (by norm_num)],
            hn 3 (by norm_num) (by norm_num)⟩)
      with hstd | ⟨a, ha, ro, ri, hann, hconf, hb⟩
    · exact Or.inr (Or.inl (mode_of_paramVerdict hP hu hr hk hm hstd))
    · obtain ⟨l, hl, hal⟩ := exists_mem_of_mem_stageCertificates (List.mem_of_mem_filter ha)
      obtain ⟨C, -, hv⟩ := H.annulusCertificates l hl a hal ro ri hann
      exact Or.inr (Or.inr ⟨a, ha, ro, ri, hann, annConfirmed_of_confined hP hu hr hk
        (hv.innerAnnulus_pos.trans hv.inner_lt_outer) hv.innerAnnulus_pos hconf,
        mode_of_paramVerdict hP hu hr hk hm (annBQ_eq_annulusBound a 4 c ▸ hb)⟩)

def tagToWorking : Tag → BoydTeam.T5.Tag
  | .split f g => .split f g
  | .cyc n q => .cyc n q
  | .fam k pos => .fam k pos

theorem ladd_eq_working : ∀ l m : List ℤ, ladd l m = BoydTeam.T5.ladd l m
  | [], _ => rfl
  | _ :: _, [] => rfl
  | a :: l, b :: m => by simp only [ladd, BoydTeam.T5.ladd, ladd_eq_working l m]

theorem lmul_eq_working : ∀ f g : List ℤ, lmul f g = BoydTeam.T5.lmul f g
  | [], _ => rfl
  | c :: f, g => by simp only [lmul, BoydTeam.T5.lmul, ladd_eq_working, lmul_eq_working f g]

theorem nonconst_eq_working : ∀ f : List ℤ, nonconst f = BoydTeam.T5.nonconst f
  | [] => rfl
  | _ :: _ => rfl

theorem checkTag_eq_working (d : ℕ) (e : List ℤ) :
    ∀ t : Tag, checkTag d e t = BoydTeam.T5.checkTag d e (tagToWorking t)
  | .split f g => by
    simp only [checkTag, BoydTeam.T5.checkTag, tagToWorking, lmul_eq_working, nonconst_eq_working]
  | .cyc n q => by
    simp only [checkTag, BoydTeam.T5.checkTag, tagToWorking, lmul_eq_working, xpowSubOne,
      BoydTeam.T5.xpowSubOne, ladd_eq_working, mono, BoydTeam.T5.mono]
  | .fam k pos => by
    simp only [checkTag, BoydTeam.T5.checkTag, tagToWorking, famList, BoydTeam.T5.famList,
      ladd_eq_working, mono, BoydTeam.T5.mono]

theorem TrustedInputs.workingSearch
    {trees : SplitTrees} (H : TrustedInputs trees) :
    ∀ d : ℕ, 10 ≤ d → d ≤ 31 → ∃ cert : List (List ℤ × BoydTeam.T5.Tag),
      BoydTeam.T5.CertOK d cert = true ∧
        BoydTeam.T5.SearchComplete d (BoydTeam.T5.rhoTab d) (cert.map Prod.fst) := by
  intro d h10 h31
  obtain ⟨cert, hok, hout⟩ := H.searchOutput d h10 h31
  refine ⟨cert.map (fun p => (p.1, tagToWorking p.2)), ?_, ?_⟩
  · simp only [CertOK, BoydTeam.T5.CertOK, List.all_eq_true, List.mem_map] at hok ⊢
    rintro _ ⟨p, hp, rfl⟩
    rw [← checkTag_eq_working]
    exact hok p hp
  · rw [List.map_map, ← rhoTab_eq_working]
    exact (searchProgramOutput_iff_working _ _ _).mp hout

end

end BoydClean
