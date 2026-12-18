import GodelMonodromy.BoydClean.Reciprocal.NeedleBounds
import GodelMonodromy.BoydClean.Reciprocal.NeedlePairs
import Mathlib.Analysis.SpecialFunctions.Complex.LogDeriv
import Mathlib.Analysis.InnerProductSpace.Basic

/-! Explicit reciprocal Schwarz quotient for one radial slit. In coordinates
where the slit lies on the positive axis, the two roots A and B have product
4Dz. Their squared moduli have a continuous sum even on the cut. -/
namespace BoydClean.Reciprocal.Koebe
noncomputable section

def rot (w z : ℂ) := z / w * ‖w‖

def Q (D : ℝ) (z : ℂ) := (1 + z) ^ 2 - 4 * (D : ℂ) * z

def root (D : ℝ) (z : ℂ) := Complex.exp (Complex.log (Q D z) / 2)

def test (D : ℝ) (z : ℂ) := (1 + z + root D z) ^ 2 / (4 * (D : ℂ))

def middle (D : ℝ) (z : ℂ) := ‖1 + z‖ ^ 2 + ‖Q D z‖

def majorant (D : ℝ) (z : ℂ) :=
  (middle D z + Real.sqrt (middle D z ^ 2 - (4 * D * ‖z‖) ^ 2)) / (4 * D)

theorem majorant_continuous (D : ℝ) : Continuous (majorant D) := by
  unfold majorant middle Q
  fun_prop

theorem norm_rot {w : ℂ} (hw : w ≠ 0) (z : ℂ) : ‖rot w z‖ = ‖z‖ := by
  rw [rot, norm_mul, norm_div, Complex.norm_real, Real.norm_eq_abs, abs_norm,
    div_mul_cancel₀ _ (norm_ne_zero_iff.mpr hw)]

theorem test_zero {D : ℝ} (hd : 0 < D) : ‖test D 0‖ = D⁻¹ := by
  have he : test D 0 = (D : ℂ)⁻¹ := by
    simp [test, root, Q]
    <;> field_simp
    <;> ring
  rw [he, norm_inv, Complex.norm_real, Real.norm_eq_abs, abs_of_pos hd]

private theorem root_sq {D : ℝ} {z : ℂ} (hq : Q D z ∈ Complex.slitPlane) :
    root D z ^ 2 = Q D z := by
  rw [root, sq, ← Complex.exp_add, add_halves, Complex.exp_log (Complex.slitPlane_ne_zero hq)]

private theorem test_data {D : ℝ} (hd : 0 < D) {z : ℂ} (hq : Q D z ∈ Complex.slitPlane) :
    ∃ a b : ℝ, 0 ≤ a ∧ 0 ≤ b ∧ ‖test D z‖ = a / (4 * D) ∧
      a + b = 2 * middle D z ∧ a * b = (4 * D * ‖z‖) ^ 2 := by
  refine ⟨‖1 + z + root D z‖ ^ 2, ‖1 + z - root D z‖ ^ 2, by positivity, by positivity, ?_, ?_, ?_⟩
  · simp [test, norm_pow, abs_of_pos hd]
  · rw [parallelogram_law_with_norm ℂ, ← norm_pow (root D z), root_sq hq]
    rfl
  · rw [← mul_pow, ← norm_mul, ← sq_sub_sq, root_sq hq, Q, sub_sub_cancel]
    simp [abs_of_pos hd]

theorem test_majorant {D : ℝ} (hd : 0 < D) {z : ℂ} (hq : Q D z ∈ Complex.slitPlane) :
    ‖test D z‖ ≤ majorant D z := by
  obtain ⟨a, b, _, _, he, hl, hp⟩ := test_data hd hq
  rw [he, majorant, ← hp, show middle D z ^ 2 - a * b = (a - middle D z) ^ 2 by
    nlinarith [congrArg (fun x => a * x) hl], Real.sqrt_sq_eq_abs]
  exact div_le_div_of_nonneg_right (by linarith [le_abs_self (a - middle D z)]) (by positivity)

theorem test_bound {D : ℝ} (hd : 1 ≤ D) {z : ℂ} (hz : ‖z‖ < 1)
    (hq : Q D z ∈ Complex.slitPlane) : ‖test D z‖ ≤ 1 := by
  have hd0 := zero_lt_one.trans_le hd
  obtain ⟨a, b, ha, hb, he, hl, hp⟩ := test_data hd0 hq
  have hq' : ‖Q D z‖ ≤ ‖1 - z‖ ^ 2 + 4 * (D - 1) * ‖z‖ := by
    rw [show Q D z = (1 - z) ^ 2 - 4 * ((D - 1 : ℝ) : ℂ) * z by unfold Q; push_cast; ring]
    refine (norm_sub_le _ _).trans_eq ?_
    rw [norm_pow, norm_mul, norm_mul, Complex.norm_real, Real.norm_eq_abs,
      abs_of_nonneg (sub_nonneg.mpr hd)]
    simp
  have hpara := parallelogram_law_with_norm ℂ (1 : ℂ) z
  rw [norm_one] at hpara
  unfold middle at hl
  have hu : a + b ≤ 4 * D * (1 + ‖z‖ ^ 2) := by
    nlinarith [mul_nonneg (sub_nonneg.mpr hd) (sq_nonneg (1 - ‖z‖))]
  rw [he, div_le_one (by positivity)]
  by_contra! h
  have hb' : b < 4 * D := by nlinarith [mul_pos hd0 (sub_pos.mpr
    (pow_lt_one₀ (norm_nonneg z) hz (by decide : 2 ≠ 0)))]
  have hs := mul_neg_of_pos_of_neg (sub_pos.mpr h) (sub_neg.mpr hb')
  nlinarith [mul_le_mul_of_nonneg_left hu hd0.le]

end
end BoydClean.Reciprocal.Koebe
