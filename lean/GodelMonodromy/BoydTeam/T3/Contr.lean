import Mathlib.RingTheory.PowerSeries.Inverse
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Basic.Real.Basic
import Mathlib.Algebra.Order.BigOperators.Ring.Finset

/-!
# T3: Schur steps give truncated Toeplitz contractions; the coefficient bound (AI-only, unrefereed, 12 Dec 2026)

`Contr c n`: multiplication by the power series `c` does not increase `Σ_{i<n} (coeff i φ)²`
(the `n × n` lower-triangular Toeplitz matrix of `c` is a contraction).
* `contr_base`: `|c_0| ≤ 1 ⟹ Contr c 1`.
* `contr_mobius`: if `c (1 + γ z c₁) ≡ γ + z c₁ (mod z^n)`, `γ² ≤ 1` and `Contr c₁ (n-1)`, then `Contr c n`.
  Key identity: `(a + γ b)² - (γ a + b)² = (1 - γ²)(a² - b²)`.
* `coeff_bound` (BOYD-F Lemma 3): `Contr c (m+1)`, `m ≥ 1`, `c_0² < 1` ⟹ `|c_m| ≤ 1 - c_0²`.
-/

namespace BoydTeam.T3

open PowerSeries

/-- Multiplication by `c` is a contraction on the first `n` coefficients. -/
def Contr (c : ℝ⟦X⟧) (n : ℕ) : Prop :=
  ∀ φ : ℝ⟦X⟧, ∑ i ∈ Finset.range n, (coeff i (c * φ)) ^ 2 ≤ ∑ i ∈ Finset.range n, (coeff i φ) ^ 2

/-- Agreement of the first `n` coefficients. -/
def EqUpTo (A B : ℝ⟦X⟧) (n : ℕ) : Prop := ∀ i, i < n → coeff i A = coeff i B

theorem EqUpTo.mul_right {A B : ℝ⟦X⟧} {n : ℕ} (h : EqUpTo A B n) (w : ℝ⟦X⟧) : EqUpTo (A * w) (B * w) n := by
  intro i hi
  rw [coeff_mul, coeff_mul]
  apply Finset.sum_congr rfl
  intro p hp
  rw [Finset.mem_antidiagonal] at hp
  rw [h p.1 (by omega)]

theorem contr_base {c : ℝ⟦X⟧} (hc : (coeff 0 c) ^ 2 ≤ 1) : Contr c 1 := by
  intro φ
  rw [coeff_zero_eq_constantCoeff_apply] at hc
  simp only [Finset.sum_range_one, coeff_zero_eq_constantCoeff_apply, map_mul]
  rw [mul_pow]
  nlinarith [sq_nonneg (constantCoeff φ)]

theorem sum_shift_le {c₁ w : ℝ⟦X⟧} {n : ℕ} (h1 : Contr c₁ (n - 1)) :
    ∑ i ∈ Finset.range n, (coeff i (X * (c₁ * w))) ^ 2 ≤ ∑ i ∈ Finset.range n, (coeff i w) ^ 2 := by
  rcases Nat.eq_zero_or_pos n with rfl | hn
  · simp
  obtain ⟨k, rfl⟩ : ∃ k, n = k + 1 := ⟨n - 1, by omega⟩
  rw [Finset.sum_range_succ', Finset.sum_range_succ]
  simp only [coeff_succ_X_mul, coeff_zero_X_mul, ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true,
    zero_pow, add_zero]
  have := h1 w
  simp only [Nat.add_sub_cancel] at this
  nlinarith [sq_nonneg (coeff k w)]

/-- **Möbius step.**  `c (1 + γ z c₁) ≡ γ + z c₁ (mod z^n)`, `γ² ≤ 1`, `Contr c₁ (n-1)` ⟹ `Contr c n`. -/
theorem contr_mobius {c c₁ : ℝ⟦X⟧} {γ : ℝ} {n : ℕ} (hγ : γ ^ 2 ≤ 1) (h1 : Contr c₁ (n - 1))
    (hrel : EqUpTo (c * (1 + C γ * X * c₁)) (C γ + X * c₁) n) : Contr c n := by
  intro φ
  set v : ℝ⟦X⟧ := 1 + C γ * X * c₁ with hv
  have hv0 : constantCoeff v ≠ 0 := by simp [hv]
  set w : ℝ⟦X⟧ := v⁻¹ * φ with hw
  have hφ : φ = v * w := by rw [hw, ← mul_assoc, PowerSeries.mul_inv_cancel _ hv0, one_mul]
  have hcφ : EqUpTo (c * φ) ((C γ + X * c₁) * w) n := by
    rw [hφ, ← mul_assoc]; exact hrel.mul_right w
  have hl : ∑ i ∈ Finset.range n, (coeff i (c * φ)) ^ 2 =
      ∑ i ∈ Finset.range n, (γ * coeff i w + coeff i (X * (c₁ * w))) ^ 2 := by
    apply Finset.sum_congr rfl
    intro i hi
    rw [hcφ i (Finset.mem_range.mp hi), add_mul, map_add, mul_assoc, coeff_C_mul]
  have hr : ∑ i ∈ Finset.range n, (coeff i φ) ^ 2 =
      ∑ i ∈ Finset.range n, (coeff i w + γ * coeff i (X * (c₁ * w))) ^ 2 := by
    apply Finset.sum_congr rfl
    intro i _
    rw [hφ, hv, add_mul, one_mul, map_add, mul_assoc, mul_assoc, coeff_C_mul, ← mul_assoc]
  rw [hl, hr]
  have hsh := sum_shift_le (w := w) h1
  have key : ∀ i ∈ Finset.range n, (γ * coeff i w + coeff i (X * (c₁ * w))) ^ 2 =
      (coeff i w + γ * coeff i (X * (c₁ * w))) ^ 2
        - (1 - γ ^ 2) * ((coeff i w) ^ 2 - (coeff i (X * (c₁ * w))) ^ 2) := by
    intro i _; ring
  rw [Finset.sum_congr rfl key, Finset.sum_sub_distrib, ← Finset.mul_sum, Finset.sum_sub_distrib]
  have : 0 ≤ (1 - γ ^ 2) * (∑ i ∈ Finset.range n, (coeff i w) ^ 2 -
      ∑ i ∈ Finset.range n, (coeff i (X * (c₁ * w))) ^ 2) :=
    mul_nonneg (by linarith) (by linarith)
  linarith

theorem coeff_test (c : ℝ⟦X⟧) (m : ℕ) (t : ℝ) (i : ℕ) :
    coeff i (c * (1 + C t * X ^ m)) = coeff i c + t * (if m ≤ i then coeff (i - m) c else 0) := by
  rw [mul_add, mul_one, map_add, mul_comm (C t), ← mul_assoc, mul_comm c, mul_assoc, coeff_X_pow_mul',
    ]
  split_ifs with h
  · rw [mul_comm, coeff_C_mul]
  · ring

/-- **Coefficient bound (BOYD-F Lemma 3).**  If multiplication by `c` is a contraction on the first `m+1`
coefficients (`m ≥ 1`) and `c_0² < 1`, then `|c_m| ≤ 1 - c_0²`. -/
theorem coeff_bound {c : ℝ⟦X⟧} {m : ℕ} (hm : 1 ≤ m) (hc : Contr c (m + 1)) (h0 : (coeff 0 c) ^ 2 < 1) :
    |coeff m c| ≤ 1 - (coeff 0 c) ^ 2 := by
  set a := coeff 0 c
  set b := coeff m c
  have hs : 0 < 1 - a ^ 2 := by linarith
  have main : ∀ t : ℝ, a ^ 2 + (b + t * a) ^ 2 ≤ 1 + t ^ 2 := by
    intro t
    have h := hc (1 + C t * X ^ m)
    -- right side
    have hR : ∑ i ∈ Finset.range (m + 1), (coeff i (1 + C t * X ^ m : ℝ⟦X⟧)) ^ 2 = 1 + t ^ 2 := by
      have hco : ∀ i, (coeff i (1 + C t * X ^ m : ℝ⟦X⟧)) ^ 2 =
          (if i = 0 then 1 else 0) + (if i = m then t ^ 2 else 0) := by
        intro i
        rw [map_add, coeff_one, coeff_C_mul, coeff_X_pow]
        by_cases h0 : i = 0
        · subst h0; have : (0 : ℕ) ≠ m := by omega
          simp [this]
        · by_cases hi : i = m
          · subst hi; simp [h0]
          · simp [h0, hi]
      rw [Finset.sum_congr rfl (fun i _ => hco i), Finset.sum_add_distrib, Finset.sum_ite_eq',
        Finset.sum_ite_eq']
      simp [Finset.mem_range]
    -- left side
    have hL : a ^ 2 + (b + t * a) ^ 2 ≤
        ∑ i ∈ Finset.range (m + 1), (coeff i (c * (1 + C t * X ^ m))) ^ 2 := by
      have h0' : (coeff 0 (c * (1 + C t * X ^ m))) = a := by
        rw [coeff_test]; have : ¬ m ≤ 0 := by omega
        simp [this, a]
      have hm' : (coeff m (c * (1 + C t * X ^ m))) = b + t * a := by
        rw [coeff_test]; simp [b, a]
      have hsub : ({0, m} : Finset ℕ) ⊆ Finset.range (m + 1) := by
        intro i hi; simp at hi; simp; omega
      have := Finset.sum_le_sum_of_subset_of_nonneg hsub
        (f := fun i => (coeff i (c * (1 + C t * X ^ m))) ^ 2) (fun i _ _ => sq_nonneg _)
      rw [Finset.sum_pair (by omega), h0', hm'] at this
      exact this
    linarith
  have h := main (b * a / (1 - a ^ 2))
  have h2 : b ^ 2 ≤ (1 - a ^ 2) ^ 2 := by
    have e : b + b * a / (1 - a ^ 2) * a = b / (1 - a ^ 2) := by field_simp; ring
    rw [e] at h
    rw [div_pow, div_pow] at h
    have hs2 : 0 < (1 - a ^ 2) ^ 2 := by positivity
    rw [← sub_nonneg] at h ⊢
    have : 0 ≤ (1 + (b * a) ^ 2 / (1 - a ^ 2) ^ 2 - (a ^ 2 + b ^ 2 / (1 - a ^ 2) ^ 2)) * (1 - a ^ 2) := by
      positivity
    field_simp at this
    nlinarith
  exact abs_le.mpr (abs_le_of_sq_le_sq' h2 hs.le)

end BoydTeam.T3
