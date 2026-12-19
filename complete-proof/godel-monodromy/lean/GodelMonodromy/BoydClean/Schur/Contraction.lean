import Mathlib.RingTheory.PowerSeries.Inverse
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

namespace BoydClean

open PowerSeries Finset

noncomputable section

def IsSchur (g : ℝ⟦X⟧) : Prop :=
  ∀ (N : ℕ) (p : ℝ⟦X⟧), ∑ j ∈ range N, (coeff j (g * p)) ^ 2 ≤ ∑ j ∈ range N, (coeff j p) ^ 2

theorem IsSchur.mul {g h : ℝ⟦X⟧} (hg : IsSchur g) (hh : IsSchur h) : IsSchur (g * h) := by
  intro N p
  rw [mul_assoc]
  exact (hg N (h * p)).trans (hh N p)

theorem isSchur_C {κ : ℝ} (hκ : |κ| ≤ 1) : IsSchur (C κ) := by
  intro N p
  apply sum_le_sum
  intro j _
  rw [coeff_C_mul, mul_pow]
  have h1 : κ ^ 2 ≤ 1 := by
    rw [← sq_abs]; nlinarith [abs_nonneg κ]
  nlinarith [sq_nonneg (coeff j p)]

theorem isSchur_one : IsSchur 1 := by
  simpa using isSchur_C (κ := 1) (by simp)

theorem isSchur_zero : IsSchur 0 := by
  simpa using isSchur_C (κ := 0) (by simp)

theorem IsSchur.neg {g : ℝ⟦X⟧} (hg : IsSchur g) : IsSchur (-g) := by
  intro N p
  have := hg N p
  simpa [neg_mul, map_neg, neg_sq] using this

theorem IsSchur.X_mul {g : ℝ⟦X⟧} (hg : IsSchur g) : IsSchur (X * g) := by
  intro N p
  rcases N with _ | M
  · simp
  · rw [sum_range_succ', mul_assoc, coeff_zero_X_mul]
    simp only [coeff_succ_X_mul]
    have h1 := hg M p
    have h2 : ∑ j ∈ range M, (coeff j p) ^ 2 ≤ ∑ j ∈ range (M + 1), (coeff j p) ^ 2 := by
      rw [sum_range_succ]; nlinarith [sq_nonneg (coeff M p)]
    nlinarith

private theorem IsSchur.restrict {g : ℝ⟦X⟧} (hg : IsSchur g) (S : Finset ℕ) (N : ℕ)
    (hS : S ⊆ range N) (p : ℝ⟦X⟧) (hp : ∀ j ∈ range N, j ∉ S → coeff j p = 0) :
    ∑ j ∈ S, (coeff j (g * p)) ^ 2 ≤ ∑ j ∈ S, (coeff j p) ^ 2 := by
  calc ∑ j ∈ S, (coeff j (g * p)) ^ 2 ≤ ∑ j ∈ range N, (coeff j (g * p)) ^ 2 :=
        sum_le_sum_of_subset_of_nonneg hS (fun _ _ _ => sq_nonneg _)
    _ ≤ ∑ j ∈ range N, (coeff j p) ^ 2 := hg N p
    _ = ∑ j ∈ S, (coeff j p) ^ 2 := by
        symm
        apply sum_subset hS
        intro j hj hjS
        rw [hp j hj hjS]
        ring

private theorem IsSchur.two_point {g : ℝ⟦X⟧} (hg : IsSchur g) {n : ℕ} (hn : 1 ≤ n) (x₀ x₁ : ℝ) :
    (coeff 0 g * x₀) ^ 2 + (coeff n g * x₀ + coeff 0 g * x₁) ^ 2 ≤ x₀ ^ 2 + x₁ ^ 2 := by
  set p : ℝ⟦X⟧ := C x₀ + C x₁ * X ^ n with hp
  have hcp : ∀ j, coeff j p = (if j = 0 then x₀ else 0) + (if j = n then x₁ else 0) := by
    intro j
    rw [hp, map_add, coeff_C, coeff_C_mul_X_pow]
  have hcgp : ∀ j, coeff j (g * p) =
      x₀ * coeff j g + (if n ≤ j then x₁ * coeff (j - n) g else 0) := by
    intro j
    rw [hp, mul_add, map_add, mul_comm g (C x₀), coeff_C_mul,
      show g * (C x₁ * X ^ n) = C x₁ * (g * X ^ n) by ring, coeff_C_mul, coeff_mul_X_pow']
    split_ifs <;> ring
  have h0n : (0 : ℕ) ≠ n := by omega
  have h := hg.restrict {0, n} (n + 1)
    (by intro j hj; simp only [mem_insert, mem_singleton] at hj; simp only [mem_range]; omega) p
    (by
      intro j _ hj
      simp only [mem_insert, mem_singleton, not_or] at hj
      simp [hcp, hj.1, hj.2])
  rw [sum_pair h0n, sum_pair h0n, hcgp, hcgp, hcp, hcp] at h
  simp only [show ¬ n ≤ 0 by omega, le_refl, Nat.sub_self, h0n, h0n.symm, ↓reduceIte] at h
  nlinarith [h]

private theorem IsSchur.coeff_bounds {g : ℝ⟦X⟧} (hg : IsSchur g) {n : ℕ} (hn : 1 ≤ n) :
    (coeff 0 g) ^ 2 ≤ 1 ∧ |coeff n g| ≤ 1 - (coeff 0 g) ^ 2 := by
  set c := coeff 0 g
  set b := coeff n g
  have H : ∀ x₀ x₁ : ℝ, (c * x₀) ^ 2 + (b * x₀ + c * x₁) ^ 2 ≤ x₀ ^ 2 + x₁ ^ 2 :=
    hg.two_point hn
  have hc1 : c ^ 2 ≤ 1 := by nlinarith [H 1 0, sq_nonneg b]
  refine ⟨hc1, ?_⟩
  have hsq : b ^ 2 ≤ (1 - c ^ 2) ^ 2 := by
    rcases lt_or_eq_of_le hc1 with hlt | heq
    · have := H (1 - c ^ 2) (c * b)
      have h2 : b ^ 2 * (1 - c ^ 2) ≤ (1 - c ^ 2) ^ 3 := by nlinarith
      nlinarith
    · have := H 1 (c * b)
      nlinarith [sq_nonneg b]
  exact abs_le.mpr ⟨(abs_le_of_sq_le_sq' hsq (by linarith)).1,
    (abs_le_of_sq_le_sq' hsq (by linarith)).2⟩

theorem IsSchur.sq_coeff_zero_le_one {g : ℝ⟦X⟧} (hg : IsSchur g) : (coeff 0 g) ^ 2 ≤ 1 :=
  (hg.coeff_bounds (n := 1) le_rfl).1

theorem IsSchur.abs_coeff_zero_le_one {g : ℝ⟦X⟧} (hg : IsSchur g) : |coeff 0 g| ≤ 1 := by
  have h := hg.sq_coeff_zero_le_one
  rw [← sq_abs] at h
  nlinarith [abs_nonneg (coeff 0 g)]

theorem IsSchur.abs_coeff_le_one_sub_sq {g : ℝ⟦X⟧} (hg : IsSchur g) {n : ℕ} (hn : 1 ≤ n) :
    |coeff n g| ≤ 1 - (coeff 0 g) ^ 2 :=
  (hg.coeff_bounds hn).2

end

end BoydClean
