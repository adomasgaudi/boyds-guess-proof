import GodelMonodromy.BoydClean.Arith.LogSeries
import Mathlib.Algebra.Polynomial.Expand
import Mathlib.RingTheory.PowerSeries.Expand
import GodelMonodromy.BoydClean.Explore.Expand

namespace BoydClean.Explore

open scoped Polynomial
open BoydClean

noncomputable section

section Expand

open PowerSeries

theorem eulerDeriv_expand {q : ℕ} (hq : 0 < q) (g : ℝ⟦X⟧) :
    eulerDeriv (expand q hq.ne' g) = C (q : ℝ) * expand q hq.ne' (eulerDeriv g) := by
  ext n
  rw [coeff_eulerDeriv, coeff_C_mul, coeff_expand, coeff_expand]
  split_ifs with h
  · obtain ⟨t, rfl⟩ := h
    rw [Nat.mul_div_cancel_left t hq, coeff_eulerDeriv]
    push_cast
    ring
  · ring

theorem expand_inv {q : ℕ} (hq : 0 < q) {g : ℝ⟦X⟧} (hg : constantCoeff g ≠ 0) :
    expand q hq.ne' g⁻¹ = (expand q hq.ne' g)⁻¹ := by
  rw [PowerSeries.eq_inv_iff_mul_eq_one (by rwa [constantCoeff_expand]), ← map_mul,
    PowerSeries.inv_mul_cancel _ hg, map_one]

theorem logDerivCoeff_expand {q : ℕ} (hq : 0 < q) {g : ℝ⟦X⟧} (hg : constantCoeff g ≠ 0)
    (n : ℕ) :
    logDerivCoeff (expand q hq.ne' g) n = if q ∣ n then q * logDerivCoeff g (n / q) else 0 := by
  rw [logDerivCoeff, eulerDeriv_expand hq, ← expand_inv hq hg, mul_assoc, ← map_mul, coeff_C_mul,
    coeff_expand]
  split_ifs <;> simp [logDerivCoeff]

end Expand

theorem recipRatio_expand {Q : ℤ[X]} (hm : Q.Monic) {q : ℕ} (hq : 0 < q) :
    recipRatio (Polynomial.expand ℤ q Q) = PowerSeries.expand q hq.ne' (recipRatio Q) := by
  have hm' : (Polynomial.expand ℤ q Q).Monic := hm.expand hq
  have h0 : (Polynomial.expand ℤ q Q).coeff 0 = Q.coeff 0 := by
    simpa using Polynomial.coeff_expand_mul hq Q 0
  have hrev : ((Polynomial.expand ℤ q Q).reverse : PowerSeries ℤ) =
      PowerSeries.expand q hq.ne' (Q.reverse : PowerSeries ℤ) := by
    rw [reverse_expand hq, coe_expand hq]
  have e1 := recipRatio_mul_reverse hm'
  have e2 := congrArg (PowerSeries.expand q hq.ne') (recipRatio_mul_reverse hm)
  rw [map_mul, map_mul, PowerSeries.expand_C] at e2
  rw [hrev, h0, coe_expand hq] at e1
  have hne : PowerSeries.expand q hq.ne' (Q.reverse : PowerSeries ℤ) ≠ 0 := by
    intro h
    have := congrArg PowerSeries.constantCoeff h
    rw [PowerSeries.constantCoeff_expand, constantCoeff_reverse_of_monic hm] at this
    simp at this
  exact mul_right_cancel₀ hne (e1.trans e2.symm)

theorem firstIndex_expand {Q : ℤ[X]} (hm : Q.Monic) {q : ℕ} (hq : 0 < q) :
    firstIndex (Polynomial.expand ℤ q Q) = q * firstIndex Q := by
  have h : recipRatio (Polynomial.expand ℤ q Q) - 1 = PowerSeries.expand q hq.ne'
      (recipRatio Q - 1) := by
    rw [recipRatio_expand hm hq, map_sub, map_one]
  rw [firstIndex, firstIndex, h, PowerSeries.order_expand, nsmul_eq_mul, ENat.toNat_mul]
  rfl

theorem skewTrace_expand {Q : ℤ[X]} (hm : Q.Monic) (hu : IsUnit (Q.coeff 0)) {q : ℕ} (hq : 0 < q)
    (n : ℕ) :
    skewTrace (Polynomial.expand ℤ q Q) n = if q ∣ n then q * skewTrace Q (n / q) else 0 := by
  have h0 : PowerSeries.constantCoeff (recipRatioReal Q) ≠ 0 := by
    rw [← PowerSeries.coeff_zero_eq_constantCoeff_apply, PowerSeries.coeff_map,
      PowerSeries.coeff_zero_eq_constantCoeff_apply, constantCoeff_recipRatio hu]
    simp
  rw [skewTrace, recipRatioReal, recipRatio_expand hm hq, PowerSeries.map_expand,
      logDerivCoeff_expand hq h0]
  rfl

theorem skewTrace_firstIndex_expand {Q : ℤ[X]} (hm : Q.Monic) (hu : IsUnit (Q.coeff 0)) {q : ℕ}
    (hq : 0 < q) :
    skewTrace (Polynomial.expand ℤ q Q) (firstIndex (Polynomial.expand ℤ q Q)) =
      q * skewTrace Q (firstIndex Q) := by
  rw [skewTrace_expand hm hu hq, firstIndex_expand hm hq, if_pos (dvd_mul_right q _),
    Nat.mul_div_cancel_left _ hq]

end

end BoydClean.Explore
