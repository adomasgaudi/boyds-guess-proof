import GodelMonodromy.BoydClean.Reduction.RootPolys
import GodelMonodromy.BoydClean.Reduction.SignedBlaschke
import GodelMonodromy.BoydClean.Schur.LogDerivCoeff

namespace BoydClean

open scoped Polynomial
open PowerSeries

noncomputable section

def blaschkeIn (P : ℤ[X]) : ℝ⟦X⟧ := signedBlaschke (insidePoly P)

def blaschkeOut (P : ℤ[X]) : ℝ⟦X⟧ := signedBlaschke (reflectedOutsidePoly P)

theorem coeff_zero_blaschkeIn {P : ℤ[X]} (hP : CircleFreeUnit P) : coeff 0 (blaschkeIn P)
    = Real.exp (-logMahler P) := by
  rw [blaschkeIn, coeff_zero_signedBlaschke (insidePoly_monic P), abs_coeff_zero_insidePoly hP]

theorem coeff_zero_blaschkeOut (P : ℤ[X]) : coeff 0 (blaschkeOut P) = Real.exp (-logMahler P) := by
  rw [blaschkeOut, coeff_zero_signedBlaschke (reflectedOutsidePoly_monic P),
      abs_coeff_zero_reflectedOutsidePoly]

theorem coeff_zero_blaschkeIn_eq_coeff_zero_blaschkeOut {P : ℤ[X]} (hP : CircleFreeUnit P) :
    coeff 0 (blaschkeIn P) = coeff 0 (blaschkeOut P) := by
  rw [coeff_zero_blaschkeIn hP, coeff_zero_blaschkeOut]

theorem isSchur_blaschkeIn {P : ℤ[X]} (hP : CircleFreeUnit P) : IsSchur (blaschkeIn P) :=
  isSchur_signedBlaschke (rootsInDisc_insidePoly P) (coeff_zero_insidePoly_ne_zero hP)

theorem isSchur_blaschkeOut (P : ℤ[X]) : IsSchur (blaschkeOut P) :=
  isSchur_signedBlaschke (rootsInDisc_reflectedOutsidePoly P)
      (coeff_zero_reflectedOutsidePoly_ne_zero P)

theorem logDerivCoeff_blaschkeIn {P : ℤ[X]} (hP : CircleFreeUnit P) {n : ℕ} (hn : 1 ≤ n) :
    logDerivCoeff (blaschkeIn P) n = insideTrace P n := by
  have h0 := hP.unit.ne_zero
  rw [blaschkeIn, logDerivCoeff_signedBlaschke (insidePoly_monic P)
      (coeff_zero_insidePoly_ne_zero hP),
    insideTrace, ← logDerivCoeff_blaschke (map_realRootPoly (insideRoots_conj P))
      (fun ρ hρ => root_ne_zero h0 (Multiset.mem_of_mem_filter hρ)) hn, Complex.ofReal_re]
  rfl

theorem logDerivCoeff_blaschkeOut {P : ℤ[X]} (hu : IsUnit (P.coeff 0)) {n : ℕ} (hn : 1 ≤ n) :
    logDerivCoeff (blaschkeOut P) n = -outsideTrace P n := by
  have h0 := hu.ne_zero
  have hs : ∀ ρ ∈ reflectedOutsideRoots P, ρ ≠ 0 := by
    intro ρ hρ
    obtain ⟨β, hβ, rfl⟩ := Multiset.mem_map.mp hρ
    exact inv_ne_zero (root_ne_zero h0 (Multiset.mem_of_mem_filter hβ))
  have h := logDerivCoeff_blaschke (map_realRootPoly (reflectedOutsideRoots_conj P)) hs hn
  rw [skewPowerSum_inv] at h
  rw [blaschkeOut, logDerivCoeff_signedBlaschke (reflectedOutsidePoly_monic P)
      (coeff_zero_reflectedOutsidePoly_ne_zero P),
    outsideTrace, ← Complex.neg_re, ← h, Complex.ofReal_re]
  rfl

theorem blaschkeIn_eq_recipRatio_mul {P : ℤ[X]} (hP : CircleFreeUnit P) : blaschkeIn P
    = recipRatioReal P * blaschkeOut P := by
  have hf0 : constantCoeff (recipRatioReal P) = 1 := by
    rw [← coeff_zero_eq_constantCoeff_apply, coeff_map, coeff_zero_eq_constantCoeff_apply,
      constantCoeff_recipRatio hP.unit, map_one]
  have hout0 : constantCoeff (blaschkeOut P) = Real.exp (-logMahler P) := by
    rw [← coeff_zero_eq_constantCoeff_apply, coeff_zero_blaschkeOut]
  have hin0 : constantCoeff (blaschkeIn P) = constantCoeff (blaschkeOut P) := by
    rw [← coeff_zero_eq_constantCoeff_apply, ← coeff_zero_eq_constantCoeff_apply,
      coeff_zero_blaschkeIn_eq_coeff_zero_blaschkeOut hP]
  apply eq_of_logDerivCoeff_eq (by rw [hin0, hout0]; exact (Real.exp_pos _).ne')
    (by rw [hin0, map_mul, hf0, one_mul])
  intro n hn
  rw [logDerivCoeff_mul (by rw [hf0]; exact one_ne_zero) (by rw [hout0]; exact
      (Real.exp_pos _).ne'),
    logDerivCoeff_blaschkeIn hP hn, logDerivCoeff_blaschkeOut hP.unit hn,
    logDerivCoeff_recipRatioReal, skewTrace_eq_inside_add_outside hP.monic hP.unit hn]
  ring

end

end BoydClean
