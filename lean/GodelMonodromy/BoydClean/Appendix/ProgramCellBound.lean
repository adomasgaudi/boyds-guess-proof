import GodelMonodromy.BoydClean.Appendix.StageGrid
import GodelMonodromy.BoydClean.Certificate.CellBound

namespace BoydClean

open BoydTeam.T2 (StageSpec CellQ CertRaw SplitTree QR qv progMem)
open Polynomial

noncomputable section

theorem cellS2_le_shi {k : ℕ} {sp : StageSpec} {T : ℕ → ℕ → SplitTree} {c : CellQ}
    (hwf : sp.wfB k = true) (hc : progMem k sp.slo sp.shi sp.ns sp.nx T c) : c.s2 ≤ sp.shi := by
  obtain ⟨i, hi, j, -, -, h2, -⟩ := hc
  obtain ⟨hns, -, -, h1, -⟩ := gridBounds_of_wellFormed hwf
  have hns' : (0 : ℚ) < sp.ns := by exact_mod_cast hns
  have hq : ((i : ℚ) + 1) / sp.ns ≤ 1 := (div_le_one hns').mpr (by exact_mod_cast hi)
  have hd : 0 ≤ sp.shi - sp.slo := by linarith
  rw [h2, BoydTeam.T2.s2Q]
  calc sp.slo + (sp.shi - sp.slo) * ((i : ℚ) + 1) / sp.ns
      = sp.slo + (sp.shi - sp.slo) * (((i : ℚ) + 1) / sp.ns) := by ring
    _ ≤ sp.slo + (sp.shi - sp.slo) * 1 := by gcongr
    _ = sp.shi := by ring

theorem cellWidth_le_one {k : ℕ} {sp : StageSpec} {T : ℕ → ℕ → SplitTree} {c : CellQ}
    (hwf : sp.wfB k = true) (hc : progMem k sp.slo sp.shi sp.ns sp.nx T c) {n : ℕ} (hn : n ≤ k) :
    (n : ℚ) * certL0q * c.s2 ≤ 1 := by
  obtain ⟨-, -, h0, h1, hk⟩ := gridBounds_of_wellFormed hwf
  have hs := cellS2_le_shi hwf hc
  have hs0 : 0 ≤ c.s2 := by
    obtain ⟨i, -, j, -, -, h2, -⟩ := hc
    rw [h2, BoydTeam.T2.s2Q]
    have hd : 0 ≤ sp.shi - sp.slo := by linarith
    have := div_nonneg (mul_nonneg hd (by positivity : (0 : ℚ) ≤ (i : ℚ) + 1))
      (Nat.cast_nonneg (α := ℚ) sp.ns)
    linarith
  have hL1 : certL0q ≤ 1 := by unfold certL0q; norm_num
  have hL0 : 0 ≤ certL0q := by unfold certL0q; norm_num
  have hnk : (n : ℚ) ≤ k := by exact_mod_cast hn
  have hk0 : (0 : ℚ) ≤ k := Nat.cast_nonneg k
  calc (n : ℚ) * certL0q * c.s2 ≤ k * certL0q * sp.shi := by gcongr
    _ = certL0q * (k * sp.shi) := by ring
    _ ≤ certL0q * 1 := by gcongr
    _ ≤ 1 := by linarith

theorem exists_mem_of_mem_stageCertificates {specs : List StageSpec} {certs : List (List CertRaw)}
    {sp : StageSpec} {c : CertRaw} (h : c ∈ stageCertificates specs certs sp) :
    ∃ l ∈ certs, c ∈ l := by
  unfold stageCertificates at h
  cases hf : (specs.zip certs).find? (fun p => sameStage p.1 sp) with
  | none => simp [hf] at h
  | some p =>
    rw [hf] at h
    exact ⟨p.2, (List.of_mem_zip (List.mem_of_find?_eq_some hf)).2, h⟩

theorem cornerBound_cast (a : CertRaw) (k : ℕ) (c : CellQ) :
    ((cornerBound a k c : ℚ) : ℝ) =
      cornerMax (certBound (a.budget) certL0 k) c.s1 c.s2 c.x1 c.x2 := by
  rw [certL0_eq_cast]
  simp only [cornerBound, certificateBound, cornerMax, certBound, CertRaw.budget,
    CertRaw.outerLevelQ, CertRaw.outerSlopeQ, CertRaw.innerLevelQ, CertRaw.innerSlopeQ]
  push_cast
  rfl

theorem foldl_min_eq_or_mem (l : List ℚ) (b : ℚ) : l.foldl min b = b ∨ l.foldl min b ∈ l := by
  induction l generalizing b with
  | nil => exact Or.inl rfl
  | cons a l ih =>
    simp only [List.foldl_cons, List.mem_cons]
    rcases ih (min b a) with h | h
    · rcases min_choice b a with h' | h'
      · exact Or.inl (h.trans h')
      · exact Or.inr (Or.inl (h.trans h'))
    · exact Or.inr (Or.inr h)

theorem sinhRatio_le_upper {y : ℝ} (h0 : 0 < y) (h1 : y ≤ 1) :
    Real.sinh y / y ≤ 1 + y ^ 2 / 6 + y ^ 4 / 120 + 2 * y ^ 6 / 5040 := by
  have ha : |y| ≤ 1 := by rw [abs_of_pos h0]; exact h1
  have hb : |-y| ≤ 1 := by rw [abs_neg]; exact ha
  have e1 := Real.exp_bound ha (n := 8) (by norm_num)
  have e2 := Real.exp_bound hb (n := 8) (by norm_num)
  rw [abs_neg, abs_of_pos h0] at e2
  rw [abs_of_pos h0] at e1
  simp only [Finset.sum_range_succ, Finset.sum_range_zero, Nat.factorial] at e1 e2
  norm_num at e1 e2
  have u1 := (abs_le.mp e1).2
  have u2 := (abs_le.mp e2).1
  have hy8 : y ^ 8 ≤ y ^ 7 := pow_le_pow_of_le_one h0.le h1 (by norm_num)
  have hy7 : 0 ≤ y ^ 7 := pow_nonneg h0.le 7
  rw [div_le_iff₀ h0, Real.sinh_eq]
  nlinarith

theorem outsideTrace_le_tableBound {certs : List CertRaw}
    (hval : ∀ c ∈ certs, c.annulusRadii = none → StandardCertificateHolds c)
    {P : ℤ[X]} (hP : Admissible P) (hu : IsUnit (P.coeff 0)) (hc : NoCircleRoot P)
    (hL : (P.natDegree : ℝ) * Real.log (house P) < certL0) {c : CellQ}
    (hs1 : (c.s1 : ℝ) ≤ 1 / (P.natDegree : ℝ)) (hs2 : 1 / (P.natDegree : ℝ) ≤ c.s2)
    (hx1 : (c.x1 : ℝ) ≤ logMahler P) (hx2 : logMahler P ≤ c.x2) {n : ℕ} (hn : 1 ≤ n) {sg : ℤ}
    (hsg : sg = 1 ∨ sg = -1) (hy : (n : ℚ) * certL0q * c.s2 ≤ 1) :
    (sg : ℝ) * outsideTrace P n ≤ (tableBound certs (kIn P) c n sg : ℝ) := by
  have hd : (0 : ℝ) < P.natDegree := by exact_mod_cast hP.natDegree_pos
  have hs2p : (0 : ℝ) < c.s2 := lt_of_lt_of_le (by positivity) hs2
  have hyR : (((n : ℚ) * certL0q * c.s2 : ℚ) : ℝ) = (n : ℝ) * certL0 * c.s2 := by
    rw [certL0_eq_cast]; push_cast; ring
  have hy0 : (0 : ℝ) < n * certL0 * c.s2 := by
    have : (0 : ℝ) < n := by exact_mod_cast hn
    have := certL0_pos
    positivity
  have hy1 : (n : ℝ) * certL0 * c.s2 ≤ 1 := by rw [← hyR]; exact_mod_cast hy
  have hshc : Real.sinh (n * certL0 * c.s2) / (n * certL0 * c.s2) ≤
      ((sinhRatioUpper ((n : ℚ) * certL0q * c.s2) : ℚ) : ℝ) := by
    rw [sinhRatioUpper]; push_cast; rw [← hyR]; push_cast
    have := sinhRatio_le_upper (y := (n : ℝ) * certL0 * c.s2) hy0 hy1
    rw [certL0_eq_cast] at this
    push_cast at this
    exact this
  refine outsideTrace_le_cell_bound hP hu hc certL0_pos hL hn (sig := (sg : ℝ))
    (by rcases hsg with h | h <;> simp [h]) hs1 hs2 hx1 hx2 hshc ?_
  have hround := lt_roundUp7 (((certs.filter (certificateApplies n sg c)).map
    (cornerBound · (kIn P) c)).foldl min (trivialBound n c))
  rcases foldl_min_eq_or_mem (((certs.filter (certificateApplies n sg c)).map
    (cornerBound · (kIn P) c))) (trivialBound n c) with h | h
  · refine CellEvidence.trivial ?_
    rw [h] at hround
    have := (Rat.cast_lt (K := ℝ)).mpr hround
    rw [tableBound, h]
    have h2 : ((trivialBound n c : ℚ) : ℝ) =
        2 * n * ((sinhRatioUpper ((n : ℚ) * certL0q * c.s2) : ℚ) : ℝ) * c.x2 := by
      simp only [trivialBound]; push_cast; ring
    linarith
  · obtain ⟨a, ha, hae⟩ := List.mem_map.mp h
    have ha' := List.mem_filter.mp ha
    simp only [certificateApplies, Bool.and_eq_true, decide_eq_true_eq] at ha'
    obtain ⟨hal, han, has, hd0, hnone⟩ := ha'
    obtain ⟨C, ⟨hCn, hCs, hCd, hb⟩, hv⟩ :=
      hval a hal (Option.isNone_iff_eq_none.mp hnone)
    refine CellEvidence.certificate C hv (by rw [hCn, han]) (by rw [hCs, has]) ?_ ?_
    · rw [hCd]; exact_mod_cast hd0
    · have hae' : cornerBound a (kIn P) c = _ := hae
      rw [hb, ← cornerBound_cast, tableBound, ← hae']
      exact_mod_cast (lt_roundUp7 _).le

end

end BoydClean
