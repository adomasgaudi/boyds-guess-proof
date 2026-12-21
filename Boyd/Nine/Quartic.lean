import AnalyticTools.SchurFunctions.Weighted

open AnalyticTools

namespace NineQuartic

open Finset AnalyticTools.Weighted

noncomputable section

def q : ℝ := 6 / 25

def t (z : ℝ) : ℝ := z * max 0 ((1 - z) ^ 3 / q - 1)

theorem quartic_pos {x : ℝ} (hx : 0 ≤ x) (hx' : x ≤ 2 / 5) :
    0 < q ^ 2 + (q - 1) * x + 3 * x ^ 2 - (3 + q) * x ^ 3 + x ^ 4 := by
  unfold q
  nlinarith [mul_nonneg (mul_nonneg hx (sub_nonneg.2 hx')) (sq_nonneg (x - 17 / 100)),
    sq_nonneg (x - 17 / 100), mul_nonneg (sq_nonneg (x - 17 / 100)) (sq_nonneg x),
    mul_nonneg (sq_nonneg (x - 17 / 100)) hx]

theorem ratio_eq {x : ℝ} (hx : 0 < x) : t x / x ^ 3 = max 0 ((1 - x) ^ 3 / q - 1) / x ^ 2 := by
  unfold t; field_simp

theorem ratio_antitone : AntitoneOn (fun x => t x / x ^ 3) (Set.Ioc 0 1) := fun y hy z hz hyz => by
  simp only [ratio_eq hy.1, ratio_eq hz.1]
  have : (1 - z) ^ 3 ≤ (1 - y) ^ 3 := pow_le_pow_left₀ (by linarith [hz.2]) (by linarith) 3
  exact div_le_div₀ (le_max_left _ _) (max_le_max_left _ (by unfold q; linarith))
    (pow_pos hy.1 2) (pow_le_pow_left₀ hy.1.le hyz 2)

theorem complementary_weight {x : ℝ} (hx1 : x < 1) :
    x ^ 3 / (1 + t (1 - x) / (1 - x)) = min (x ^ 3) q := by
  have hq : (0 : ℝ) < q := by norm_num [q]
  rw [t, mul_div_cancel_left₀ _ (by linarith), sub_sub_cancel]
  rcases le_total (x ^ 3) q with h | h
  · rw [max_eq_left (by rw [sub_nonpos, div_le_one hq]; exact h), min_eq_left h]; simp
  · rw [max_eq_right (by rw [sub_nonneg, le_div_iff₀ hq]; linarith), min_eq_right h]
    field_simp
    ring

theorem weight_bound {x : ℝ} (hx : 0 ≤ x) (hx1 : x ≤ 1) : t x + min (x ^ 3) q ≤ q := by
  have hq : (0 : ℝ) < q := by norm_num [q]
  rcases le_or_gt x (2 / 5) with hsmall | hlarge
  · have hcube : x ^ 3 ≤ q := (pow_le_pow_left₀ hx hsmall 3).trans (by norm_num [q])
    rw [min_eq_left hcube, t]
    rcases le_total ((1 - x) ^ 3 / q - 1) 0 with h | h
    · rw [max_eq_left h]; linarith
    · rw [max_eq_right h]
      have hp := quartic_pos hx hsmall
      have e : q * (q - (x * ((1 - x) ^ 3 / q - 1) + x ^ 3)) =
          q ^ 2 + (q - 1) * x + 3 * x ^ 2 - (3 + q) * x ^ 3 + x ^ 4 := by field_simp; ring
      nlinarith
  · have : (1 - x) ^ 3 ≤ q := (pow_le_pow_left₀ (by linarith) (by linarith : 1 - x ≤ 3 / 5) 3).trans
      (by norm_num [q])
    rw [t, max_eq_left (by rw [sub_nonpos, div_le_one hq]; exact this), mul_zero, zero_add]
    exact min_le_right _ _

theorem young {A : ℝ} (hA : 0 < A) (a b : ℝ) : 2 * |a * b| ≤ A * b ^ 2 + a ^ 2 / A := by
  rw [abs_mul, add_div' _ _ _ hA.ne', le_div_iff₀ hA]
  have := sq_nonneg (A * |b| - |a|)
  rw [sub_sq, mul_pow, sq_abs, sq_abs] at this
  nlinarith

theorem weighted_error_cap {m : ℕ} {b h : ℕ → ℝ}
    (hprefix : ∀ N ≤ m, (∑ j ∈ Ico 1 N, x m j ^ 2 * b j ^ 2) ≤ ∑ j ∈ Ico 1 N, h j ^ 2) :
    (∑ i ∈ Ico 1 m, |h i * b (m - i)|) - (∑ j ∈ Ico 1 m, b j ^ 2) / 2 ≤
      (3 / 25) * ∑ i ∈ Ico 1 m, h i ^ 2 / x m i ^ 3 := by

  have hA (j : ℕ) (hj : j ∈ Ico 1 m) : 0 < 1 + t (x m j) / x m j := by
    have := x_mem hj
    have : 0 ≤ t (x m j) / x m j := div_nonneg (mul_nonneg this.1.le (le_max_left _ _)) this.1.le
    linarith

  have hyoung : ∀ i ∈ Ico 1 m, 2 * |h i * b (m - i)| ≤ (1 + t (x m (m - i)) / x m (m - i)) *
      b (m - i) ^ 2 + min (x m i ^ 3) q * (h i ^ 2 / x m i ^ 3) := fun i hi => by
    have hx := (x_mem hi).1
    have hAi := hA _ (reflect_mem hi)
    have hlt : x m i < 1 := by
      rw [← sub_pos, ← x_reflect hi]; exact (x_mem (reflect_mem hi)).1
    have hc := complementary_weight hlt
    rw [← x_reflect hi] at hc
    calc _ ≤ _ := young hAi _ _
      _ = _ := by rw [← hc]; field_simp

  have hcontract := weighted_contraction (t := t) hprefix
    (fun z hz => by rw [ratio_eq hz]; exact div_nonneg (le_max_left _ _) (sq_nonneg _)) ratio_antitone

  have hcap : ∀ i ∈ Ico 1 m, t (x m i) / x m i ^ 3 * h i ^ 2 +
      min (x m i ^ 3) q * (h i ^ 2 / x m i ^ 3) ≤ q * (h i ^ 2 / x m i ^ 3) := fun i hi => by
    have hx := x_mem hi
    calc _ = (t (x m i) + min (x m i ^ 3) q) * (h i ^ 2 / x m i ^ 3) := by ring
      _ ≤ _ := mul_le_mul_of_nonneg_right (weight_bound hx.1.le hx.2)
          (div_nonneg (sq_nonneg _) (pow_nonneg hx.1.le 3))

  have hsum := sum_le_sum hyoung
  rw [← mul_sum, sum_add_distrib, sum_reflect m fun j => (1 + t (x m j) / x m j) * b j ^ 2] at hsum
  have hsplit : ∑ j ∈ Ico 1 m, (1 + t (x m j) / x m j) * b j ^ 2 =
      ∑ j ∈ Ico 1 m, b j ^ 2 + ∑ j ∈ Ico 1 m, t (x m j) / x m j * b j ^ 2 := by
    rw [← sum_add_distrib]; exact sum_congr rfl fun _ _ => by ring
  have htotal := sum_le_sum hcap
  rw [sum_add_distrib, ← mul_sum, q] at htotal
  rw [q] at hsum
  linarith

end

end NineQuartic
