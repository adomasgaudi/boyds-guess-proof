import Boyd.Nine.Seven
import AnalyticTools.MahlerMeasure.AuxiliaryTrace
import Boyd.Nine.Data

open AnalyticTools

namespace BoydClean.Nine

open scoped Polynomial
open BoydNine (ScalarRow C)

theorem row_nine_index_of_certificates {P : ℤ[X]} (hP : NonReciprocalUnit P)
    (hd : 9 * firstIndex P ≤ P.natDegree)
    (circles : CircleCertificates) (exceptions : ExceptionCertificates) :
    ∃ a ∈ rts P, Real.exp C < ‖a‖ ^ P.natDegree := by
  set m := firstIndex P
  have hm : 0 < m := hP.one_le_firstIndex
  have hdp : 0 < P.natDegree := hP.admissible.natDegree_pos
  have hdR : (0 : ℝ) < P.natDegree := by exact_mod_cast hdp
  have hC : 0 < C := by norm_num [C]
  by_contra! hsmall

  have hr (a) (ha : a ∈ rts P) : ‖a‖ ≤ Real.exp (C / P.natDegree) := by
    refine le_of_pow_le_pow_left₀ hdp.ne' (Real.exp_pos _).le ?_
    rw [← Real.exp_nat_mul, mul_div_cancel₀ _ hdR.ne']
    exact hsmall a ha
  have hu : (m : ℝ) / P.natDegree ≤ 1 / 9 := by
    rw [div_le_iff₀ hdR]
    have : (9 : ℝ) * m ≤ P.natDegree := by exact_mod_cast hd
    linarith

  have hcap (r : ScalarRow) (hru : (m : ℝ) / P.natDegree ≤ r.right) :
      |h P (Real.exp (C / P.natDegree)) m m| ≤ BoydNine.traceCap (m / P.natDegree) r.radius
        r.discBound r.circleBound := by
    have hrow : 0 < r.radius ∧ r.discBound ≤ r.circleBound ∧ r.right ≤ r.radius := by
      cases r <;> norm_num [ScalarRow.radius, ScalarRow.discBound, ScalarRow.circleBound,
        ScalarRow.right]
    have hv : 0 < C * (m / P.natDegree) := mul_pos hC (by positivity)
    have hs : 0 ≤ 2 * C * sinhc (C * (m / P.natDegree)) :=
      mul_nonneg (by norm_num [C]) (sinhc_nonneg hv.le)
    rw [abs_error_eq hdp hm, BoydNine.traceCap]
    exact mul_le_mul_of_nonneg_left (AnalyticTools.Trace.normalized_trace_bound (by norm_num) hC hrow.1
      hrow.2.1 (circles r) hP.admissible.monic hP.toCircleFreeUnit.noCircle hm (index_bound hP).1
      (hru.trans hrow.2.2) hr (exceptions hP hd hr r)) hs
  exact BoydNine.scalarContradiction (by positivity) hu (abs_nonneg _)
    (scaled_mismatch_bound hP hr) fun r _ hru => hcap r hru

end BoydClean.Nine
