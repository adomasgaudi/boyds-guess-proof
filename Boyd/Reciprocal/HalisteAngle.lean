import Mathlib.Analysis.Complex.SqrtDeriv
import Mathlib.Analysis.SpecialFunctions.Complex.Arctan
import Mathlib.Analysis.SpecialFunctions.Complex.LogDeriv

/-! Harmonic measure of the imaginary segment [-ib,ib] in the right
half-plane after taking a principal square root. The real part is continuous
through the negative real ray between -b² and zero, from both sides. -/
namespace BoydClean.Reciprocal.SlitAngle
open Filter Real
open scoped Topology ComplexConjugate
noncomputable section

def ratio (b : ℝ) (z : ℂ) : ℂ :=
  (z.sqrt + b * Complex.I) / (z.sqrt - b * Complex.I)

def angle (b : ℝ) (z : ℂ) : ℂ :=
  -Complex.I * Complex.log (ratio b z) / (π : ℂ)

def numerator (b : ℝ) (z : ℂ) : ℂ :=
  ((‖z‖ - b ^ 2 : ℝ) : ℂ) +
    ((2 * b * Real.sqrt ((‖z‖ + z.re) / 2) : ℝ) : ℂ) * Complex.I

theorem re_root (z : ℂ) : z.sqrt.re = Real.sqrt ((‖z‖ + z.re) / 2) := by
  rw [Complex.sqrt_eq_real_add_ite]
  split <;> simp

theorem normSq_root (z : ℂ) : Complex.normSq z.sqrt = ‖z‖ := by
  by_cases hz : z = 0
  · simp [hz]
  rw [Complex.normSq_eq_norm_sq, ← norm_pow, sqrt_eq_exp hz, sq, ← Complex.exp_add,
    add_halves, Complex.exp_log hz]

theorem root_pos {z : ℂ} (hz : z ∈ Complex.slitPlane) : 0 < z.sqrt.re := by
  rw [re_root]
  apply Real.sqrt_pos_of_pos
  rcases hz with h | h
  · positivity
  have hh : z.re ^ 2 < ‖z‖ ^ 2 := by
    rw [← Complex.normSq_eq_norm_sq, Complex.normSq_apply]
    nlinarith [sq_pos_of_ne_zero h]
  nlinarith [norm_nonneg z]

theorem denom_ne (b : ℝ) {z : ℂ} (hz : z ∈ Complex.slitPlane) :
    z.sqrt - b * Complex.I ≠ 0 := by
  intro h
  have ht := congrArg Complex.re h
  simp at ht
  exact (root_pos hz).ne' ht

theorem ratio_mul (b : ℝ) {z : ℂ} (hz : z ∈ Complex.slitPlane) :
    ratio b z * (Complex.normSq (z.sqrt - b * Complex.I) : ℂ) = numerator b z := by
  rw [← Complex.mul_conj, ratio, ← mul_assoc, div_mul_cancel₀ _ (denom_ne b hz)]
  unfold numerator
  rw [← re_root, ← normSq_root z]
  apply Complex.ext <;> simp [Complex.normSq_apply, sq] <;> ring

theorem ratio_pos {b : ℝ} (hb : 0 < b) {z : ℂ} (hz : z ∈ Complex.slitPlane) :
    0 < (ratio b z).im := by
  have he := congrArg Complex.im (ratio_mul b hz)
  rw [Complex.im_mul_ofReal, numerator, Complex.add_im, Complex.ofReal_im, zero_add,
    Complex.mul_I_im, Complex.ofReal_re, ← re_root] at he
  apply pos_of_mul_pos_left _ (Complex.normSq_nonneg (z.sqrt - b * Complex.I))
  rw [he]
  exact mul_pos (mul_pos (by norm_num) hb) (root_pos hz)

theorem angle_diff {b : ℝ} (hb : 0 < b) {z : ℂ} (hz : z ∈ Complex.slitPlane) :
    DifferentiableAt ℂ (angle b) z := by
  have h := Complex.differentiableAt_sqrt hz
  have hd : DifferentiableAt ℂ (ratio b) z :=
    (h.add_const _).div (h.sub_const _) (denom_ne b hz)
  exact (hd.clog (Or.inr (ratio_pos hb hz).ne')).const_mul _ |>.div_const _

theorem angle_re (b : ℝ) (z : ℂ) :
    (angle b z).re = (ratio b z).arg / π := by
  simp [angle, Complex.div_ofReal_re, Complex.log_im]

theorem angle_bounds {b : ℝ} (hb : 0 < b) {z : ℂ} (hz : z ∈ Complex.slitPlane) :
    (angle b z).re ∈ Set.Icc (0 : ℝ) 1 := by
  rw [angle_re]
  exact ⟨div_nonneg (Complex.arg_nonneg_iff.mpr (ratio_pos hb hz).le) pi_pos.le,
    (div_le_one pi_pos).mpr (Complex.arg_le_pi _)⟩

theorem angle_one (b : ℝ) : (angle b 1).re = 2 * Real.arctan b / π := by
  have he : angle b 1 = ((2 * Real.arctan b / π : ℝ) : ℂ) := by
    simp only [angle, ratio, Complex.sqrt_one, Complex.ofReal_div, Complex.ofReal_mul,
      Complex.ofReal_ofNat, Complex.ofReal_arctan, Complex.arctan]
    ring
  rw [he, Complex.ofReal_re]

theorem angle_limit {b : ℝ} (hb0 : 0 < b) {a : ℝ} (ha : a ≤ 0) (hl : -b ^ 2 < a) :
    Tendsto (fun z => (angle b z).re) (𝓝[Complex.slitPlane] (a : ℂ)) (𝓝 1) := by

  have hc : Continuous (numerator b) := by unfold numerator; fun_prop
  have he : numerator b a = ((-a - b ^ 2 : ℝ) : ℂ) := by
    simp [numerator, abs_of_nonpos ha]
  have harg := Complex.tendsto_arg_nhdsWithin_im_nonneg_of_re_neg_of_im_zero
    (z := numerator b a) (by rw [he, Complex.ofReal_re]; linarith) (by rw [he, Complex.ofReal_im])
  have ht : Tendsto (numerator b) (𝓝[Complex.slitPlane] (a : ℂ))
      (𝓝[{y : ℂ | 0 ≤ y.im}] (numerator b a)) := by
    apply tendsto_nhdsWithin_iff.mpr
    refine ⟨hc.continuousWithinAt, ?_⟩
    filter_upwards [self_mem_nhdsWithin] with z hz
    change 0 ≤ (numerator b z).im
    simp only [numerator, Complex.add_im, Complex.ofReal_im, Complex.mul_I_im,
      Complex.ofReal_re, zero_add]
    positivity
  have hh := (harg.comp ht).div_const π
  rw [div_self pi_ne_zero] at hh
  apply hh.congr'
  filter_upwards [self_mem_nhdsWithin] with z hz
  rw [angle_re, Function.comp_apply, ← ratio_mul b hz,
    Complex.arg_mul_real (Complex.normSq_pos.mpr (denom_ne b hz))]

end
end BoydClean.Reciprocal.SlitAngle
