import GodelMonodromy.BoydClean.Certificate.CellBound
import GodelMonodromy.BoydClean.Schur.Confinement
import GodelMonodromy.BoydClean.Basic.UnitCircle
import GodelMonodromy.BoydTeam.T4.OBound
import GodelMonodromy.BoydTeam.T4.ConfineP
import GodelMonodromy.BoydClean.Certificate.AnnulusCert
import GodelMonodromy.BoydClean.Appendix.KernelCertificates

namespace BoydClean.CrossCheck.R3

open Polynomial BoydClean

noncomputable section

theorem strip_bound_same : @norm_le_one_on_strip = @BoydF345A.StripMax.strip_bound := rfl

theorem outside_max_same : @outer_annulus_bound = @BoydF345A.CertOutside.outside_max := rfl

theorem inside_max_same : @inner_annulus_bound = @BoydF345A.CertInside.inside_max := rfl

theorem certBound_eq (c : BudgetCoeffs) (L0 k s x : ℝ) :
    certBound c L0 k s x =
      BoydF345Chain.certBound c.outerSlope L0 c.outerLevel c.innerLevel c.innerSlope k s x := rfl

theorem cornerMax_eq : BoydClean.cornerMax = BoydF345Chain.cornerMax := rfl

theorem corner_bound_from_clean {lam L0 a w0 w1 k s s1 s2 x x1 x2 : ℝ} (hL : 0 ≤ L0)
    (hs1 : s1 ≤ s) (hs2 : s ≤ s2) (hx1 : x1 ≤ x) (hx2 : x ≤ x2) :
    BoydF345Chain.certBound lam L0 a w0 w1 k s x ≤
      BoydF345Chain.cornerMax (BoydF345Chain.certBound lam L0 a w0 w1 k) s1 s2 x1 x2 :=
  certBound_le_cornerMax ⟨a, lam, w0, w1⟩ hL hs1 hs2 hx1 hx2

theorem le_exp_mul_min {N : ℕ} {a b x : ℝ} (ha : x ≤ Real.exp (N * a))
    (hb : x ≤ Real.exp (N * b)) : x ≤ Real.exp (N * min a b) := by
  rcases min_choice a b with h | h <;> rw [h] <;> assumption

theorem certValid_toT4 {L0 : ℝ} {C : BoydTeam.T4.CertData} (hv : CertValid L0 (ofT4 C)) :
    BoydTeam.T4.CertValid L0 C :=
  ⟨hv.denom_pos, hv.sign_eq, hv.n_pos, hv.F_ne_zero, hv.roots_on_circle, hv.minDegree_pos,
    hv.outerRadius_ge, hv.innerRadius_pos, hv.innerRadius_le, hv.innerLogRadius_ge, hv.sinhRatio_ge,
    hv.innerSlope_nonpos,
    fun θ => le_exp_mul_min (hv.onUnitCircle_outer θ) (hv.onUnitCircle_inner θ), hv.onOuterCircle,
    hv.onInnerCircle⟩

theorem admissible_of_working {P : ℤ[X]} (hP : BoydAssembly.Admissible P) : Admissible P :=
  ⟨hP.monic, hP.irred, hP.coeff0, hP.noncyc⟩

theorem cert_lemma_from_clean {P : ℤ[X]} (hP : BoydAssembly.Admissible P)
    (hu : IsUnit (P.coeff 0)) (hnr : ¬ BoydAssembly.Reciprocal P) {L0 : ℝ} (hL0 : 0 < L0)
    {C : BoydTeam.T4.CertData} (hv : BoydTeam.T4.CertValid L0 C) {β0 : ℂ}
    (hβ0 : β0 ∈ BoydAssembly.rts P) (hmax : ∀ β ∈ BoydAssembly.rts P, ‖β‖ ≤ ‖β0‖)
    (hL : (P.natDegree : ℝ) * Real.log ‖β0‖ < L0) (hd0 : C.d0 ≤ P.natDegree) :
    C.sig * BoydTeam.T4.Oout P C.n ≤
      BoydF345Chain.certBound C.lam L0 C.a C.w0 C.w1 (BoydAssembly.kIn P) (1 / P.natDegree)
        (BoydAssembly.xOut P) :=
  cert_lemma (C := ofT4 C) (admissible_of_working hP) hu
    (noCircleRoot_of_not_reciprocal (admissible_of_working hP) hnr) hL0 (certValid_ofT4 hv)
    (house_eq_norm hβ0 hmax ▸ hL) hd0

theorem trivial_bound_from_clean {P : ℤ[X]} {β0 : ℂ}
    (hmax : ∀ β ∈ BoydAssembly.rts P, ‖β‖ ≤ ‖β0‖) (n : ℕ) (hn : 1 ≤ n) {y : ℝ} (hy0 : 0 < y)
    (hy : n * Real.log ‖β0‖ ≤ y) :
    |BoydTeam.T4.Oout P n| ≤ 2 * n * BoydAssembly.xOut P * (Real.sinh y / y) := by
  refine abs_outsideTrace_le hn hy0 ?_
  rcases (Real.sSup_nonneg (fun _ ⟨_, _, h⟩ => h ▸ norm_nonneg _) :
    0 ≤ house P).lt_or_eq with h | h
  · exact le_trans (mul_le_mul_of_nonneg_left
      (Real.log_le_log h (house_le (norm_nonneg _) hmax)) (Nat.cast_nonneg _)) hy
  · rw [show house P = 0 from h.symm, Real.log_zero, mul_zero]
    exact hy0.le

theorem obound_of_cell_from_clean {P : ℤ[X]} (hP : BoydAssembly.Admissible P)
    (hu : IsUnit (P.coeff 0)) (hnr : ¬ BoydAssembly.Reciprocal P) {L0 : ℝ} (hL0 : 0 < L0)
    {β0 : ℂ} (hβ0 : β0 ∈ BoydAssembly.rts P) (hmax : ∀ β ∈ BoydAssembly.rts P, ‖β‖ ≤ ‖β0‖)
    (hL : (P.natDegree : ℝ) * Real.log ‖β0‖ < L0)
    {s1 s2 x1 x2 sig Bcell shc : ℝ} {n : ℕ} (hn : 1 ≤ n) (hsig : sig = 1 ∨ sig = -1)
    (hs1 : s1 ≤ 1 / (P.natDegree : ℝ)) (hs2 : 1 / (P.natDegree : ℝ) ≤ s2)
    (hx1 : x1 ≤ BoydAssembly.xOut P) (hx2 : BoydAssembly.xOut P ≤ x2)
    (hshc : Real.sinh (n * L0 * s2) / (n * L0 * s2) ≤ shc)
    (hchoice : 2 * n * x2 * shc ≤ Bcell ∨ ∃ C : BoydTeam.T4.CertData,
      BoydTeam.T4.CertValid L0 C ∧ C.n = n ∧ C.sig = sig ∧ s2 * C.d0 ≤ 1 ∧
      BoydF345Chain.cornerMax (BoydF345Chain.certBound C.lam L0 C.a C.w0 C.w1 (BoydAssembly.kIn P))
        s1 s2 x1 x2 ≤ Bcell) :
    sig * BoydTeam.T4.Oout P n ≤ Bcell := by
  refine outsideTrace_le_cell_bound (admissible_of_working hP) hu
    (noCircleRoot_of_not_reciprocal (admissible_of_working hP) hnr) hL0
    (house_eq_norm hβ0 hmax ▸ hL) hn hsig
    hs1 hs2 hx1 hx2
    hshc ?_
  rcases hchoice with h | ⟨C, hv, hCn, hCs, hd0, hle⟩
  · exact CellEvidence.trivial h
  · exact CellEvidence.certificate (ofT4 C) (certValid_ofT4 hv) hCn hCs hd0 hle

theorem rootsIn_of_T4_scOK_shape {u : ℝ[X]} (h : PassesSchurCohnTest u) :
    BoydTeam.T3.Blaschke.RootsIn u :=
  h.rootsInDisc

theorem annulusValid_ofT4 {L0 ρo ρi : ℝ} {C : BoydTeam.T4.CertData}
    (hv : BoydTeam.T4.CertValidAnn L0 C ρo ρi) : AnnulusValid L0 (ofT4 C) ρo ρi where
  denom_pos := hv.hN
  n_pos := hv.hn
  F_ne_zero := hv.hF0
  roots_on_circle := hv.hFroots
  minDegree_pos := hv.hd0
  outerRadius_ge := hv.hR1
  sinhRatio_ge := hv.hkap
  onUnitCircle_outer := hv.C0a
  onOuterCircle := hv.C1
  innerAnnulus_pos := hv.hρi
  inner_lt_outer := hv.hρ
  outer_le_one := hv.hρo
  onAnnulusOuterCircle := hv.C2o
  onAnnulusInnerCircle := hv.C2i

theorem cert_lemma_ann_from_clean {P : ℤ[X]} (hP : BoydAssembly.Admissible P)
    (hu : IsUnit (P.coeff 0)) (hnr : ¬ BoydAssembly.Reciprocal P) {L0 : ℝ} (hL0 : 0 < L0)
    {C : BoydTeam.T4.CertData} {ρo ρi : ℝ} (hv : BoydTeam.T4.CertValidAnn L0 C ρo ρi) {β0 : ℂ}
    (hβ0 : β0 ∈ BoydAssembly.rts P) (hmax : ∀ β ∈ BoydAssembly.rts P, ‖β‖ ≤ ‖β0‖)
    (hL : (P.natDegree : ℝ) * Real.log ‖β0‖ < L0) (hd0 : C.d0 ≤ P.natDegree)
    (hann : ∀ β ∈ BoydTeam.T4.Rin P, ρi ≤ ‖β‖ ∧ ‖β‖ ≤ ρo) :
    C.sig * BoydTeam.T4.Oout P C.n ≤
      BoydF345Chain.certBound C.lam L0 C.a C.w0 C.w1 (BoydAssembly.kIn P) (1 / P.natDegree)
        (BoydAssembly.xOut P) :=
  cert_lemma_annulus (C := ofT4 C) (admissible_of_working hP) hu
    (noCircleRoot_of_not_reciprocal (admissible_of_working hP) hnr) hL0 (annulusValid_ofT4 hv)
    (house_eq_norm hβ0 hmax ▸ hL) hd0
    hann

end

end BoydClean.CrossCheck.R3
