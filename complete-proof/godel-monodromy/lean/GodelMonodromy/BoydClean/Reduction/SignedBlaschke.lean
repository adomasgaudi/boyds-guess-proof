import GodelMonodromy.BoydClean.Arith.Splitting
import Mathlib.Basic.Real.Sign

namespace BoydClean

open scoped Polynomial
open PowerSeries

noncomputable section

def signedBlaschke (u : ℝ[X]) : ℝ⟦X⟧ := C (Real.sign (u.coeff 0)) * blaschke u

theorem sign_mul_self_of_ne_zero {r : ℝ} (hr : r ≠ 0) : Real.sign r * r = |r| := by
  rcases lt_or_gt_of_ne hr with h | h
  · rw [Real.sign_of_neg h, abs_of_neg h]; ring
  · rw [Real.sign_of_pos h, abs_of_pos h]; ring

theorem sign_eq_one_or_neg_one {r : ℝ} (hr : r ≠ 0) : Real.sign r = 1 ∨ Real.sign r = -1 :=
  (Real.sign_apply_eq_of_ne_zero r hr).symm

theorem coeff_zero_signedBlaschke {u : ℝ[X]} (hmon : u.Monic) :
    coeff 0 (signedBlaschke u) = |u.coeff 0| := by
  rw [signedBlaschke, coeff_C_mul, coeff_zero_blaschke, schurCohnParam, hmon.leadingCoeff, div_one]
  rcases eq_or_ne (u.coeff 0) 0 with h | h
  · simp [h]
  · exact sign_mul_self_of_ne_zero h

theorem isSchur_signedBlaschke {u : ℝ[X]} (hu : RootsInDisc u) (h0 : u.coeff 0 ≠ 0) :
    IsSchur (signedBlaschke u) := by
  rw [signedBlaschke]
  rcases sign_eq_one_or_neg_one h0 with h | h <;> rw [h]
  · simpa using blaschke_isSchur hu
  · simpa using (blaschke_isSchur hu).neg

theorem schurParam_signedBlaschke {u : ℝ[X]} (h0 : u.coeff 0 ≠ 0) (j : ℕ) :
    schurParam (signedBlaschke u) j = Real.sign (u.coeff 0) * schurParam (blaschke u) j := by
  rw [signedBlaschke]
  rcases sign_eq_one_or_neg_one h0 with h | h <;> rw [h]
  · simp
  · simp [schurParam_neg]

theorem abs_schurParam_signedBlaschke {u : ℝ[X]} (h0 : u.coeff 0 ≠ 0) (j : ℕ) :
    |schurParam (signedBlaschke u) j| = |schurParam (blaschke u) j| := by
  rw [schurParam_signedBlaschke h0, abs_mul]
  rcases sign_eq_one_or_neg_one h0 with h | h <;> rw [h] <;> simp

theorem logDerivCoeff_signedBlaschke {u : ℝ[X]} (hmon : u.Monic) (h0 : u.coeff 0 ≠ 0) (n : ℕ) :
    logDerivCoeff (signedBlaschke u) n = logDerivCoeff (blaschke u) n :=
  logDerivCoeff_C_mul (Real.sign_eq_zero_iff.not.mpr h0) (constantCoeff_blaschke_ne_zero hmon h0) n

end

end BoydClean
