import GodelMonodromy.BoydClean.Reciprocal.NeedleOrientation
import GodelMonodromy.BoydClean.Reciprocal.NeedleRay

namespace BoydClean.Reciprocal
open Set Metric Filter Function Real
open scoped ComplexConjugate Topology
noncomputable section

def turnArg (z : ℂ) : ℝ := z.arg / (2 * π)

theorem onRay_arg (z : ℂ) : OnRay z (turnArg z) := by
  unfold OnRay turnArg
  rw [mul_div_cancel₀ _ (mul_pos two_pos pi_pos).ne', Complex.norm_mul_exp_arg_mul_I]

theorem onRay_mul {z w : ℂ} {a b : ℝ} (hz : OnRay z a) (hw : OnRay w b) :
    OnRay (z*w) (a+b) := by
  change z*w = (‖z*w‖ : ℂ) * rayPoint (a+b)
  rw [norm_mul, Complex.ofReal_mul, rayPoint_add, mul_mul_mul_comm]
  exact congrArg₂ (· * ·) hz hw

theorem onRay_div {z w : ℂ} {a b : ℝ} (hz : OnRay z a) (hw : OnRay w b) :
    OnRay (z/w) (a-b) := by
  change z/w = (‖z/w‖ : ℂ) * rayPoint (a-b)
  have he : rayPoint (-b) = (rayPoint b)⁻¹ := by
    simp only [rayPoint, mul_neg, Complex.ofReal_neg, neg_mul, Complex.exp_neg]
  rw [norm_div, Complex.ofReal_div, sub_eq_add_neg, rayPoint_add, he, ← div_eq_mul_inv,
    div_mul_div_comm]
  exact congrArg₂ (· / ·) hz hw

theorem turnArg_cont {z : ℂ} (h : z ∈ Complex.slitPlane) : ContinuousAt turnArg z :=
  (Complex.continuousAt_arg h).div_const _

theorem turnArg_bound (z : ℂ) : |turnArg z| ≤ 1 / 2 := by
  rw [turnArg, abs_div, abs_of_pos (mul_pos two_pos pi_pos), div_le_iff₀ (mul_pos two_pos pi_pos)]
  linarith [Complex.abs_arg_le_pi z]

namespace PolarMap
variable {U : Set ℂ} {f : ℂ → ℂ} (m : PolarMap U f) {z : ℂ} {r : ℝ}

/-- The inverse image at radius r, with the input angle measured in turns. -/
def point (U : Set ℂ) (f : ℂ → ℂ) (r t : ℝ) :=
  invFunOn f U ((r : ℂ) * rayPoint t)

def level (U : Set ℂ) (f : ℂ → ℂ) (r t : ℝ) :=
  t - turnArg (dslope f 0 (point U f r t))

theorem point_norm_arg (hr : r ∈ Ioo (0 : ℝ) 1) (t : ℝ) :
    ‖(r : ℂ) * rayPoint t‖ = r := by
  rw [norm_mul, Complex.norm_real, Real.norm_eq_abs, abs_of_pos hr.1, rayPoint_norm, mul_one]

theorem point_ball (hr : r ∈ Ioo (0 : ℝ) 1) (t : ℝ) :
    (r : ℂ) * rayPoint t ∈ ball (0 : ℂ) 1 := by
  rw [mem_ball_zero_iff, point_norm_arg hr]
  exact hr.2

include m

theorem point_mem (hr : r ∈ Ioo (0 : ℝ) 1) (t : ℝ) : point U f r t ∈ U :=
  invFunOn_mem (m.bij.surjOn (point_ball hr t))

theorem point_eval (hr : r ∈ Ioo (0 : ℝ) 1) (t : ℝ) :
    f (point U f r t) = (r : ℂ) * rayPoint t :=
  invFunOn_eq (m.bij.surjOn (point_ball hr t))

theorem point_norm (hr : r ∈ Ioo (0 : ℝ) 1) (t : ℝ) : ‖f (point U f r t)‖ = r := by
  rw [m.point_eval hr, point_norm_arg hr]

theorem point_ne (hr : r ∈ Ioo (0 : ℝ) 1) (t : ℝ) : point U f r t ≠ 0 := by
  intro he
  have hh := m.point_norm hr t
  rw [he, m.fixed, norm_zero] at hh
  exact hr.1.ne hh

theorem eval_dslope (z : ℂ) : z * dslope f 0 z = f z := by
  simpa [m.fixed] using sub_smul_dslope f 0 z

theorem point_ray (hr : r ∈ Ioo (0 : ℝ) 1) (t : ℝ) :
    OnRay (point U f r t) (level U f r t) := by
  have he : OnRay (f (point U f r t)) t := by
    unfold OnRay
    rw [m.point_norm hr, m.point_eval hr]
    rfl
  have hd := onRay_div he (onRay_arg (dslope f 0 (point U f r t)))
  rw [← m.eval_dslope, mul_div_cancel_right₀ _ (m.dslope_ne (m.point_mem hr t))] at hd
  exact hd

theorem level_cont (hr : r ∈ Ioo (0 : ℝ) 1) : Continuous (level U f r) := by
  have hp : Continuous (point U f r) := (inverse_continuous m.isOpen m.diff m.bij).comp_continuous
    (continuous_const.mul rayPoint_cont) (point_ball hr)
  have hd := m.dslope_cont.comp_continuous hp (m.point_mem hr)
  have hct : Continuous (turnArg ∘ (dslope f 0 ∘ point U f r)) := by
    refine continuous_iff_continuousAt.mpr fun t => ?_
    have h₁ : Tendsto (dslope f 0 ∘ point U f r) (𝓝 t) (𝓝 ((dslope f 0 ∘ point U f r) t)) :=
      hd.tendsto t
    have h₂ : Tendsto turnArg (𝓝 ((dslope f 0 ∘ point U f r) t))
        (𝓝 (turnArg ((dslope f 0 ∘ point U f r) t))) :=
      (turnArg_cont (m.dslope_slitPlane (m.point_mem hr t))).tendsto
    exact h₂.comp h₁
  exact continuous_id.sub hct

theorem level_injective (hr : r ∈ Ioo (0 : ℝ) 1) : Injective (level U f r) := by
  intro a b hab
  have he (t : ℝ) : (point U f r t).arg = (rayPoint (level U f r t)).arg := by
    have hh := m.point_ray hr t
    change point U f r t = (‖point U f r t‖ : ℂ) * rayPoint (level U f r t) at hh
    exact (congrArg Complex.arg hh).trans (Complex.arg_real_mul _
      (norm_pos_iff.mpr (m.point_ne hr t)))
  have hp := m.same_ray (m.point_mem hr a) (m.point_mem hr b)
    ((m.point_norm hr a).trans (m.point_norm hr b).symm) (by rw [he, he b, hab])
  unfold level at hab
  rw [hp] at hab
  linarith

theorem level_strict (hr : r ∈ Ioo (0 : ℝ) 1) : StrictMono (level U f r) := by
  rcases (m.level_cont hr).strictMono_of_inj (m.level_injective hr) with h | h
  · exact h
  have he := h (show (0 : ℝ) < 0 + 1 by norm_num)
  unfold level point at he
  rw [rayPoint_shift] at he
  linarith

theorem level_surj (hr : r ∈ Ioo (0 : ℝ) 1) : Surjective (level U f r) := by
  intro t
  have he (s : ℝ) : s - 1 / 2 ≤ level U f r s ∧ level U f r s ≤ s + 1 / 2 := by
    unfold level
    constructor <;> linarith [(abs_le.mp (turnArg_bound (dslope f 0 (point U f r s)))).1,
      (abs_le.mp (turnArg_bound (dslope f 0 (point U f r s)))).2]
  obtain ⟨s, _, h⟩ := intermediate_value_Icc (show t - 1 ≤ t + 1 by linarith)
    (m.level_cont hr).continuousOn (show t ∈ _ from
      ⟨by linarith [(he (t-1)).2], by linarith [(he (t+1)).1]⟩)
  exact ⟨s, h⟩

end PolarMap
end
end BoydClean.Reciprocal

#print axioms BoydClean.Reciprocal.PolarMap.level_strict
#print axioms BoydClean.Reciprocal.PolarMap.level_surj