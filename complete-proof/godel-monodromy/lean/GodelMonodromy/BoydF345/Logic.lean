/-
Fork L1 (AI-written, 12 Dec 2026, unrefereed).  Algebraic and logical core of BOYD-F345.md, Theorem F(k) step 1
and Lemma S0 / the cap rule.  No analysis here: the Schur-function facts (Schur parameters in [-1,1], c_m affine
in γ_m) enter as explicit hypotheses; see SchurAlgebra*.lean for the affine formula itself (m ≤ 5).
-/
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Order.Interval.Finset.Nat
import Mathlib.Algebra.Order.Interval.Finset.SuccPred
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FieldSimp
import Mathlib.Analysis.Complex.Trigonometric

namespace BoydF345.Logic

open Finset

/-- **Integer series lemma.**  Let a be the integer coefficients of f = 1 + a₁ z + ... and S the coefficients of
z f'/f, i.e. n aₙ = ∑_{j=1}^{n} Sⱼ a_{n-j} (this is "log f = ∑ Sₙ zⁿ / n").  If S₁ = ... = S_{m-1} = 0 then
a₁ = ... = a_{m-1} = 0 and S_m = m a_m. -/
theorem first_nonzero (a : ℕ → ℤ) (S : ℕ → ℚ) (m : ℕ) (hm : 1 ≤ m) (ha0 : a 0 = 1)
    (hrec : ∀ n : ℕ, 1 ≤ n → (n : ℚ) * a n = ∑ j ∈ Icc 1 n, S j * a (n - j))
    (hz : ∀ j : ℕ, 1 ≤ j → j < m → S j = 0) :
    (∀ n : ℕ, 1 ≤ n → n < m → a n = 0) ∧ S m = (m : ℚ) * a m := by
  constructor
  · intro n hn hnm
    have h := hrec n hn
    have hsum : ∑ j ∈ Icc 1 n, S j * (a (n - j) : ℚ) = 0 := by
      apply sum_eq_zero
      intro j hj
      rw [mem_Icc] at hj
      rw [hz j hj.1 (by omega), zero_mul]
    rw [hsum] at h
    have hn0 : (n : ℚ) ≠ 0 := by exact_mod_cast (show n ≠ 0 by omega)
    have : (a n : ℚ) = 0 := by
      rcases mul_eq_zero.mp h with h1 | h1
      · exact absurd h1 hn0
      · exact h1
    exact_mod_cast this
  · have h := hrec m hm
    have key : ∑ j ∈ Icc 1 m, S j * (a (m - j) : ℚ) = S m * a (m - m) := by
      apply sum_eq_single_of_mem m (mem_Icc.mpr ⟨hm, le_refl m⟩)
      intro j hj hjm
      rw [mem_Icc] at hj
      rw [hz j hj.1 (by omega), zero_mul]
    rw [Nat.sub_self] at key
    rw [key, ha0] at h
    simp at h
    linarith

/-- Corollary: if moreover S_m ≠ 0 then |S_m| ≥ m. -/
theorem abs_first_nonzero_ge (a : ℕ → ℤ) (S : ℕ → ℚ) (m : ℕ) (hm : 1 ≤ m) (ha0 : a 0 = 1)
    (hrec : ∀ n : ℕ, 1 ≤ n → (n : ℚ) * a n = ∑ j ∈ Icc 1 n, S j * a (n - j))
    (hz : ∀ j : ℕ, 1 ≤ j → j < m → S j = 0) (hne : S m ≠ 0) : (m : ℚ) ≤ |S m| := by
  obtain ⟨-, h⟩ := first_nonzero a S m hm ha0 hrec hz
  have ham : a m ≠ 0 := by
    intro h0; apply hne; rw [h, h0]; simp
  have h1 : (1 : ℚ) ≤ |(a m : ℚ)| := by
    have : (1 : ℤ) ≤ |a m| := Int.one_le_abs ham
    exact_mod_cast this
  rw [h, abs_mul, abs_of_nonneg (by positivity : (0 : ℚ) ≤ m)]
  nlinarith [abs_nonneg (a m : ℚ)]

/-- **Final-check logic (one m).**  If |S_m| ≥ m, and for each sign the certified bound
sig·S_m ≤ F_sig + B_sig is strictly below m, we have a contradiction. -/
theorem final_check (Sm Fp Fm Bp Bm : ℝ) (m : ℝ) (hS : m ≤ |Sm|)
    (hp : Sm ≤ Fp + Bp) (hn : -Sm ≤ Fm + Bm) (cp : Fp + Bp < m) (cn : Fm + Bm < m) : False := by
  rcases le_or_gt 0 Sm with h | h
  · rw [abs_of_nonneg h] at hS; linarith
  · rw [abs_of_neg h] at hS; linarith

/-- **Lower coefficients equal ⇒ the m-th log-coefficients differ by m (c_m - c'_m)/c₀.**
Two series c, c' with the same c₀ = g0 ≠ 0, the same c₁..c_{m-1} and the same I₁..I_{m-1}, both satisfying
n cₙ = ∑_{j=1}^{n} Iⱼ c_{n-j} at n = m. -/
theorem log_coeff_diff (c c' I I' : ℕ → ℝ) (m : ℕ) (hm : 1 ≤ m) (g0 : ℝ)
    (h0 : c 0 = g0) (h0' : c' 0 = g0)
    (hc : ∀ j, j < m → c j = c' j) (hI : ∀ j, 1 ≤ j → j < m → I j = I' j)
    (hr : (m : ℝ) * c m = ∑ j ∈ Icc 1 m, I j * c (m - j))
    (hr' : (m : ℝ) * c' m = ∑ j ∈ Icc 1 m, I' j * c' (m - j)) :
    (m : ℝ) * (c m - c' m) = g0 * (I m - I' m) := by
  have split : ∀ (J : ℕ → ℝ) (d : ℕ → ℝ), ∑ j ∈ Icc 1 m, J j * d (m - j)
      = J m * d 0 + ∑ j ∈ Ico 1 m, J j * d (m - j) := by
    intro J d
    rw [← Finset.Ico_add_one_right_eq_Icc, sum_Ico_succ_top hm, Nat.sub_self]
    ring
  rw [split] at hr hr'
  have heq : ∑ j ∈ Ico 1 m, I j * c (m - j) = ∑ j ∈ Ico 1 m, I' j * c' (m - j) := by
    apply sum_congr rfl
    intro j hj
    rw [mem_Ico] at hj
    rw [hI j hj.1 hj.2, hc (m - j) (by omega)]
  rw [h0] at hr; rw [h0'] at hr'
  linear_combination hr - hr' + heq

/-- **Lemma S0, algebraic form.**  If c_m = A + R γ and c'_m = A + R γ' (same lower Schur data, R ≥ 0) and
m (c_m - c'_m) = g0 (I_m - I'_m) with g0 > 0, then |I_m - I'_m| / m = (R / g0) |γ - γ'|. -/
theorem lemma_S0 (A R γ γ' cm cm' Im Im' g0 : ℝ) (m : ℝ) (hm : 0 < m) (hg : 0 < g0) (hR : 0 ≤ R)
    (hc : cm = A + R * γ) (hc' : cm' = A + R * γ') (hl : m * (cm - cm') = g0 * (Im - Im')) :
    |Im - Im'| / m = R / g0 * |γ - γ'| := by
  have : Im - Im' = m * R / g0 * (γ - γ') := by
    field_simp; rw [hc, hc'] at hl; linear_combination -hl
  rw [this, abs_mul, abs_of_nonneg (by positivity : 0 ≤ m * R / g0)]
  field_simp

/-- **Cap rule.**  R = (1 - g0²) P' (1 - γ_{m-1}²), P' ≥ 0 the product over j ≤ m-2, |γ_{m-1}| ≤ 1,
γ, γ' ∈ [-1,1].  If 4 · ((1 - g0²)/(2 g0)) · P' < 1 then |I_m - I'_m| < m.  (In BOYD-F345: S_m = I_m - I'_m,
(1 - g0²)/(2 g0) = sinh x.) -/
theorem cap_rule (A γ γ' cm cm' Im Im' g0 P' γl : ℝ) (m : ℝ) (hm : 0 < m) (hg : 0 < g0) (hg1 : g0 ≤ 1)
    (hP : 0 ≤ P') (hγl : γl ^ 2 ≤ 1) (hγ : |γ| ≤ 1) (hγ' : |γ'| ≤ 1)
    (hc : cm = A + (1 - g0 ^ 2) * P' * (1 - γl ^ 2) * γ)
    (hc' : cm' = A + (1 - g0 ^ 2) * P' * (1 - γl ^ 2) * γ')
    (hl : m * (cm - cm') = g0 * (Im - Im'))
    (hcap : 4 * ((1 - g0 ^ 2) / (2 * g0)) * P' < 1) : |Im - Im'| < m := by
  have hR : 0 ≤ (1 - g0 ^ 2) * P' * (1 - γl ^ 2) := by
    have : 0 ≤ 1 - g0 ^ 2 := by nlinarith
    have : 0 ≤ 1 - γl ^ 2 := by linarith
    positivity
  have h := lemma_S0 A _ γ γ' cm cm' Im Im' g0 m hm hg hR hc hc' hl
  have hd : |γ - γ'| ≤ 2 := by
    calc |γ - γ'| ≤ |γ| + |γ'| := abs_sub _ _
      _ ≤ 2 := by linarith
  have hq : (1 - g0 ^ 2) * P' * (1 - γl ^ 2) / g0 * |γ - γ'| ≤ 4 * ((1 - g0 ^ 2) / (2 * g0)) * P' := by
    have h1 : 0 ≤ (1 - g0 ^ 2) * P' / g0 := by
      have : 0 ≤ 1 - g0 ^ 2 := by nlinarith
      positivity
    have h2 : 0 ≤ 1 - γl ^ 2 := by linarith
    have h3 : (1 - γl ^ 2) * |γ - γ'| ≤ 2 := by
      calc (1 - γl ^ 2) * |γ - γ'| ≤ 1 * 2 := by
            apply mul_le_mul (by nlinarith) hd (abs_nonneg _) (by norm_num)
        _ = 2 := by ring
    calc (1 - g0 ^ 2) * P' * (1 - γl ^ 2) / g0 * |γ - γ'|
        = (1 - g0 ^ 2) * P' / g0 * ((1 - γl ^ 2) * |γ - γ'|) := by ring
      _ ≤ (1 - g0 ^ 2) * P' / g0 * 2 := by apply mul_le_mul_of_nonneg_left h3 h1
      _ = 4 * ((1 - g0 ^ 2) / (2 * g0)) * P' := by field_simp; ring
  have : |Im - Im'| / m < 1 := by rw [h]; linarith
  rwa [div_lt_one hm] at this

/-- (1/g0 - g0)/2 = sinh x and (1/g0 + g0)/2 = cosh x for g0 = e^{-x}. -/
theorem S_K_of_exp (x : ℝ) :
    (1 / Real.exp (-x) - Real.exp (-x)) / 2 = Real.sinh x ∧
    (1 / Real.exp (-x) + Real.exp (-x)) / 2 = Real.cosh x := by
  rw [Real.sinh_eq, Real.cosh_eq, one_div, ← Real.exp_neg, neg_neg]
  exact ⟨rfl, by ring⟩

/-- **Interval step (S1).**  If I = C + Sl·γ with Sl ≥ 0 and |γ| ≤ 1 then sig·I ≤ sig·C + Sl for sig = ±1. -/
theorem interval_step (I C Sl γ sig : ℝ) (hI : I = C + Sl * γ) (hSl : 0 ≤ Sl) (hγ : |γ| ≤ 1)
    (hsig : sig = 1 ∨ sig = -1) : sig * I ≤ sig * C + Sl := by
  have h1 := neg_abs_le γ
  have h2 := le_abs_self γ
  rcases hsig with rfl | rfl
  · rw [hI]; nlinarith
  · rw [hI]; nlinarith

/-- **m = 2 closed forms used by pipe.py.**  With I₁ = 2Sγ₁, I₂ = -4SKγ₁² + 4S(1-γ₁²)γ₂ (SchurAlgebra3,
C₂ = -4SKγ₁²), S > 0, |γ₁|, |γ₂| ≤ 1:  I₂ ≤ 4S  and  -I₂ ≤ 4S + I₁²·(K-1)/S.
((K-1)/S = tanh(x/2) for K = cosh x, S = sinh x.  pipe.py then uses tanh(x/2) ≤ x/2, which is NOT proved here.) -/
theorem m2_closed_forms (S K γ1 γ2 I1 I2 : ℝ) (hS : 0 < S) (hK : 1 ≤ K) (h1 : γ1 ^ 2 ≤ 1) (h2 : |γ2| ≤ 1)
    (hI1 : I1 = 2 * S * γ1) (hI2 : I2 = -4 * S * K * γ1 ^ 2 + 4 * S * (1 - γ1 ^ 2) * γ2) :
    I2 ≤ 4 * S ∧ -I2 ≤ 4 * S + I1 ^ 2 * ((K - 1) / S) := by
  have a := neg_abs_le γ2
  have b := le_abs_self γ2
  have hw : 0 ≤ 1 - γ1 ^ 2 := by linarith
  have hg : 0 ≤ γ1 ^ 2 := sq_nonneg γ1
  have e : I1 ^ 2 * ((K - 1) / S) = 4 * S * γ1 ^ 2 * (K - 1) := by
    rw [hI1]; field_simp; ring
  constructor
  · rw [hI2]
    have : 4 * S * (1 - γ1 ^ 2) * γ2 ≤ 4 * S * (1 - γ1 ^ 2) := by
      have := mul_le_mul_of_nonneg_left (show γ2 ≤ 1 by linarith) (by positivity : 0 ≤ 4 * S * (1 - γ1 ^ 2))
      linarith
    nlinarith [mul_nonneg (mul_nonneg hS.le (by linarith : (0:ℝ) ≤ K)) hg]
  · rw [e, hI2]
    have : -(4 * S * (1 - γ1 ^ 2) * γ2) ≤ 4 * S * (1 - γ1 ^ 2) := by
      have := mul_le_mul_of_nonneg_left (show -γ2 ≤ 1 by linarith) (by positivity : 0 ≤ 4 * S * (1 - γ1 ^ 2))
      linarith
    nlinarith

end BoydF345.Logic
