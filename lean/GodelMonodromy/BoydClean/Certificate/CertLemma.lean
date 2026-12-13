import GodelMonodromy.BoydClean.Certificate.SmallHouse
import GodelMonodromy.BoydClean.Certificate.WeakDuality

namespace BoydClean

open Polynomial Complex

noncomputable section

theorem cert_lemma_core {P : ℤ[X]} (hP : Admissible P) (hu : IsUnit (P.coeff 0))
    (hc : NoCircleRoot P) {L0 : ℝ} (hL0 : 0 < L0) {C : CertData} (hv : OuterValid L0 C)
    (hL : (P.natDegree : ℝ) * Real.log (house P) < L0) (hd0 : C.minDegree ≤ P.natDegree)
    (hinside : ∀ β ∈ insideRoots P,
      C.potential β ≤ C.innerLevel + C.innerSlope * (-Real.log ‖β‖)) :
    C.sign * outsideTrace P C.n ≤
      certBound C.toBudgetCoeffs L0 (kIn P) (1 / P.natDegree) (logMahler P) := by
  have hτ : 0 < Real.log (house P) := Real.log_pos (one_lt_house hP hc)
  have hτL := log_house_lt_div hP hL
  have hd : (0 : ℝ) < P.natDegree := by exact_mod_cast hP.natDegree_pos
  have hτd := le_trans hτL.le (div_le_div_of_nonneg_left hL0.le hv.minDegree_pos hd0)
  have hbudget : ∀ β ∈ rts P, C.potential β ≤
      certBudget C (Real.log (house P)) β - (1 / Real.log (house P)) * certStatistic C β := by
    intro β hβ
    rcases lt_or_gt_of_ne (hc β hβ) with hin | hout
    · exact potential_le_budget_of_inside hin (hinside β (Multiset.mem_filter.mpr ⟨hβ, hin⟩))
    · exact hv.potential_le_budget_of_outside hL0 hτ hτd hout
        (by rw [Real.exp_log (house_pos hP)]; exact norm_le_house hβ)
  have henergy : 0 ≤ ((rts P).map C.potential).sum := by
    have h := sum_log_norm_eval_nonneg hP.monic (F := C.F)
      (fun β hβ => hv.toCertShape.eval_ne_zero (hc β hβ))
    rw [show ((rts P).map C.potential).sum =
      ((rts P).map (fun β => Real.log ‖C.Fc.eval β‖)).sum / C.denom by
        rw [div_eq_mul_inv, ← Multiset.sum_map_mul_right]; rfl]
    exact div_nonneg h (Nat.cast_nonneg _)
  have hdual := weak_duality (rts P) C.potential (certBudget C (Real.log (house P)))
    (certStatistic C) (one_div_pos.mpr hτ) hbudget henergy
  rw [sum_certStatistic hc, sum_certBudget hP.monic hu hc] at hdual
  exact le_certBound_of_dual C.toBudgetCoeffs hL0 hd hτ hτL hdual

theorem cert_lemma {P : ℤ[X]} (hP : Admissible P) (hu : IsUnit (P.coeff 0)) (hc : NoCircleRoot P)
    {L0 : ℝ} (hL0 : 0 < L0) {C : CertData} (hv : CertValid L0 C)
    (hL : (P.natDegree : ℝ) * Real.log (house P) < L0) (hd0 : C.minDegree ≤ P.natDegree) :
    C.sign * outsideTrace P C.n ≤
      certBound C.toBudgetCoeffs L0 (kIn P) (1 / P.natDegree) (logMahler P) :=
  cert_lemma_core hP hu hc hL0 hv.toOuterValid hL hd0 fun _ hβ =>
    insideRoot_bound hv.toInnerValid hL0 (Multiset.mem_filter.mp hβ).2
      (hv.toInnerRadii.innerRadius_le_norm hP.monic hu hc
        (logMahler_lt_of_log_house hP hL) hβ)

end

end BoydClean
