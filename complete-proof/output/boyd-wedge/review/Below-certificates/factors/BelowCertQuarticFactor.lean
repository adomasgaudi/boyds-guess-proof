import BelowCertFiniteFactors
import BelowCertAuxData

namespace BoydClean.BelowCert

open BoydClean.Nine Polynomial
set_option maxHeartbeats 0
set_option maxRecDepth 8192

private theorem fourth_difference {a : ℤ[X]} (hm : a.Monic) (hd : a.natDegree = 4) :
    a.eval 2 = 24 - a.eval (-2) + 4 * a.eval (-1) - 6 * a.eval 0 + 4 * a.eval 1 := by
  have he : a = X^4 + C (a.coeff 3) * X^3 + C (a.coeff 2) * X^2 +
      C (a.coeff 1) * X + C (a.coeff 0) := by
    ext i
    have h4 : a.coeff 4 = 1 := hd ▸ hm.coeff_natDegree
    by_cases hi : i ≤ 4
    · interval_cases i <;>
        norm_num only [coeff_add, coeff_C_mul, coeff_X_pow, coeff_X, coeff_C, h4,
          ite_true, ite_false, mul_zero, mul_one, zero_add, add_zero]
    · rw [coeff_eq_zero_of_natDegree_lt (by omega : a.natDegree < i)]
      have h0 : i ≠ 0 := by omega
      have h1 : i ≠ 1 := by omega
      have h2 : i ≠ 2 := by omega
      have h3 : i ≠ 3 := by omega
      have h4' : i ≠ 4 := by omega
      simp only [coeff_add, coeff_C_mul, coeff_X_pow, coeff_X, coeff_C,
        ite_eq_right h0, ite_eq_right (Ne.symm h1), ite_eq_right h2, ite_eq_right h3,
        ite_eq_right h4', mul_zero, add_zero]
  have hp (x : ℤ) :
      a.eval x = x^4 + a.coeff 3 * x^3 + a.coeff 2 * x^2 + a.coeff 1 * x + a.coeff 0 := by
    conv_lhs => rw [he]
    simp
  simp only [hp]
  ring

private theorem eval_aux035 (x : ℤ) :
    (Schur.poly aux035).eval x = 1 - x + x^3 - x^4 + x^5 - x^7 + x^8 := by
  simp [Schur.poly, aux035]
  ring

private theorem signed_dvd_one {x : ℤ} (h : x ∣ 1) : x = -1 ∨ x = 1 := by
  obtain ⟨y, hy⟩ := h
  exact (Int.eq_one_or_neg_one_of_mul_eq_one hy.symm).symm

private theorem signed_dvd_331 {x : ℤ} (h : x ∣ 331) :
    x = -331 ∨ x = -1 ∨ x = 1 ∨ x = 331 := by
  have habs : x.natAbs ∣ 331 := by
    obtain ⟨y, hy⟩ := h
    exact ⟨y.natAbs, by simpa [Int.natAbs_mul] using congrArg Int.natAbs hy⟩
  have hs := Int.natAbs_eq x
  rcases (Nat.dvd_prime (by decide +kernel : Nat.Prime 331)).mp habs with hx | hx <;>
    rw [hx] at hs <;> omega

private theorem no_monic_quartic (a : ℤ[X]) (hm : a.Monic) (hd : a.natDegree = 4)
    (h : a ∣ Schur.poly aux035) : False := by
  have ev (x : ℤ) : a.eval x ∣ (Schur.poly aux035).eval x :=
    map_dvd (evalRingHom x) h
  have hNegTwo := signed_dvd_331 (x := a.eval (-2))
    (by have he := ev (-2); norm_num [eval_aux035] at he; exact he)
  have hNegOne := signed_dvd_one (x := a.eval (-1))
    (by have he := ev (-1); norm_num [eval_aux035] at he; exact he)
  have h₀ := signed_dvd_one (x := a.eval 0)
    (by have he := ev 0; norm_num [eval_aux035] at he; exact he)
  have h₁ := signed_dvd_one (x := a.eval 1)
    (by have he := ev 1; norm_num [eval_aux035] at he; exact he)
  have h₂ : a.eval 2 ∣ 151 := by have he := ev 2; norm_num [eval_aux035] at he; exact he
  rw [fourth_difference hm hd] at h₂
  rcases hNegTwo with h | h | h | h <;> rcases hNegOne with h' | h' <;>
    rcases h₀ with h'' | h'' <;> rcases h₁ with h''' | h''' <;>
    rw [h, h', h'', h'''] at h₂ <;> revert h₂ <;> decide +kernel

/-- The two modular quartics leave integral quartic factors as the sole
possibility. Their values at four integers force a value at 2 that cannot
divide the value 151 of the auxiliary. -/
theorem aux035_no_quartic (a b : ℤ[X]) (h : Schur.poly aux035 = a * b)
    (hd : a.natDegree = 4) : False := by
  have hmonic : (Schur.poly aux035).Monic := Schur.monic_poly (by decide)
  have hl : a.leadingCoeff * b.leadingCoeff = 1 := by
    rw [← leadingCoeff_mul, ← h, hmonic.leadingCoeff]
  rcases Int.eq_one_or_neg_one_of_mul_eq_one hl with hpos | hneg
  · exact no_monic_quartic a hpos hd ⟨b, h⟩
  · apply no_monic_quartic (-a)
    · change (-a).leadingCoeff = 1
      simp [leadingCoeff_neg, hneg]
    · simpa only [natDegree_neg] using hd
    · exact ⟨-b, by simpa only [neg_mul_neg] using h⟩

end BoydClean.BelowCert
