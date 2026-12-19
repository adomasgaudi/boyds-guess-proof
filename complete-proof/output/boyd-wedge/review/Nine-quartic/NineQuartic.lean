import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! The scalar weights in Boyd's degree-nine argument, equations (5) and (6). -/

namespace NineQuartic

section Certificate

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

/-- The quartic equal to `q * (q - t x - x^3)` when the maximum in `t` is active. -/
def p (x : K) : K :=
  (6 / 25)^2 + (6 / 25 - 1) * x + 3 * x^2 - (3 + 6 / 25) * x^3 + x^4

-- Power coefficients of 204800000 * p ((i + v) / 80), in ascending order.
private def a0 (i : K) := 11796480 - 1945600 * i + 96000 * i^2 - 1296 * i^3 + 5 * i^4
private def a1 (i : K) := -1945600 + 192000 * i - 3888 * i^2 + 20 * i^3
private def a2 (i : K) := 96000 - 3888 * i + 30 * i^2
private def a3 (i : K) := -1296 + 20 * i

-- Bernstein coefficients, scaled by a further factor of 12 to clear fractions.
private def b0 (i : K) := 12 * a0 i
private def b1 (i : K) := b0 i + 3 * a1 i
private def b2 (i : K) := b0 i + 6 * a1 i + 2 * a2 i
private def b3 (i : K) := b0 i + 9 * a1 i + 6 * a2 i + 3 * a3 i
private def b4 (i : K) := b0 i + 12 * (a1 i + a2 i + a3 i + 5)

private theorem coefficients (i : Fin 32) :
    2736 ≤ b0 (i.val : K) ∧ 2736 ≤ b1 (i.val : K) ∧ 2736 ≤ b2 (i.val : K) ∧
      2736 ≤ b3 (i.val : K) ∧ 2736 ≤ b4 (i.val : K) := by
  fin_cases i <;> norm_num [b0, b1, b2, b3, b4, a0, a1, a2, a3]

private theorem bernstein_gap (i v : K) :
    2457600000 * p ((i + v) / 80) - 2736 =
      (b0 i - 2736) * (1 - v)^4 + (b1 i - 2736) * (4 * v * (1 - v)^3) +
      (b2 i - 2736) * (6 * v^2 * (1 - v)^2) +
      (b3 i - 2736) * (4 * v^3 * (1 - v)) + (b4 i - 2736) * v^4 := by
  unfold p b4 b3 b2 b1 b0 a3 a2 a1 a0
  ring

omit [IsStrictOrderedRing K] in
private theorem cell_cover (w : K) (hw : 0 ≤ w) (n : ℕ) (hwn : w ≤ (n : K) + 1) :
    ∃ i : Fin (n + 1), (i.val : K) ≤ w ∧ w ≤ (i.val : K) + 1 := by
  induction n with
  | zero =>
    exact ⟨0, by simpa using hw, by simpa using hwn⟩
  | succ n ih =>
    by_cases h : w ≤ (n : K) + 1
    · obtain ⟨i, hi, hi'⟩ := ih h
      exact ⟨⟨i.val, Nat.lt_succ_of_lt i.isLt⟩, hi, hi'⟩
    · exact ⟨⟨n + 1, Nat.lt_succ_self (n + 1)⟩,
        by simpa [Nat.cast_succ] using le_of_not_ge h, hwn⟩

/-- Exact Bernstein lower bound on the 32 equal subdivisions of `[0, 2/5]`.
The proof works over every linearly ordered field, including the rationals and reals. -/
theorem quartic_lower_bound {x : K} (hx : 0 ≤ x) (hx' : x ≤ 2 / 5) :
    57 / 51200000 ≤ p x := by
  have hw : 0 ≤ 80 * x := mul_nonneg (by norm_num) hx
  obtain ⟨i, hi, hi'⟩ := cell_cover (80 * x) hw 31 (by norm_num; linarith)
  let v : K := 80 * x - (i.val : K)
  have hv : 0 ≤ v := sub_nonneg.mpr hi
  have hv' : 0 ≤ 1 - v := by dsimp [v]; linarith
  have hxv : ((i.val : K) + v) / 80 = x := by dsimp [v]; ring
  obtain ⟨h0, h1, h2, h3, h4⟩ := coefficients (K := K) i
  have hgap := bernstein_gap (i.val : K) v
  rw [hxv] at hgap
  have hnonneg : 0 ≤ 2457600000 * p x - 2736 := by
    rw [hgap]
    exact add_nonneg
      (add_nonneg
        (add_nonneg
          (add_nonneg
            (mul_nonneg (sub_nonneg.mpr h0) (pow_nonneg hv' _))
            (mul_nonneg (sub_nonneg.mpr h1) (by positivity)))
          (mul_nonneg (sub_nonneg.mpr h2) (by positivity)))
        (mul_nonneg (sub_nonneg.mpr h3) (by positivity)))
      (mul_nonneg (sub_nonneg.mpr h4) (pow_nonneg hv _))
  linarith

theorem quartic_pos {x : K} (hx : 0 ≤ x) (hx' : x ≤ 2 / 5) : 0 < p x :=
  lt_of_lt_of_le (by norm_num) (quartic_lower_bound hx hx')

end Certificate

noncomputable def q : ℝ := 6 / 25

noncomputable def t (x : ℝ) : ℝ := x * max 0 ((1 - x)^3 / q - 1)

noncomputable def A (x : ℝ) : ℝ := 1 + t x / x

theorem q_pos : 0 < q := by norm_num [q]

theorem t_nonneg {x : ℝ} (hx : 0 ≤ x) : 0 ≤ t x :=
  mul_nonneg hx (le_max_left _ _)

theorem ratio_nonneg {x : ℝ} (hx : 0 < x) : 0 ≤ t x / x^3 :=
  div_nonneg (t_nonneg hx.le) (pow_nonneg hx.le _)

private theorem ratio_eq {x : ℝ} (hx : 0 < x) :
    t x / x^3 = max 0 ((1 - x)^3 / q - 1) / x^2 := by
  unfold t
  field_simp [hx.ne']

theorem ratio_antitone : AntitoneOn (fun x : ℝ => t x / x^3) (Set.Ioc 0 1) := by
  intro x hx y hy hxy
  change 0 < x ∧ x ≤ 1 at hx
  change 0 < y ∧ y ≤ 1 at hy
  change t y / y^3 ≤ t x / x^3
  rw [ratio_eq hy.1, ratio_eq hx.1]
  have hcube := pow_le_pow_left₀ (sub_nonneg.mpr hy.2) (sub_le_sub_left hxy 1) 3
  have htop : max 0 ((1 - y)^3 / q - 1) ≤ max 0 ((1 - x)^3 / q - 1) :=
    max_le_max_left 0 (sub_le_sub_right (div_le_div_of_nonneg_right hcube q_pos.le) 1)
  exact (div_le_div_of_nonneg_left (le_max_left _ _) (pow_pos hx.1 2)
    (pow_le_pow_left₀ hx.1.le hxy 2)).trans
      (div_le_div_of_nonneg_right htop (pow_nonneg hx.1.le 2))

theorem A_pos {x : ℝ} (hx : 0 < x) : 0 < A x := by
  have h := div_nonneg (t_nonneg hx.le) hx.le
  unfold A
  linarith

theorem complementary_weight {x y : ℝ} (_hx : 0 ≤ x) (hy : 0 < y)
    (hxy : y = 1 - x) : x^3 / A y = min (x^3) q := by
  have h : A y = 1 + max 0 (x^3 / q - 1) := by
    have hcomp : 1 - y = x := by linarith
    unfold A t
    rw [mul_div_cancel_left₀ _ hy.ne', hcomp]
  rw [h]
  by_cases hxq : x^3 ≤ q
  · rw [min_eq_left hxq, max_eq_left, add_zero, div_one]
    exact sub_nonpos.mpr ((div_le_iff₀ q_pos).mpr (by simpa using hxq))
  · have hq : q ≤ x^3 := le_of_not_ge hxq
    have hactive : 0 ≤ x^3 / q - 1 :=
      sub_nonneg.mpr ((le_div_iff₀ q_pos).mpr (by simpa using hq))
    rw [min_eq_right hq, max_eq_right hactive]
    have hs : 1 + (x^3 / q - 1) = x^3 / q := by ring
    rw [hs, div_eq_iff (div_pos (q_pos.trans_le hq) q_pos).ne']
    field_simp [q_pos.ne']

theorem t_eq_zero_of_cutoff {x : ℝ} (hx : 2 / 5 ≤ x) (hx1 : x ≤ 1) : t x = 0 := by
  have hcomplement : 1 - x ≤ (3 / 5 : ℝ) := by linarith
  have hcube : (1 - x)^3 ≤ q :=
    (pow_le_pow_left₀ (sub_nonneg.mpr hx1) hcomplement 3).trans (by norm_num [q])
  have hinactive : (1 - x)^3 / q - 1 ≤ 0 :=
    sub_nonpos.mpr ((div_le_iff₀ q_pos).mpr (by simpa using hcube))
  unfold t
  rw [max_eq_left hinactive, mul_zero]

theorem weight_bound {x : ℝ} (hx : 0 ≤ x) (hx1 : x ≤ 1) :
    t x + min (x^3) q ≤ q := by
  by_cases hsmall : x ≤ 2 / 5
  · have hcube : x^3 ≤ q :=
      (pow_le_pow_left₀ hx hsmall 3).trans (by norm_num [q])
    rw [min_eq_left hcube]
    by_cases hactive : 0 ≤ (1 - x)^3 / q - 1
    · have hgap : q * (q - (t x + x^3)) = p x := by
        unfold t
        rw [max_eq_right hactive]
        unfold q p
        ring
      have hnonneg : 0 ≤ q * (q - (t x + x^3)) := by
        rw [hgap]
        exact (quartic_pos hx hsmall).le
      exact sub_nonneg.mp (nonneg_of_mul_nonneg_right hnonneg q_pos)
    · unfold t
      rw [max_eq_left (le_of_not_ge hactive), mul_zero, zero_add]
      exact hcube
  · rw [t_eq_zero_of_cutoff (le_of_not_ge hsmall) hx1, zero_add]
    exact min_le_right _ _

end NineQuartic

#print axioms NineQuartic.quartic_lower_bound
#print axioms NineQuartic.ratio_antitone
#print axioms NineQuartic.complementary_weight
#print axioms NineQuartic.weight_bound
