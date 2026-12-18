import GodelMonodromy.BoydClean.Reciprocal.AlternativeLabels
import GodelMonodromy.BoydClean.Reciprocal.GapsLocus

namespace BoydClean.Reciprocal.AngularLabels
open Polynomial Set Real
open scoped ComplexConjugate
noncomputable section

def turn (t : ℝ) : ℂ := Complex.exp (((2 * π * t : ℝ) : ℂ) * Complex.I)
def angle (w : ℂ) : ℝ := Int.fract (Complex.arg w / (2 * π))

theorem norm_turn (t : ℝ) : ‖turn t‖ = 1 := Complex.norm_exp_ofReal_mul_I _
theorem angle_mem (w : ℂ) : angle w ∈ Ico (0 : ℝ) 1 :=
  ⟨Int.fract_nonneg _, Int.fract_lt_one _⟩

theorem turn_eq {s t : ℝ} : turn s = turn t ↔ ∃ k : ℤ, s = t + k := by
  rw [turn, turn, Complex.exp_eq_exp_iff_exists_int]
  apply exists_congr
  intro k
  constructor
  · intro h
    apply mul_left_cancel₀ (show (2 * π : ℝ) ≠ 0 by positivity)
    apply Complex.ofReal_injective
    apply mul_right_cancel₀ Complex.I_ne_zero
    rw [h]
    push_cast
    ring
  · intro h
    rw [h]
    push_cast
    ring

theorem turn_fract (t : ℝ) : turn (Int.fract t) = turn t :=
  turn_eq.mpr ⟨-⌊t⌋, by rw [Int.cast_neg, ← sub_eq_add_neg]; rfl⟩

theorem turn_neg (t : ℝ) : turn (-t) = (turn t)⁻¹ := by
  simp [turn, Complex.exp_neg]

theorem turn_reflect (t : ℝ) : turn (1-t) = conj (turn t) := by
  rw [show turn (1-t) = turn (-t) from turn_eq.mpr ⟨1, by push_cast; ring⟩]
  simp [turn, ← Complex.exp_conj, map_ofNat]

theorem turn_inj {s t : ℝ} (hs : s ∈ Ico (0 : ℝ) 1) (ht : t ∈ Ico (0 : ℝ) 1)
    (he : turn s = turn t) : s = t := by
  obtain ⟨k, hk⟩ := turn_eq.mp he
  have h1 : (-1 : ℤ) < k := by exact_mod_cast (show (-1 : ℝ) < k by linarith [hs.1, ht.2])
  have h2 : k < 1 := by exact_mod_cast (show (k : ℝ) < 1 by linarith [hs.2, ht.1])
  rw [show k = 0 by omega, Int.cast_zero, add_zero] at hk
  exact hk

theorem ray_angle (w : ℂ) : OnRay w (angle w) := by
  change w = (‖w‖ : ℂ) * turn (Int.fract _)
  rw [turn_fract, turn, mul_div_cancel₀ _ (show (2 * π : ℝ) ≠ 0 by positivity),
    Complex.norm_mul_exp_arg_mul_I]

theorem angle_of_ray {w : ℂ} {t : ℝ} (hw : w ≠ 0) (ht : t ∈ Ico (0 : ℝ) 1)
    (h : OnRay w t) : angle w = t := by
  apply turn_inj (angle_mem _) ht
  apply mul_left_cancel₀ (show (‖w‖ : ℂ) ≠ 0 by exact_mod_cast norm_ne_zero_iff.mpr hw)
  exact (ray_angle w).symm.trans h

theorem turn_angle {w : ℂ} (hw : ‖w‖ = 1) : turn (angle w) = w := by
  have h : w = (‖w‖ : ℂ) * turn (angle w) := ray_angle w
  simpa only [hw, Complex.ofReal_one, one_mul] using h.symm

theorem angle_reflect {w : ℂ} (hw : w ≠ 0) (ha : 0 < angle w) :
    angle (conj w) = 1 - angle w := by
  apply angle_of_ray (by simpa using hw)
    ⟨sub_nonneg.mpr (angle_mem w).2.le, by linarith⟩
  change conj w = (‖conj w‖ : ℂ) * turn (1 - angle w)
  rw [turn_reflect, Complex.norm_conj]
  simpa using congrArg (starRingEnd ℂ) (show w = (‖w‖ : ℂ) * turn (angle w) from ray_angle w)

theorem angle_pos {w : ℂ} (hw : ArcPair.Valid w) : 0 < angle w := by
  refine lt_of_le_of_ne (angle_mem w).1 (fun h => hw.2 ?_)
  rw [← turn_angle hw.1, ← h]
  simp [turn]

variable {P : ℤ[X]} (A : AngularLabels P)

theorem right_reflect (t : ℝ) : A.right (1-t) = 1 - A.left t := by
  rw [show 1-t = -t+1 by ring, A.shiftR]
  have h := A.reflect (-t)
  rw [neg_neg] at h
  linarith

theorem left_reflect (t : ℝ) : A.left (1-t) = 1 - A.right t := by
  rw [show 1-t = -t+1 by ring, A.shiftL, A.reflect]; ring

theorem bounds (t : ℝ) (ht : t ∈ Ico (0 : ℝ) 1) :
    A.left 0 ≤ A.left t ∧ 0 ≤ A.right t ∧ A.right t ≤ A.left 0 + 1 := by
  have hz := A.reflect 0
  rw [neg_zero] at hz
  have hu := A.mono (show t < 0 + 1 by simpa using ht.2)
  rw [A.shiftL] at hu
  rcases ht.1.eq_or_lt with h | h
  · subst t; exact ⟨le_rfl, by linarith [A.ordered 0], hu⟩
  exact ⟨(A.ordered 0).trans (A.mono h),
    by linarith [A.ordered 0, A.mono h, A.ordered t], hu⟩

theorem translate (f : ℝ → ℝ) (hs : ∀ t, f (t+1) = f t + 1) (t : ℝ) (n : ℤ) :
    f (t+n) = f t + n := by
  induction n using Int.induction_on with
  | zero => simp
  | succ n ih =>
    push_cast at ih ⊢
    rw [← add_assoc, hs, ih, add_assoc]
  | pred n ih =>
    push_cast
    have h := hs (t + ((-↑n : ℝ) - 1))
    rw [show t + ((-↑n : ℝ) - 1) + 1 = t + -↑n by ring] at h
    push_cast at ih
    linarith

end
end BoydClean.Reciprocal.AngularLabels
