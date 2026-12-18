import GodelMonodromy.BoydClean.Reciprocal.GapsCircle

namespace BoydClean.Reciprocal
open scoped ComplexConjugate
noncomputable section

/-- Real coordinate on the unit circle punctured at 1. -/
def cayley (z : ℂ) : ℝ := ((z + 1) / (z - 1) * Complex.I).re

variable {a b z : ℂ}

theorem cayley_val (hz : ‖z‖ = 1) (hz1 : z ≠ 1) :
    (cayley z : ℂ) = (z + 1) / (z - 1) * Complex.I := by
  apply Complex.conj_eq_iff_re.mp
  have hn : z ≠ 0 := norm_ne_zero_iff.mp (hz.trans_ne one_ne_zero)
  have hc : conj z = z⁻¹ := by rw [Complex.inv_def, Complex.normSq_eq_norm_sq, hz]; simp
  have h := sub_ne_zero.mpr hz1
  rw [map_mul, map_div₀, map_add, map_sub, map_one, hc, Complex.conj_I,
    show z⁻¹ - 1 = -(z - 1) / z by field_simp; ring]
  field_simp
  ring

theorem cayley_conj (z : ℂ) : cayley (conj z) = -cayley z := by
  unfold cayley
  rw [show (conj z + 1) / (conj z - 1) = conj ((z + 1) / (z - 1)) by simp]
  simp only [Complex.mul_re, Complex.I_re, Complex.I_im, Complex.conj_im, mul_zero, mul_one,
    zero_sub]

private theorem cayley_sub (hz : ‖z‖ = 1) (hz1 : z ≠ 1) (ha : ‖a‖ = 1) (ha1 : a ≠ 1) :
    ((cayley z - cayley a : ℝ) : ℂ) =
      (2 * Complex.I / (z - 1)) * ((z - a) / (1 - a)) := by
  have h := sub_ne_zero.mpr hz1
  have h' := sub_ne_zero.mpr ha1
  have h'' := sub_ne_zero.mpr ha1.symm
  rw [Complex.ofReal_sub, cayley_val hz hz1, cayley_val ha ha1]
  field_simp
  ring

theorem cayley_ratio (hz : ‖z‖ = 1) (hz1 : z ≠ 1)
    (ha : ‖a‖ = 1) (ha1 : a ≠ 1) (hb : ‖b‖ = 1) (hb1 : b ≠ 1) :
    arcPhase a b * (z - a) / (z - b) =
      (((cayley z - cayley a) / (cayley z - cayley b) : ℝ) : ℂ) := by
  have hn : 2 * Complex.I / (z - 1) ≠ 0 :=
    div_ne_zero (mul_ne_zero (by norm_num) Complex.I_ne_zero) (sub_ne_zero.mpr hz1)
  rw [Complex.ofReal_div, cayley_sub hz hz1 ha ha1, cayley_sub hz hz1 hb hb1,
    mul_div_mul_left _ _ hn, arcPhase]
  simp only [div_eq_mul_inv, mul_inv, inv_inv]
  ring

/-- The non-wrapping arc has exactly the ordered interval as its chart image
(including both endpoints, also when the interval degenerates). -/
theorem mem_arc_iff (hz : ‖z‖ = 1) (hz1 : z ≠ 1)
    (ha : ‖a‖ = 1) (ha1 : a ≠ 1) (hb : ‖b‖ = 1) (hb1 : b ≠ 1)
    (hab : cayley a ≤ cayley b) :
    z ∈ pairCut a b (arcPhase a b) ↔ cayley a ≤ cayley z ∧ cayley z ≤ cayley b := by
  change z = b ∨ arcPhase a b * (z - a) / (z - b) ∉ Complex.slitPlane ↔ _
  rw [cayley_ratio hz hz1 ha ha1 hb hb1, Complex.ofReal_mem_slitPlane, not_lt, div_nonpos_iff]
  grind

theorem mem_wrapping_arc_iff (hz : ‖z‖ = 1) (hz1 : z ≠ 1)
    (ha : ‖a‖ = 1) (ha1 : a ≠ 1) (hb : ‖b‖ = 1) (hb1 : b ≠ 1)
    (hab : cayley a ≤ cayley b) :
    z ∈ pairCut a b (-arcPhase a b) ↔ cayley z ≤ cayley a ∨ cayley b ≤ cayley z := by
  change z = b ∨ -arcPhase a b * (z - a) / (z - b) ∉ Complex.slitPlane ↔ _
  rw [neg_mul, neg_div, cayley_ratio hz hz1 ha ha1 hb hb1, ← Complex.ofReal_neg,
    Complex.ofReal_mem_slitPlane, not_lt, neg_nonpos, div_nonneg_iff]
  grind

end
end BoydClean.Reciprocal

#print axioms BoydClean.Reciprocal.mem_arc_iff
#print axioms BoydClean.Reciprocal.mem_wrapping_arc_iff