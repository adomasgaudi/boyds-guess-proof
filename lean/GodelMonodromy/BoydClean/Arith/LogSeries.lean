import GodelMonodromy.BoydClean.Statement
import GodelMonodromy.BoydClean.Schur.LogDerivCoeff
import Mathlib.RingTheory.PowerSeries.Order

namespace BoydClean

open scoped Polynomial
open PowerSeries

noncomputable section

def recipRatio (P : ℤ[X]) : ℤ⟦X⟧ :=
  PowerSeries.C (P.coeff 0) * (P : ℤ⟦X⟧) * invOfUnit (P.reverse : ℤ⟦X⟧) 1

abbrev recipRatioReal (P : ℤ[X]) : ℝ⟦X⟧ := PowerSeries.map (algebraMap ℤ ℝ) (recipRatio P)

def skewTrace (P : ℤ[X]) (n : ℕ) : ℝ := logDerivCoeff (recipRatioReal P) n

def firstIndex (P : ℤ[X]) : ℕ := (recipRatio P - 1).order.toNat

def firstCoeff (P : ℤ[X]) : ℤ := coeff (firstIndex P) (recipRatio P)

theorem recipRatio_eq_one_add {P : ℤ[X]} :
    recipRatio P = 1 + X ^ firstIndex P * divXPowOrder (recipRatio P - 1) := by
  rw [firstIndex, X_pow_order_mul_divXPowOrder]
  ring

theorem constantCoeff_reverse_of_monic {P : ℤ[X]} (hm : P.Monic) :
    PowerSeries.constantCoeff (P.reverse : ℤ⟦X⟧) = 1 := by
  rw [Polynomial.constantCoeff_coe, Polynomial.coeff_zero_reverse, hm.leadingCoeff]

theorem recipRatio_mul_reverse {P : ℤ[X]} (hm : P.Monic) :
    recipRatio P * (P.reverse : ℤ⟦X⟧) = PowerSeries.C (P.coeff 0) * (P : ℤ⟦X⟧) := by
  rw [recipRatio, mul_assoc, invOfUnit_mul _ _ (by rw [constantCoeff_reverse_of_monic hm,
      Units.val_one]),
    mul_one]

theorem constantCoeff_recipRatio {P : ℤ[X]} (hu : IsUnit (P.coeff 0)) :
    PowerSeries.constantCoeff (recipRatio P) = 1 := by
  rw [recipRatio, map_mul, map_mul, constantCoeff_invOfUnit, PowerSeries.constantCoeff_C,
    Polynomial.constantCoeff_coe]
  rcases Int.isUnit_iff.mp hu with h | h <;> simp [h]

theorem recipRatio_eq_one_iff {P : ℤ[X]} (hm : P.Monic) (hu : IsUnit (P.coeff 0)) :
    recipRatio P = 1 ↔ Reciprocal P := by
  have e := recipRatio_mul_reverse hm
  constructor
  · intro h
    rw [h, one_mul, ← Polynomial.coe_C, ← Polynomial.coe_mul, Polynomial.coe_inj] at e
    rcases Int.isUnit_iff.mp hu with h1 | h1
    · left; rw [e, h1, Polynomial.C_1, one_mul]
    · right; rw [e, h1, Polynomial.C_neg, Polynomial.C_1, neg_one_mul]
  · intro hr
    have hrev0 : (P.reverse : ℤ⟦X⟧) ≠ 0 := by
      intro h0
      have := congrArg PowerSeries.constantCoeff h0
      rw [constantCoeff_reverse_of_monic hm] at this
      simp at this
    have hlead : P.reverse.coeff 0 = 1 := constantCoeff_reverse_of_monic hm
    have key : PowerSeries.C (P.coeff 0) * (P : ℤ⟦X⟧) = (P.reverse : ℤ⟦X⟧) := by
      rcases hr with h | h
      · have h0 : P.coeff 0 = 1 := by rw [← hlead, h]
        rw [h0, map_one, one_mul, h]
      · have h0 : P.coeff 0 = -1 := by
          have := congrArg (fun p => p.coeff 0) h
          simp only [Polynomial.coeff_neg] at this
          linarith
        rw [h0, h, Polynomial.coe_neg, map_neg, map_one, neg_one_mul]
    rw [key] at e
    exact mul_right_cancel₀ hrev0 (e.trans (one_mul _).symm)

theorem recipRatio_sub_one_ne_zero {P : ℤ[X]} (hm : P.Monic) (hu : IsUnit (P.coeff 0))
    (hr : ¬ Reciprocal P) :
    recipRatio P - 1 ≠ 0 :=
  fun h => hr ((recipRatio_eq_one_iff hm hu).mp (sub_eq_zero.mp h))

theorem firstCoeff_ne_zero {P : ℤ[X]} (hm : P.Monic) (hu : IsUnit (P.coeff 0))
    (hr : ¬ Reciprocal P) : firstCoeff P ≠ 0 := by
  have h := coeff_order (recipRatio_sub_one_ne_zero hm hu hr)
  rw [map_sub, coeff_one] at h
  rw [firstCoeff, firstIndex]
  intro h0
  rw [h0, zero_sub] at h
  split_ifs at h with hi
  · rw [hi, coeff_zero_eq_constantCoeff_apply, constantCoeff_recipRatio hu] at h0
    exact one_ne_zero h0
  · exact h (by simp)

theorem one_le_firstIndex {P : ℤ[X]} (hm : P.Monic) (hu : IsUnit (P.coeff 0))
    (hr : ¬ Reciprocal P) :
    1 ≤ firstIndex P := by
  by_contra h
  have h0 : firstIndex P = 0 := by omega
  have := coeff_order (recipRatio_sub_one_ne_zero hm hu hr)
  rw [← firstIndex, h0, map_sub, coeff_zero_one, coeff_zero_eq_constantCoeff_apply,
    constantCoeff_recipRatio hu, sub_self] at this
  exact this rfl

theorem NonReciprocalUnit.one_le_firstIndex {P : ℤ[X]} (hP : NonReciprocalUnit P) :
    1 ≤ firstIndex P :=
  BoydClean.one_le_firstIndex hP.admissible.monic hP.unit hP.notReciprocal

theorem recipRatioReal_eq_one_add (P : ℤ[X]) :
    recipRatioReal P = 1 + X ^ firstIndex P *
      PowerSeries.map (algebraMap ℤ ℝ) (divXPowOrder (recipRatio P - 1)) := by
  conv_lhs => rw [recipRatioReal, recipRatio_eq_one_add]
  rw [map_add, map_mul, map_pow, map_X, map_one]

theorem skewTrace_of_lt {P : ℤ[X]} (hm1 : 1 ≤ firstIndex P) {n : ℕ} (hn : n < firstIndex P) :
    skewTrace P n = 0 := by
  rw [skewTrace, recipRatioReal_eq_one_add, logDerivCoeff_add_X_pow_mul_of_lt hm1 (by simp) hn,
    ← map_one PowerSeries.C, logDerivCoeff_C]

theorem skewTrace_firstIndex {P : ℤ[X]} (hm1 : 1 ≤ firstIndex P) :
    skewTrace P (firstIndex P) = firstIndex P * (firstCoeff P : ℝ) := by
  rw [skewTrace, recipRatioReal_eq_one_add, logDerivCoeff_add_X_pow_mul_self hm1 (by simp),
    ← map_one PowerSeries.C, logDerivCoeff_C]
  have hw : PowerSeries.constantCoeff (divXPowOrder (recipRatio P - 1)) =
      firstCoeff P := by
    rw [firstCoeff, ← coeff_zero_eq_constantCoeff_apply, coeff_divXPowOrder, zero_add,
        ← firstIndex, map_sub]
    simp [coeff_one, show firstIndex P ≠ 0 by omega]
  rw [← coeff_zero_eq_constantCoeff_apply, coeff_map, coeff_zero_eq_constantCoeff_apply, hw]
  simp

theorem firstIndex_le_abs_skewTrace {P : ℤ[X]} (hm : P.Monic) (hu : IsUnit (P.coeff 0))
    (hr : ¬ Reciprocal P) :
    (firstIndex P : ℝ) ≤ |skewTrace P (firstIndex P)| := by
  rw [skewTrace_firstIndex (one_le_firstIndex hm hu hr), abs_mul, Nat.abs_cast]
  have ha : (1 : ℝ) ≤ |(firstCoeff P : ℝ)| := by
    have := Int.one_le_abs (firstCoeff_ne_zero hm hu hr)
    exact_mod_cast this
  nlinarith [Nat.cast_nonneg (α := ℝ) (firstIndex P)]

end

end BoydClean
