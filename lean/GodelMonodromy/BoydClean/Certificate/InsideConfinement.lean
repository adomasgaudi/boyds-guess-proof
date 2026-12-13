import GodelMonodromy.BoydClean.Certificate.AnnulusCert
import GodelMonodromy.BoydClean.Reduction.SchurParams
import GodelMonodromy.BoydClean.Schur.ParamFraction

namespace BoydClean

open Polynomial

noncomputable section

theorem schurParamIn_eq_signed_schurCohnParam {P : ℤ[X]} (hP : CircleFreeUnit P) {j : ℕ}
    (hj : j ≤ kIn P) :
    schurParamIn P j = Real.sign ((insidePoly P).coeff 0) *
      schurCohnParam (schurCohnSeq (insidePoly P) j) := by
  rw [schurParamIn, blaschkeIn, schurParam_signedBlaschke (coeff_zero_insidePoly_ne_zero hP),
    schurParam_blaschke (rootsInDisc_insidePoly P) (by rw [natDegree_insidePoly]; exact hj)]

theorem paramNumerator_schurParamIn {P : ℤ[X]} (hP : CircleFreeUnit P) :
    ∃ c : ℝ, c ≠ 0 ∧ paramNumerator (schurParamIn P) (Real.sign ((insidePoly P).coeff 0)) (kIn P) =
      C c * insidePoly P := by
  have hσ := sign_eq_one_or_neg_one (coeff_zero_insidePoly_ne_zero hP)
  obtain ⟨c, hc, h⟩ := paramFraction_schurCohnParams hσ (kIn P) _ (rootsInDisc_insidePoly P)
    (natDegree_insidePoly P)
  refine ⟨c, hc, ?_⟩
  rw [paramNumerator,
    paramFraction_congr _ (kIn P) (fun i hi => schurParamIn_eq_signed_schurCohnParam hP hi.le), h]

theorem insideRoots_mem_annulus {P : ℤ[X]} (hP : CircleFreeUnit P) {ρIn ρOut : ℝ}
    (h : ∀ s : ℝ, (s = 1 ∨ s = -1) →
      RootsInAnnulus (paramNumerator (schurParamIn P) s (kIn P)) ρIn ρOut) :
    ∀ β ∈ insideRoots P, ‖β‖ ∈ Set.Ioo ρIn ρOut := by
  intro β hβ
  obtain ⟨c, -, hc⟩ := paramNumerator_schurParamIn hP
  exact h _ (sign_eq_one_or_neg_one (coeff_zero_insidePoly_ne_zero hP)) β
    (by rw [hc, map_mul, aeval_insidePoly_eq_zero hβ, mul_zero])

end

end BoydClean
