import GodelMonodromy.BoydClean.Certificate.CertLemma
import GodelMonodromy.BoydClean.Schur.Confinement
import GodelMonodromy.BoydClean.Reduction.RootPolys

namespace BoydClean

open Polynomial Complex

noncomputable section

structure AnnulusValid (L0 : ℝ) (C : CertData) (ρo ρi : ℝ) : Prop extends OuterValid L0 C where
  innerAnnulus_pos : 0 < ρi
  inner_lt_outer : ρi < ρo
  outer_le_one : ρo ≤ 1
  onAnnulusOuterCircle : ∀ θ : ℝ, ‖C.Fc.eval ((ρo : ℂ) * exp (θ * I))‖ ≤
    Real.exp (C.denom * (C.innerLevel + C.innerSlope * Real.log (1 / ρo)))
  onAnnulusInnerCircle : ∀ θ : ℝ, ‖C.Fc.eval ((ρi : ℂ) * exp (θ * I))‖ ≤
    Real.exp (C.denom * (C.innerLevel + C.innerSlope * Real.log (1 / ρi)))

theorem AnnulusValid.potential_le_inner_budget {L0 ρo ρi : ℝ} {C : CertData}
    (hv : AnnulusValid L0 C ρo ρi) {β : ℂ} (hβi : ρi ≤ ‖β‖) (hβo : ‖β‖ ≤ ρo) (hβ1 : ‖β‖ < 1) :
    C.potential β ≤ C.innerLevel + C.innerSlope * (-Real.log ‖β‖) := by
  have hβ0 : β ≠ 0 := by intro h; rw [h, norm_zero] at hβi; linarith [hv.innerAnnulus_pos]
  have hw : exp (Complex.log β) = β := Complex.exp_log hβ0
  have hb := inner_band_bound (fun z => C.Fc.eval z) (Polynomial.differentiable _) C.denom
    C.innerLevel C.innerSlope hv.innerAnnulus_pos hv.inner_lt_outer hv.onAnnulusInnerCircle
    hv.onAnnulusOuterCircle (Complex.log β)
    (by rw [Complex.log_re]; exact Real.log_le_log hv.innerAnnulus_pos hβi)
    (by rw [Complex.log_re]; exact Real.log_le_log (norm_pos_iff.mpr hβ0) hβo)
  rw [hw, Complex.log_re] at hb
  have hF : 0 < ‖C.Fc.eval β‖ := norm_pos_iff.mpr (hv.toCertShape.eval_ne_zero (ne_of_lt hβ1))
  have hN : (0 : ℝ) < C.denom := by exact_mod_cast hv.denom_pos
  have hlog := Real.log_le_log hF hb
  rw [Real.log_exp] at hlog
  rw [CertData.potential, div_le_iff₀ hN]
  linarith

theorem cert_lemma_annulus {P : ℤ[X]} (hP : Admissible P) (hu : IsUnit (P.coeff 0))
    (hc : NoCircleRoot P) {L0 : ℝ} (hL0 : 0 < L0) {C : CertData} {ρo ρi : ℝ}
    (hv : AnnulusValid L0 C ρo ρi) (hL : (P.natDegree : ℝ) * Real.log (house P) < L0)
    (hd0 : C.minDegree ≤ P.natDegree)
    (hann : ∀ β ∈ insideRoots P, ‖β‖ ∈ Set.Icc ρi ρo) :
    C.sign * outsideTrace P C.n ≤
      certBound C.toBudgetCoeffs L0 (kIn P) (1 / P.natDegree) (logMahler P) :=
  cert_lemma_core hP hu hc hL0 hv.toOuterValid hL hd0 fun β hβ =>
    hv.potential_le_inner_budget (hann β hβ).1 (hann β hβ).2 (Multiset.mem_filter.mp hβ).2

theorem insideRoots_confined {P : ℤ[X]} (hP : CircleFreeUnit P) {ρo ρi : ℝ} (hρo : 0 < ρo)
    (hρi : 0 < ρi) (hOut : PassesSchurCohnTest (dilate ρo (insidePoly P)))
    (hIn : PassesSchurCohnTest (dilate (1 / ρi) (insidePoly P).reverse)) :
    ∀ β ∈ insideRoots P, ‖β‖ ∈ Set.Ioo ρi ρo := by
  intro β hβ
  have h := norm_mem_Ioo_of_passesSchurCohnTest (coeff_zero_insidePoly_ne_zero hP) hρo
    (one_div_pos.mpr hρi) hOut hIn (aeval_insidePoly_eq_zero hβ)
  rw [one_div_one_div] at h
  exact h

theorem cert_lemma_confined {P : ℤ[X]} (hP : Admissible P) (hu : IsUnit (P.coeff 0))
    (hc : NoCircleRoot P) {L0 : ℝ} (hL0 : 0 < L0) {C : CertData} {ρo ρi : ℝ}
    (hv : AnnulusValid L0 C ρo ρi)
    (hOut : PassesSchurCohnTest (dilate ρo (insidePoly P)))
    (hIn : PassesSchurCohnTest (dilate (1 / ρi) (insidePoly P).reverse))
    (hL : (P.natDegree : ℝ) * Real.log (house P) < L0) (hd0 : C.minDegree ≤ P.natDegree) :
    C.sign * outsideTrace P C.n ≤
      certBound C.toBudgetCoeffs L0 (kIn P) (1 / P.natDegree) (logMahler P) :=
  cert_lemma_annulus hP hu hc hL0 hv hL hd0 fun β hβ =>
    have h := insideRoots_confined ⟨hP.monic, hu, hc⟩
      (lt_trans hv.innerAnnulus_pos hv.inner_lt_outer) hv.innerAnnulus_pos hOut hIn β hβ
    Set.Ioo_subset_Icc_self h

end

end BoydClean
