import GodelMonodromy.BoydClean.Reciprocal.HalisteEndpoints
import Mathlib.Algebra.Polynomial.Degree.IsMonicOfDegree

namespace BoydClean.Reciprocal
open Polynomial
open scoped ComplexConjugate
noncomputable section
namespace Endpoint

variable {n : ℕ}

theorem deg (t : Fin n → ℝ) : (endpointPoly t).IsMonicOfDegree n :=
  ⟨by simp [endpointPoly], monic_prod_X_sub_C _ _⟩

theorem unit (t : Fin n → ℝ) : ‖(endpointPoly t).eval 0‖ = 1 := by
  simp [endpointPoly, eval_prod, norm_prod, Complex.norm_exp_ofReal_mul_I]

theorem shift (t l : Fin n → ℝ) :
    (endpointPoly (t + l)).eval 0 =
      Complex.exp (((∑ i, l i) / 2 : ℝ) * Complex.I) ^ 2 * (endpointPoly t).eval 0 := by
  rw [sq, ← Complex.exp_add, ← add_mul, ← Complex.ofReal_add, add_halves,
    Complex.ofReal_sum, Finset.sum_mul, Complex.exp_sum]
  simp only [endpointPoly, eval_prod, eval_sub, eval_C, eval_X, Pi.add_apply,
    Complex.ofReal_add, add_mul, Complex.exp_add]
  rw [← Finset.prod_mul_distrib]
  exact Finset.prod_congr rfl fun i _ => by ring

theorem reflect (t : Fin n → ℝ) {z : ℂ} (hz : z ≠ 0) :
    z ^ n * conj ((endpointPoly t).eval (conj z)⁻¹) =
      conj ((endpointPoly t).eval 0) * (endpointPoly t).eval z := by
  have he : z ^ n = ∏ _i : Fin n, z := by simp
  simp only [he, endpointPoly, eval_prod, map_prod, eval_sub, eval_C, eval_X, map_sub,
    map_inv₀, starRingEnd_self_apply, map_zero]
  rw [← Finset.prod_mul_distrib, ← Finset.prod_mul_distrib]
  refine Finset.prod_congr rfl fun i _ => ?_
  let a := Complex.exp (t i * Complex.I)
  have hu : a * conj a = 1 := by
    rw [Complex.mul_conj, Complex.normSq_eq_norm_sq, Complex.norm_exp_ofReal_mul_I]
    norm_num
  change z * (z⁻¹ - conj a) = (0 - conj a) * (z - a)
  rw [mul_sub, mul_inv_cancel₀ hz]
  linear_combination -hu

theorem phase_sq_ne {w : ℂ} (hw : 0 < w.im) : w ^ 2 ≠ 1 := by
  intro he
  rcases sq_eq_one_iff.mp he with h | h <;> simp [h] at hw

theorem norm_diff {w : ℂ} (hw : ‖w‖ = 1) (r : ℂ) :
    ‖w - r‖ ^ 2 - ‖1 - w * r‖ ^ 2 = -4 * w.im * r.im := by
  have hu : Complex.normSq w = 1 := by rw [Complex.normSq_eq_norm_sq, hw, one_pow]
  rw [Complex.sq_norm, Complex.sq_norm, Complex.normSq_sub, Complex.normSq_sub,
    map_mul, hu, Complex.normSq_one, one_mul, one_mul, Complex.conj_re,
    Complex.mul_re, Complex.mul_re, Complex.conj_re, Complex.conj_im]
  ring

theorem ratio_re {w r : ℂ} (hw : ‖w‖ = 1) (hi : 0 < w.im)
    (hr : r.im = 0) (hn : r.re ≤ 0) :
    w.re ≤ ((1 - w * r) / (w - r)).re := by
  have hu : w.re * w.re + w.im * w.im = 1 := by
    rw [← Complex.normSq_apply, Complex.normSq_eq_norm_sq, hw, one_pow]
  have hne : w - r ≠ 0 := sub_ne_zero.mpr fun h => by rw [h, hr] at hi; exact hi.false
  rw [Complex.div_re, ← add_div, le_div_iff₀ (Complex.normSq_pos.mpr hne)]
  simp only [Complex.normSq_apply, Complex.sub_re, Complex.sub_im, Complex.one_re,
    Complex.one_im, Complex.mul_re, Complex.mul_im, hr]
  have hp := mul_nonpos_of_nonpos_of_nonneg hn (sq_nonneg w.im)
  linear_combination (w.re - r.re) * hu + 2 * hp

end Endpoint
end
end BoydClean.Reciprocal
