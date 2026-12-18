import GodelMonodromy.BoydClean.KThree.Bounds
import GodelMonodromy.BoydClean.KThree.Coefficients
import GodelMonodromy.BoydClean.LargeDegree.Scaled
import GodelMonodromy.BoydClean.ScaledEnergy
import GodelMonodromy.BoydClean.Rows.NonUnit

namespace BoydClean
open scoped Polynomial
open PowerSeries Real Finset

/-- The first three asymmetric indices require only the first three
terms of the scaled energy. The degree threshold is rounded up. -/
theorem boyd_first_three {P : ℤ[X]} (hP : NonReciprocalUnit P)
    (hm3 : firstIndex P ≤ 3) (hdm : 91 * firstIndex P ≤ 3 * P.natDegree) :
    BoydIneq plastic P := by
  by_contra hB
  let d : ℝ := P.natDegree
  let m := firstIndex P
  have hm : 1 ≤ m := hP.one_le_firstIndex
  have hd : 0 < d := by unfold d; exact_mod_cast hP.admissible.natDegree_pos
  have ht : 91 * (m : ℝ) ≤ 3 * d := by unfold d m; exact_mod_cast hdm
  have hu : 91 * ((m : ℝ) / d) ≤ 3 := by
    rwa [← mul_div_assoc, div_le_iff₀ hd]
  let R := exp (certL0 / d)
  have hr : 1 < R := Real.one_lt_exp_iff.mpr (div_pos certL0_pos hd)
  have hr0 : 0 < R := exp_pos _
  have hh : ∀ a ∈ rts P, ‖a‖ < R := by
    intro a ha
    apply (norm_le_house ha).trans_lt
    rw [← Real.log_lt_log_iff (house_pos hP.admissible) hr0, show log R = certL0 / d from log_exp _,
      lt_div_iff₀ hd, mul_comm]
    exact degree_mul_log_house_lt hP hB
  obtain ⟨g,hg,h0,hl⟩ := LargeDegree.scaled hP hr hh
  have hc : coeff 0 g = exp (-certL0) := by
    rw [h0, Real.exp_neg, show R ^ P.natDegree = exp certL0 by
      unfold R; rw [← Real.exp_nat_mul, show (P.natDegree : ℝ) = d from rfl, mul_div_cancel₀ _ hd.ne']]
  have hc0 : 0 < coeff 0 g := hc.symm ▸ exp_pos _
  let t (i : ℕ) := ((rts P).map (fun a => a ^ i)).sum.re / (R ^ i)^2
  let a (i : ℕ) := (exp (2 * certL0 * (i / d)) - 1) / i * t i
  have he : ∑ i ∈ Icc 1 m, (a i)^2 ≤ 0.618 * (m / d) := by
    apply KThree.error_energy hd ht t
    have e := scaled_energy hP hr hh m
    rw [show log R = certL0 / d from log_exp _] at e
    exact e
  have hf (i : ℕ) (hi : 1 ≤ i) (him : i ≤ m) :
      logDerivCoeff g i = (i : ℝ) * R ^ i *
        ((if i = m then (firstCoeff P : ℝ) else 0) - a i) := by
    have hsk : skewTrace P i = i * (if i = m then (firstCoeff P : ℝ) else 0) := by
      split_ifs with h
      · subst i; exact skewTrace_firstIndex hm
      · rw [skewTrace_of_lt hm (lt_of_le_of_ne him h), mul_zero]
    have hi0 : (0 : ℝ) < i := by exact_mod_cast (show 0 < i from hi)
    have er : exp (2 * certL0 * (i / d)) = (R ^ i)^2 := by
      unfold R
      rw [← Real.exp_nat_mul, ← Real.exp_nat_mul]
      push_cast
      congr 1
      ring
    rw [hl i hi, hsk]
    unfold a t
    rw [er]
    field_simp
  have hdiff := (KThree.first_three a hr0 hc0 hm hm3 hf (by linarith)).trans he
  have hz : 1 ≤ |(firstCoeff P : ℝ)| := by
    exact_mod_cast Int.one_le_abs (firstCoeff_ne_zero hP.monic hP.unit hP.notReciprocal)
  refine KThree.impossible (by positivity) hu hz ?_ hdiff
  rw [abs_div, abs_div, abs_of_pos hc0, abs_of_pos (pow_pos hr0 _),
    show R ^ m = exp (certL0 * (m / d)) by
      unfold R; rw [← Real.exp_nat_mul]; congr 1; ring]
  apply div_le_div_of_nonneg_right _ (exp_pos _).le
  have h := div_le_div_of_nonneg_right (hg.abs_coeff_le_one_sub_sq hm) hc0.le
  rw [hc] at h ⊢
  have hs := four_sinh_eq certL0
  rw [mul_div_assoc] at hs
  linarith only [hs,h]

theorem boyd_k_three_large {P : ℤ[X]} (hP : Admissible P) (hn : ¬ Reciprocal P)
    (hk : kIn P = 3) (hd : 91 ≤ P.natDegree) : BoydIneq plastic P := by
  by_cases hu : IsUnit (P.coeff 0)
  · have h : NonReciprocalUnit P := ⟨hP, hu, hn⟩
    have hm := (index_bound h).1.trans hk.le
    exact boyd_first_three h hm (by omega)
  · exact row_nonunit hP hu

end BoydClean