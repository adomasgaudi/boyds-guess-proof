import GodelMonodromy.BoydClean.KFive.Unified.Convolution

namespace BoydClean.Twelve
open Finset Fifteen

theorem budgets {s t f g : ℝ} (hs : s ≤ 0.0675) (ht : 0 ≤ t)
    (hf : 0 ≤ f) (hg : 0 ≤ g)
    (h : f ≤ 1.25*s + 3*s*f)
    (h' : g ≤ 1.25*t + 3*(s*g+t*f)) :
    f ≤ 1.57*s ∧ g ≤ 1.97*t := by
  have hf' : f ≤ 1.57*s := by linarith only [hf,h,mul_le_mul_of_nonneg_right hs hf]
  have hb : f ≤ 0.106 := by linarith only [hs,hf']
  exact ⟨hf', by linarith only [ht,h',mul_le_mul_of_nonneg_right hs hg,
    mul_le_mul_of_nonneg_left hb ht]⟩

private theorem majorant (x y : ℝ) :
    1 + (2+x)^2 + (0.53+2*x+y)^2 ≤ 5.96 + 18.5*(1.15*x^2 + y^2/2) := by
  let a : ℝ := (3.06*8.25 + 2*0.53)/(16.275*8.25-4)
  let b : ℝ := (0.53*16.275 + 2*3.06)/(16.275*8.25-4)
  have h := sq_nonneg ((x-a) - (y-b))
  have hx := sq_nonneg (x-a)
  have hy := sq_nonneg (y-b)
  unfold a b at h
  unfold a at hx
  unfold b at hy
  nlinarith only [h, hx, hy]

/-- At the two distinguished indices we retain the actual logarithmic
errors. All other output terms are charged to the remaining energy t. -/
theorem test_cost {x y t e v σ : ℝ} (hσ : |σ| = 1)
    (ht : 0 ≤ t) (h : 1.15*x^2 + y^2/2 + t ≤ 0.0675)
    (he : |e-x| ≤ 0.49*t) (hv : |v-y| ≤ 0.03+1.03*t) :
    1 + (e+2*σ)^2 + (v+2*σ*e+0.5)^2 + 5.25*(1.97*t) ≤ 5.96 + 18.5*(1.15*x^2 + y^2/2 + t) := by
  have hx : |x| ≤ 0.243 := by nlinarith [sq_abs x, sq_nonneg y]
  have hy : |y| ≤ 0.368 := by nlinarith [sq_abs y, sq_nonneg x]
  have ht' : t ≤ 0.0675 := by nlinarith [sq_nonneg x, sq_nonneg y]
  have ea : |e| ≤ |x| + 0.49*t := by linarith [show |e| ≤ |e-x| + |x| by simpa using abs_add_le (e-x) x]
  have va : |v| ≤ |y| + 0.03+1.03*t := by
    linarith [show |v| ≤ |v-y| + |y| by simpa using abs_add_le (v-y) y]
  have h1 : |e+2*σ| ≤ 2+|x|+0.49*t := by
    have := abs_add_le e (2*σ)
    rw [abs_mul, hσ, abs_of_pos (by norm_num : (0 : ℝ) < 2)] at this
    linarith
  have h2 : |v+2*σ*e+0.5| ≤ 0.53+2*|x|+|y|+2.01*t := by
    have h₁ := abs_add_le (v+2*σ*e) (0.5 : ℝ)
    have h₂ := abs_add_le v (2*σ*e)
    rw [abs_mul, abs_mul, hσ, abs_of_pos (by norm_num : (0 : ℝ) < 2)] at h₂
    rw [abs_of_pos (by norm_num : (0 : ℝ) < 0.5)] at h₁
    linarith
  have p := pow_le_pow_left₀ (abs_nonneg _) h1 2
  have q := pow_le_pow_left₀ (abs_nonneg _) h2 2
  rw [sq_abs] at p q
  have r := majorant |x| |y|
  rw [sq_abs, sq_abs] at r
  nlinarith only [p,q,r,h,ht,mul_le_mul_of_nonneg_right hx ht,
    mul_le_mul_of_nonneg_right hy ht,mul_le_mul_of_nonneg_right ht' ht]

private theorem kernel_mass {m n : ℕ} (hm : m = 4)
    (hn : 1 ≤ n) (hu : n < 2*m) :
    ∑ j ∈ Ico 1 n, (j : ℝ)^3 * (↑(n-j) : ℝ) / (0.6 * m * (n : ℝ)^3) ≤ 1 := by
  rw [sum_Ico_eq_sum_range]
  subst m; norm_num at hu; interval_cases n <;>
    norm_num [sum_range_succ]

private theorem pair {i j k m : ℝ} (hi : 0 < i) (hj : 0 < j) (hk : 0 < k)
    (hm : 0 < m) (d x y : ℝ) :
    2*(m/i)*d*(j/i*x*y) ≤ j^3*k/(0.6*m*i^3)*(m/i*d^2) + 0.6*((m/j*x^2)*(m/k*y^2)) := by
  field_simp
  nlinarith only [sq_nonneg (5*j^2*k*d - 3*m*i^2*x*y)]

/-- A weighted convolution estimate for the terms of exp(log E) beyond
the linear term. The finite kernel mass is strictly below one up to 2m-1. -/
theorem step {m n : ℕ} (hm : m = 4) (hn : 1 ≤ n) (hu : n < 2*m)
    {a e : ℕ → ℝ}
    (h : e n - a n = ∑ j ∈ Ico 1 n, (j : ℝ) / n * a j * e (n-j)) :
    weight m e n ≤ 1.25 * weight m a n +
      3 * ∑ j ∈ Ico 1 n, weight m a j * weight m e (n-j) := by
  let d := e n - a n
  let w := (m : ℝ) / n
  have hw : 0 ≤ w := by unfold w; positivity
  have hp : 0 < (m : ℝ) := by exact_mod_cast (show 0 < m by omega)
  have hn' : 0 < (n : ℝ) := by exact_mod_cast (show 0 < n by omega)
  have hsum : 2*w*d*d ≤ 1*(w*d^2) +
      0.6 * ∑ j ∈ Ico 1 n, weight m a j * weight m e (n-j) := by
    refine le_trans ?_ (add_le_add (mul_le_mul_of_nonneg_right
      (kernel_mass hm hn hu) (mul_nonneg hw (sq_nonneg d))) le_rfl)
    conv_lhs => rhs; rw [show d = _ from h]
    rw [mul_sum, sum_mul, mul_sum, ← sum_add_distrib]
    apply sum_le_sum
    intro j hj
    have hj' : 0 < (j : ℝ) := by exact_mod_cast (show 0 < j from (mem_Ico.mp hj).1)
    have hk : 0 < (↑(n-j) : ℝ) := by exact_mod_cast Nat.sub_pos_of_lt (mem_Ico.mp hj).2
    exact pair hn' hj' hk hp d (a j) (e (n-j))
  change w * e n ^ 2 ≤ 1.25 * (w * a n ^ 2) + _
  have hs := mul_nonneg hw (sq_nonneg (a n - 4*d))
  have hd := mul_nonneg hw (sq_nonneg d)
  unfold d at hs hd hsum
  nlinarith only [hs, hd, hsum]

end BoydClean.Twelve

