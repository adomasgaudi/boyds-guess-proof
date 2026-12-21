import AnalyticTools.SchurFunctions.CarlsonPenalty
import Boyd.Wedge.Interfaces

open AnalyticTools CertCheck

namespace BoydClean.Below

open Finset PowerSeries
open scoped Polynomial PowerSeries

noncomputable section

theorem row_penalty_eq (r : Row) (x : ℝ) :
    penalty (r.carlson : ℝ) c x = r.penalty x := by
  unfold penalty Row.penalty carlsonWeight
  rw [abs_of_pos (show 0 < c from Real.exp_pos _)]
  rcases lt_trichotomy x (1 / 2) with hx | hx | hx
  · simp only [ite_eq_left hx, mul_one]
    ring
  · simp [hx, div_eq_mul_inv]
    ring
  · simp only [ite_eq_right hx.not_gt, ite_eq_right hx.ne', ite_eq_left hx, mul_zero, add_zero]

theorem head_penalty {r : Row} {g : ℝ⟦X⟧} {m : ℕ}
    (hr : HeadCertificate r) (hg : IsSchur g) (hc : coeff 0 g = c) (hm : 0 < m) :
    |coeff m g| ≤ 1 - c ^ 2 -
      (∑ j ∈ Ico 1 m, r.penalty (AnalyticTools.Weighted.x m j) * (coeff j g) ^ 2) / 2 := by
  have h := interpolated_penalty hg hm (σ := (r.carlson : ℝ))
    (by exact_mod_cast hr.carlson_nonneg)
    (by exact_mod_cast hr.carlson_lt.le)
  rw [hc] at h
  simpa only [row_penalty_eq] using h

theorem exists_quotient {P : ℤ[X]} (hP : NonReciprocalUnit P) (hsmall : SmallHouse P) :
    ∃ g : ℝ⟦X⟧, IsSchur g ∧ coeff 0 g = c ∧ ∀ j ∈ Ico 1 (m P + 1), logDerivCoeff g j =
      (if j = m P then (m P : ℝ) * (Real.exp (v (u P)) * mismatch P) else 0) -
        (m P : ℝ) * Nine.h P (rho P) (m P) j := by
  have hm : 0 < (m P : ℝ) := by exact_mod_cast hP.one_le_firstIndex
  have hd : (0 : ℝ) < d P := by exact_mod_cast hP.admissible.natDegree_pos
  obtain ⟨g, hg, hc, hlog⟩ := AnalyticTools.scaled_closed hP
    (Real.one_lt_exp_iff.mpr (div_pos (by norm_num [C, BoydNine.C]) hd)) hsmall
  refine ⟨g, hg, by rw [hc, ← Real.exp_nat_mul, mul_div_cancel₀ _ hd.ne', c, Real.exp_neg],
    fun j hj => ?_⟩
  rw [hlog j (mem_Ico.mp hj).1, show (m P : ℝ) * Nine.h P (rho P) (m P) j =
    (rho P ^ j - (rho P ^ j)⁻¹) * Nine.trace P j by unfold Nine.h; field_simp]
  congr 1
  by_cases hjm : j = m P
  · subst j
    simp only [ite_true, mismatch, v, u, ← Real.exp_nat_mul]
    rw [show C * ((m P : ℝ) / d P) = (m P : ℝ) * (C / d P) by ring]
    field_simp
  · have := (mem_Ico.mp hj).2
    rw [ite_eq_right hjm, skewTrace_of_lt hP.one_le_firstIndex (show j < m P by omega), mul_zero]

theorem abs_mismatch_ge_one {P : ℤ[X]} (hP : NonReciprocalUnit P) :
    1 ≤ |mismatch P| := by
  have hm : 0 < (m P : ℝ) := by exact_mod_cast hP.one_le_firstIndex
  rw [mismatch, abs_div, abs_of_pos hm, le_div_iff₀ hm, one_mul]
  exact firstIndex_le_abs_skewTrace hP.monic hP.unit hP.notReciprocal

end

end BoydClean.Below
