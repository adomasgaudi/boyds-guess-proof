import GodelMonodromy.BoydClean.Appendix.TrustedInputs
import GodelMonodromy.BoydTeam.T6.Stage31

namespace BoydClean

open BoydTeam.T2 (CertRaw qv)

noncomputable section

def ofT4 (C : BoydTeam.T4.CertData) : CertData where
  outerLevel := C.a
  outerSlope := C.lam
  innerLevel := C.w0
  innerSlope := C.w1
  n := C.n
  sign := C.sig
  minDegree := C.d0
  outerRadius := C.R1
  innerRadius := C.r2
  innerLogRadius := C.Lam
  sinhRatio := C.kap
  denom := C.N
  F := C.F

theorem exp_mul_min_le_left {N : ℕ} {a b x : ℝ} (h : x ≤ Real.exp (N * min a b)) :
    x ≤ Real.exp (N * a) :=
  h.trans (Real.exp_le_exp.mpr (mul_le_mul_of_nonneg_left (min_le_left _ _) (Nat.cast_nonneg _)))

theorem exp_mul_min_le_right {N : ℕ} {a b x : ℝ} (h : x ≤ Real.exp (N * min a b)) :
    x ≤ Real.exp (N * b) :=
  h.trans (Real.exp_le_exp.mpr (mul_le_mul_of_nonneg_left (min_le_right _ _) (Nat.cast_nonneg _)))

theorem certValid_ofT4 {L0 : ℝ} {C : BoydTeam.T4.CertData} (hv : BoydTeam.T4.CertValid L0 C) :
    CertValid L0 (ofT4 C) where
  denom_pos := hv.hN
  n_pos := hv.hn
  F_ne_zero := hv.hF0
  roots_on_circle := hv.hFroots
  minDegree_pos := hv.hd0
  outerRadius_ge := hv.hR1
  sinhRatio_ge := hv.hkap
  innerRadius_pos := hv.hr2
  innerRadius_le := hv.hr2L
  innerLogRadius_ge := hv.hLam
  innerSlope_nonpos := hv.hw1
  sign_eq := hv.hsig
  onUnitCircle_outer θ := exp_mul_min_le_left (hv.C0 θ)
  onUnitCircle_inner θ := exp_mul_min_le_right (hv.C0 θ)
  onOuterCircle := hv.C1
  onInnerCircle := hv.C2

theorem certL0_eq_T6 : BoydTeam.T6.Raw.L0R = certL0 := by
  rw [certL0_eq_cast]
  unfold BoydTeam.T6.Raw.L0R certL0q
  push_cast
  ring

theorem rawValue_eq_qv (p : BoydTeam.T2.QR) : BoydTeam.T6.Raw.qR p = ((qv p : ℚ) : ℝ) := by
  unfold BoydTeam.T6.Raw.qR qv
  push_cast
  ring

theorem standardCertificateHolds_of_T6 {c : CertRaw} {R1 kap : ℕ × ℕ}
    (hv : BoydTeam.T4.CertValid BoydTeam.T6.Raw.L0R (BoydTeam.T6.Raw.toCD c R1 kap)) :
    StandardCertificateHolds c :=
  ⟨ofT4 (BoydTeam.T6.Raw.toCD c R1 kap), ⟨rfl, rfl, rfl, (budget_eq_iff c _).mpr
    ⟨rawValue_eq_qv _, rawValue_eq_qv _, rawValue_eq_qv _, rawValue_eq_qv _⟩⟩,
    certL0_eq_T6 ▸ certValid_ofT4 hv⟩

theorem standardCertificateHolds_k2_31_41 :
    ∀ c ∈ BoydTeam.T2.CertData.k2_31_41, StandardCertificateHolds c :=
  fun c hc => standardCertificateHolds_of_T6 (BoydTeam.T6.S31.all_valid c hc)

theorem TrustedInputs.allStandardCertificates {trees} (H : TrustedInputs trees) :
    ∀ G ∈ allGroups, ∀ l ∈ G.certs, ∀ c ∈ l, c.annulusRadii = none →
      StandardCertificateHolds c := by
  intro G hG l hl c hc hn
  by_cases hk : l ∈ kernelCheckedCertificates
  · simp only [kernelCheckedCertificates, List.mem_singleton] at hk
    subst hk
    exact standardCertificateHolds_k2_31_41 c hc
  · exact H.standardCertificates G hG l hl hk c hc hn

end

end BoydClean
