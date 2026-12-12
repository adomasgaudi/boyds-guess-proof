import Mathlib.Algebra.Polynomial.Roots
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

namespace BoydF345A.S0Index

open Finset Polynomial

theorem prod_one_sub_sq_mem (m : ℕ) (γ : ℕ → ℝ) (hγ : ∀ j, |γ j| ≤ 1) :
    0 ≤ ∏ j ∈ Finset.Ico 1 m, (1 - γ j ^ 2) ∧ ∏ j ∈ Finset.Ico 1 m, (1 - γ j ^ 2) ≤ 1 := by
  have h0 : ∀ j, 0 ≤ 1 - γ j ^ 2 := fun j => by
    have := sq_abs (γ j); have h := hγ j; nlinarith [abs_nonneg (γ j)]
  have h1 : ∀ j, 1 - γ j ^ 2 ≤ 1 := fun j => by nlinarith [sq_nonneg (γ j)]
  exact ⟨prod_nonneg (fun j _ => h0 j), prod_le_one₀ (fun j _ => h0 j) (fun j _ => h1 j)⟩

theorem lemma_S0 (m : ℕ) (x C Im Im' γm γm' Sm : ℝ) (γ : ℕ → ℝ) (hx : 0 ≤ x) (hγ : ∀ j, |γ j| ≤ 1)
    (hγm : |γm| ≤ 1) (hγm' : |γm'| ≤ 1)
    (hI : Im = C + 2 * m * Real.sinh x * (∏ j ∈ Finset.Ico 1 m, (1 - γ j ^ 2)) * γm)
    (hI' : Im' = C + 2 * m * Real.sinh x * (∏ j ∈ Finset.Ico 1 m, (1 - γ j ^ 2)) * γm')
    (hS : Sm = Im - Im') :
    |Sm| ≤ 4 * m * Real.sinh x * (∏ j ∈ Finset.Ico 1 m, (1 - γ j ^ 2)) ∧ |Sm| ≤ 4 * m * Real.sinh x := by
  obtain ⟨hP0, hP1⟩ := prod_one_sub_sq_mem m γ hγ
  set P := ∏ j ∈ Finset.Ico 1 m, (1 - γ j ^ 2)
  have hsh : 0 ≤ Real.sinh x := Real.sinh_nonneg_iff.mpr hx
  have hm : (0 : ℝ) ≤ m := Nat.cast_nonneg m
  have hA : 0 ≤ 2 * m * Real.sinh x * P := by positivity
  have hdiff : Sm = 2 * m * Real.sinh x * P * (γm - γm') := by rw [hS, hI, hI']; ring
  have hg : |γm - γm'| ≤ 2 := by
    calc |γm - γm'| ≤ |γm| + |γm'| := abs_sub _ _
      _ ≤ 2 := by linarith
  have h1 : |Sm| ≤ 4 * m * Real.sinh x * P := by
    rw [hdiff, abs_mul, abs_of_nonneg hA]
    nlinarith
  refine ⟨h1, le_trans h1 ?_⟩
  have : 0 ≤ 4 * (m : ℝ) * Real.sinh x := by positivity
  nlinarith

theorem two_m_le (d m : ℕ) (q : ℕ → ℤ) (ε : ℤ) (hε : ε = 1 ∨ ε = -1)
    (hsym : ∀ j ≤ d, q (d - j) = -ε * q j) (hvan : ∀ j < m, q j = 0)
    (hq : ∃ j ≤ d, q j ≠ 0) : 2 * m ≤ d := by
  by_contra h
  push Not at h
  obtain ⟨j, hj, hqj⟩ := hq
  apply hqj
  by_cases hjm : j < m
  · exact hvan j hjm
  · have h1 : d - j < m := by omega
    have h2 := hsym (d - j) (by omega)
    rw [show d - (d - j) = j by omega, hvan (d - j) h1, mul_zero] at h2
    exact h2

noncomputable def E (d m : ℕ) (q : ℕ → ℤ) : ℂ[X] :=
  ∑ i ∈ range (d - 2 * m + 1), C ((q (i + m) : ℂ)) * X ^ i

theorem E_natDegree_le (d m : ℕ) (q : ℕ → ℤ) : (E d m q).natDegree ≤ d - 2 * m := by
  unfold E
  apply natDegree_sum_le_of_forall_le
  intro i hi
  rw [mem_range] at hi
  calc (C ((q (i + m) : ℂ)) * X ^ i).natDegree ≤ i := natDegree_C_mul_X_pow_le _ _
    _ ≤ d - 2 * m := by omega

theorem E_coeff (d m : ℕ) (q : ℕ → ℤ) (i : ℕ) (hi : i ≤ d - 2 * m) :
    (E d m q).coeff i = (q (i + m) : ℂ) := by
  unfold E
  rw [finsetSum_coeff]
  rw [Finset.sum_eq_single i]
  · simp
  · intro b _ hb; simp [coeff_C_mul, coeff_X_pow, Ne.symm hb]
  · intro h; exact absurd (mem_range.mpr (by omega)) h

theorem Q_eq (d m : ℕ) (q : ℕ → ℤ) (hm : 2 * m ≤ d) (hvan : ∀ j < m, q j = 0)
    (hhi : ∀ j ≤ d, d - m < j → q j = 0) (z : ℂ) :
    ∑ j ∈ range (d + 1), (q j : ℂ) * z ^ j = z ^ m * (E d m q).eval z := by
  unfold E
  rw [eval_finsetSum, mul_sum]
  simp only [eval_mul, eval_C, eval_pow, eval_X]

  have hsplit : ∑ j ∈ range (d + 1), (q j : ℂ) * z ^ j
      = ∑ i ∈ range (d - 2 * m + 1), (q (i + m) : ℂ) * z ^ (i + m) := by
    rw [show d + 1 = m + (d - 2 * m + 1) + (d - m - (d - 2 * m) - m + (d - (d - m))) by omega]
    rw [sum_range_add, sum_range_add]
    have hA : ∑ x ∈ range m, (q x : ℂ) * z ^ x = 0 := by
      apply sum_eq_zero; intro x hx; rw [mem_range] at hx; simp [hvan x hx]
    have hC : ∑ x ∈ range (d - m - (d - 2 * m) - m + (d - (d - m))),
        (q (m + (d - 2 * m + 1) + x) : ℂ) * z ^ (m + (d - 2 * m + 1) + x) = 0 := by
      apply sum_eq_zero; intro x hx; rw [mem_range] at hx
      rw [hhi _ (by omega) (by omega)]; simp
    rw [hA, hC, zero_add, add_zero]
    apply sum_congr rfl; intro x _; rw [add_comm m x]
  rw [hsplit]
  apply sum_congr rfl; intro i _; rw [pow_add]; ring

theorem index_lemma (d k m : ℕ) (hk : k ≤ d) (q : ℕ → ℤ) (ε : ℤ) (hε : ε = 1 ∨ ε = -1)
    (hsym : ∀ j ≤ d, q (d - j) = -ε * q j) (hvan : ∀ j < m, q j = 0)
    (hq : ∃ j ≤ d, q j ≠ 0)
    (T : Finset ℂ) (hT : ((d : ℤ) - 2 * k).natAbs ≤ T.card)
    (hroot : ∀ z ∈ T, z ≠ 0 ∧ ∑ j ∈ range (d + 1), (q j : ℂ) * z ^ j = 0) :
    m ≤ k ∧ m ≤ d - k := by
  have hm := two_m_le d m q ε hε hsym hvan hq
  have hhi : ∀ j ≤ d, d - m < j → q j = 0 := by
    intro j hj hjm
    have h2 := hsym (d - j) (by omega)
    rw [show d - (d - j) = j by omega, hvan (d - j) (by omega), mul_zero] at h2
    exact h2

  obtain ⟨j, hj, hqj⟩ := hq
  have hjm : m ≤ j := by by_contra h; exact hqj (hvan j (by omega))
  have hjd : j ≤ d - m := by by_contra h; exact hqj (hhi j hj (by omega))
  have hE0 : E d m q ≠ 0 := by
    intro h0
    have := E_coeff d m q (j - m) (by omega)
    rw [h0, coeff_zero, show j - m + m = j by omega] at this
    exact hqj (by exact_mod_cast this.symm)

  have hsub : T ⊆ (E d m q).roots.toFinset := by
    intro z hz
    obtain ⟨hz0, hzr⟩ := hroot z hz
    rw [Q_eq d m q hm hvan hhi z] at hzr
    have hzm : z ^ m ≠ 0 := pow_ne_zero m hz0
    have hev : (E d m q).eval z = 0 := by
      rcases mul_eq_zero.mp hzr with h | h
      · exact absurd h hzm
      · exact h
    rw [Multiset.mem_toFinset, mem_roots hE0]
    exact hev
  have hcard : T.card ≤ d - 2 * m := by
    calc T.card ≤ (E d m q).roots.toFinset.card := card_le_card hsub
      _ ≤ Multiset.card (E d m q).roots := Multiset.toFinset_card_le _
      _ ≤ (E d m q).natDegree := card_roots' _
      _ ≤ d - 2 * m := E_natDegree_le d m q
  have habs : ((d : ℤ) - 2 * k).natAbs ≤ d - 2 * m := le_trans hT hcard
  omega

end BoydF345A.S0Index

#print axioms BoydF345A.S0Index.lemma_S0
#print axioms BoydF345A.S0Index.index_lemma
