import AnalyticTools.CertifiedArithmetic.FiniteFactors
import Boyd.Cert.Shared.AuxData

open AnalyticTools CertCheck

namespace BoydClean.BelowCert

open BoydClean.Nine Polynomial

private theorem no_monic_quartic (a : ℤ[X]) (hm : a.Monic) (hd : a.natDegree = 4)
    (h : a ∣ Schur.poly aux035) : False := by
  have h4 : a.coeff 4 = 1 := hd ▸ hm.coeff_natDegree
  have ev (x v : ℤ) (hx : 1 - x + x^3 - x^4 + x^5 - x^7 + x^8 = v) : a.eval x ∣ v := by
    have := map_dvd (evalRingHom x) h
    rwa [show (evalRingHom x) (Schur.poly aux035) = v by rw [← hx]; simp [Schur.poly, aux035]; ring] at this
  have hv (x : ℤ) : a.eval x = a.coeff 0 + a.coeff 1 * x + a.coeff 2 * x^2 + a.coeff 3 * x^3 + x^4 := by
    simp [eval_eq_sum_range' (by omega : a.natDegree < 5), Finset.sum_range_succ, h4]
  have unit {x : ℤ} (h : x ∣ 1) : x = -1 ∨ x = 1 := by
    rcases Int.isUnit_iff.1 (isUnit_of_dvd_one h) with h | h <;> simp [h]
  have h331 : a.eval (-2) = -331 ∨ a.eval (-2) = -1 ∨ a.eval (-2) = 1 ∨ a.eval (-2) = 331 := by
    have : (a.eval (-2)).natAbs ∣ 331 := by simpa using Int.natAbs_dvd_natAbs.2 (ev (-2) 331 (by norm_num))
    rcases (Nat.dvd_prime (by decide +kernel : Nat.Prime 331)).mp this with hx | hx <;> omega
  have h₂ := ev 2 151 (by norm_num)
  rw [show a.eval 2 = 24 - a.eval (-2) + 4 * a.eval (-1) - 6 * a.eval 0 + 4 * a.eval 1 by
    simp only [hv]; ring] at h₂
  rcases h331 with h | h | h | h <;> rcases unit (ev (-1) 1 (by norm_num)) with h' | h' <;>
    rcases unit (ev 0 1 (by norm_num)) with h'' | h'' <;> rcases unit (ev 1 1 (by norm_num)) with h''' | h''' <;>
    rw [h, h', h'', h'''] at h₂ <;> revert h₂ <;> decide +kernel

theorem aux035_no_quartic (a b : ℤ[X]) (h : Schur.poly aux035 = a * b)
    (hd : a.natDegree = 4) : False := by
  have hl : a.leadingCoeff * b.leadingCoeff = 1 := by
    rw [← leadingCoeff_mul, ← h, (Schur.monic_poly (by decide) : (Schur.poly aux035).Monic).leadingCoeff]
  rcases Int.eq_one_or_neg_one_of_mul_eq_one hl with hpos | hneg
  · exact no_monic_quartic a hpos hd ⟨b, h⟩
  · exact no_monic_quartic (-a) (by simp [Monic, leadingCoeff_neg, hneg]) (by simpa using hd)
      ⟨-b, by simpa using h⟩

end BoydClean.BelowCert
