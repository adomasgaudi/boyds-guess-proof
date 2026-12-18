import GodelMonodromy.BoydClean.Rows.Search.Newton
import GodelMonodromy.BoydClean.Arith.LogSeries
import GodelMonodromy.BoydClean.Schur.Blaschke

namespace BoydClean.KTwo
open Polynomial
open scoped PowerSeries

/-- Multiplication by the monic reverse preserves the order of the first difference. -/
private theorem matching {P : ℤ[X]} (hP : NonReciprocalUnit P) :
    (∀ n, n < firstIndex P → P.coeff 0 * P.coeff n = P.reverse.coeff n) ∧
    P.coeff 0 * P.coeff (firstIndex P) ≠ P.reverse.coeff (firstIndex P) := by
  let f := (recipRatio P - 1) * (P.reverse : ℤ⟦X⟧)
  have hr : (P.reverse : ℤ⟦X⟧).order = 0 := by
    by_contra h
    have := PowerSeries.order_ne_zero_iff_constCoeff_eq_zero.mp h
    rw [constantCoeff_reverse_of_monic hP.admissible.monic] at this
    exact one_ne_zero this
  have he : f.order.toNat = firstIndex P := by
    unfold f firstIndex
    rw [PowerSeries.order_mul, hr, add_zero]
  have hc (n : ℕ) : PowerSeries.coeff n f = P.coeff 0 * P.coeff n - P.reverse.coeff n := by
    unfold f
    rw [sub_mul, one_mul, recipRatio_mul_reverse hP.admissible.monic,
      map_sub, PowerSeries.coeff_C_mul, Polynomial.coeff_coe, Polynomial.coeff_coe]
  have hf : f ≠ 0 := by
    apply mul_ne_zero (recipRatio_sub_one_ne_zero hP.admissible.monic hP.unit hP.notReciprocal)
    intro e
    have := constantCoeff_reverse_of_monic hP.admissible.monic
    rw [e, map_zero] at this
    exact zero_ne_one this
  constructor
  · intro n hn
    rw [← sub_eq_zero, ← hc]
    exact PowerSeries.coeff_of_lt_order_toNat n (he.symm ▸ hn)
  · rw [← sub_ne_zero, ← hc, ← he]
    exact PowerSeries.coeff_order hf

/-- Normalize P(RX) to be monic. Its signed Blaschke quotient has the two
coefficient streams used by the integer contraction tests. -/
private theorem scaled_fraction {P : ℤ[X]} (hP : NonReciprocalUnit P) {R : ℝ} (hR : 1 < R)
    (h : ∀ a ∈ rts P, ‖a‖ < R) :
    ∃ g : ℝ⟦X⟧, IsSchur g ∧
      g * PowerSeries.mk (fun n => (P.reverse.coeff n : ℝ) / R^n) =
        PowerSeries.mk (fun n => ((P.coeff 0 * P.coeff n : ℤ) : ℝ) * R^n / R^P.natDegree) := by
  have hr : 0 < R := by linarith
  let q := C ((R ^ P.natDegree)⁻¹) * (P.map (algebraMap ℤ ℝ)).comp (C R * X)
  have hc (n : ℕ) : q.coeff n = (P.coeff n : ℝ) * R^n / R^P.natDegree := by
    unfold q
    rw [coeff_C_mul, comp_C_mul_X_coeff, coeff_map, div_eq_mul_inv, mul_comm]
    simp
  have ht : q.coeff P.natDegree = 1 := by
    rw [hc, ← leadingCoeff, hP.admissible.monic.leadingCoeff, Int.cast_one, one_mul,
      div_self (by positivity)]
  have hq : q ≠ 0 := by
    intro e
    rw [e, coeff_zero] at ht
    exact zero_ne_one ht
  have hd : q.natDegree = P.natDegree := by
    refine le_antisymm ?_ (le_natDegree_of_ne_zero (by rw [ht]; exact one_ne_zero : q.coeff P.natDegree ≠ 0))
    by_contra! hlt
    have hz : q.leadingCoeff = 0 := by
      rw [leadingCoeff, hc, coeff_eq_zero_of_natDegree_lt hlt]
      simp
    exact leadingCoeff_ne_zero.mpr hq hz
  have hdisc : RootsInDisc q := by
    intro z hz
    unfold q at hz
    rw [map_mul, aeval_C, aeval_comp, map_mul, aeval_C, aeval_X, aeval_map_algebraMap] at hz
    have e : aeval ((R : ℂ) * z) P = 0 :=
      (mul_eq_zero.mp hz).resolve_left (by simp [hr.ne'])
    have H := h _ (mem_aroots.mpr ⟨hP.admissible.monic.ne_zero, e⟩)
    rw [norm_mul, Complex.norm_real, Real.norm_eq_abs, abs_of_pos hr] at H
    exact (mul_lt_mul_iff_right₀ hr).mp (by simpa using H)
  have hv : PowerSeries.mk (fun n => (P.reverse.coeff n : ℝ) / R^n) =
      (q.reverse : ℝ⟦X⟧) := by
    apply PowerSeries.ext
    intro n
    rw [PowerSeries.coeff_mk, Polynomial.coeff_coe]
    by_cases hn : n ≤ P.natDegree
    · rw [coeff_reverse, coeff_reverse, hd, revAt_le hn, hc,
        show R ^ P.natDegree = R ^ (P.natDegree - n) * R ^ n by
          rw [← pow_add, Nat.sub_add_cancel hn]]
      field_simp
    · rw [coeff_eq_zero_of_natDegree_lt (lt_of_le_of_lt P.reverse_natDegree_le (lt_of_not_ge hn)),
        coeff_eq_zero_of_natDegree_lt (lt_of_le_of_lt q.reverse_natDegree_le (by omega))]
      simp
  rw [hv]
  rcases Int.isUnit_iff.mp hP.unit with he | he
  · refine ⟨blaschke q, blaschke_isSchur hdisc, ?_⟩
    rw [blaschke_mul_reverse hq]
    apply PowerSeries.ext
    intro n
    simp [hc, he]
  · refine ⟨-blaschke q, (blaschke_isSchur hdisc).neg, ?_⟩
    rw [neg_mul, blaschke_mul_reverse hq]
    apply PowerSeries.ext
    intro n
    simp [hc, he, neg_div]

/-- Integer Newton recurrence, first asymmetric coefficient, and a common
Schur witness for every finite truncation of the scaled quotient. -/
theorem newton_bridge {P : ℤ[X]} (hP : NonReciprocalUnit P) {R : ℝ} (hR : 1 < R)
    (h : ∀ a ∈ rts P, ‖a‖ < R) :
    ∃ u v s : ℕ → ℤ, u 0 = 1 ∧ v 0 = 1 ∧
      (∀ n, (s n : ℝ) = ((rts P).map (fun a => a ^ n)).sum.re) ∧
      (∀ n : ℕ, 1 ≤ n → s n = -(n : ℤ) * v n - ∑ i ∈ Finset.Ico 1 n, s i * v (n-i)) ∧
      (∀ n, n < firstIndex P → u n = v n) ∧
      u (firstIndex P) ≠ v (firstIndex P) ∧
      (∃ e : ℤ, (e = 1 ∨ e = -1) ∧ ∀ n ≤ P.natDegree, u n = e * v (P.natDegree-n)) ∧
      ∃ g : ℝ⟦X⟧, IsSchur g ∧
        g * PowerSeries.mk (fun n => (v n : ℝ) / R^n) =
          PowerSeries.mk (fun n => (u n : ℝ) * R^n / R^P.natDegree) := by
  have hm := hP.admissible.monic
  have rev (n : ℕ) : revCoeff P P.natDegree n = P.reverse.coeff n := by
    by_cases hn : n ≤ P.natDegree
    · rw [revCoeff, ite_eq_left hn, coeff_reverse, revAt_le hn]
    · rw [revCoeff, ite_eq_right hn, coeff_eq_zero_of_natDegree_lt
        (lt_of_le_of_lt P.reverse_natDegree_le (lt_of_not_ge hn))]
  refine ⟨fun n => P.coeff 0 * P.coeff n, P.reverse.coeff, intPowerSum P hm,
    ?_, ?_, ?_, ?_, (matching hP).1, (matching hP).2, ?_, scaled_fraction hP hR h⟩
  · rcases Int.isUnit_iff.mp hP.unit with e | e <;> simp [e]
  · rw [coeff_zero_reverse, hm.leadingCoeff]
  · intro n
    simpa [powerSum] using congrArg Complex.re (intPowerSum_spec hm n)
  · intro n hn
    have H := (newtonSeq_intPowerSum hm).2 n hn
    simp only [rev] at H
    refine H.trans (congrArg (fun z => -(n : ℤ) * P.reverse.coeff n - z) ?_)
    have E := Finset.sum_Ico_reflect
      (fun i => intPowerSum P hm i * P.reverse.coeff (n-i)) 1 (Nat.le_succ n)
    rw [show n + 1 - n = 1 by omega, Nat.add_sub_cancel] at E
    refine Eq.trans ?_ E
    apply Finset.sum_congr rfl
    intro i hi
    rw [Nat.sub_sub_self (Finset.mem_Ico.mp hi).2.le, mul_comm]
  · refine ⟨P.coeff 0, Int.isUnit_iff.mp hP.unit, ?_⟩
    intro n hn
    rw [coeff_reverse, revAt_le (Nat.sub_le _ _), Nat.sub_sub_self hn]

end BoydClean.KTwo