import GodelMonodromy.BoydClean.Schur.SchurCohnConverse

namespace BoydClean

open Polynomial

noncomputable section

def paramFraction (γ : ℕ → ℝ) (s : ℝ) : ℕ → ℝ[X] × ℝ[X]
  | 0 => (C s, 1)
  | n + 1 =>
    (C (γ 0) * (paramFraction (fun i => γ (i + 1)) s n).2 +
        X * (paramFraction (fun i => γ (i + 1)) s n).1,
      (paramFraction (fun i => γ (i + 1)) s n).2 +
        C (γ 0) * X * (paramFraction (fun i => γ (i + 1)) s n).1)

def paramNumerator (γ : ℕ → ℝ) (s : ℝ) (n : ℕ) : ℝ[X] := (paramFraction γ s n).1

theorem natDegree_paramFraction_le (s : ℝ) : ∀ (n : ℕ) (γ : ℕ → ℝ),
    (paramFraction γ s n).1.natDegree ≤ n ∧ (paramFraction γ s n).2.natDegree ≤ n
  | 0, γ => by simp [paramFraction]
  | n + 1, γ => by
    obtain ⟨h1, h2⟩ := natDegree_paramFraction_le s n (fun i => γ (i + 1))
    have hX : ∀ p : ℝ[X], p.natDegree ≤ n → (X * p).natDegree ≤ n + 1 := fun p hp =>
      natDegree_mul_le.trans (by have := natDegree_X_le (R := ℝ); omega)
    have hC : ∀ p : ℝ[X], p.natDegree ≤ n + 1 → (C (γ 0) * p).natDegree ≤ n + 1 := fun p hp =>
      (natDegree_C_mul_le _ _).trans hp
    simp only [paramFraction]
    refine ⟨(natDegree_add_le _ _).trans (max_le (hC _ (by omega)) (hX _ h1)),
      (natDegree_add_le _ _).trans (max_le (by omega) ?_)⟩
    rw [mul_assoc]
    exact hC _ (hX _ h1)

theorem natDegree_paramNumerator_le (γ : ℕ → ℝ) (s : ℝ) (n : ℕ) :
    (paramNumerator γ s n).natDegree ≤ n :=
  (natDegree_paramFraction_le s n γ).1

theorem paramFraction_congr (s : ℝ) : ∀ (n : ℕ) {γ γ' : ℕ → ℝ}, (∀ i < n, γ i = γ' i) →
    paramFraction γ s n = paramFraction γ' s n
  | 0, _, _, _ => rfl
  | n + 1, γ, γ', h => by
    have ih := paramFraction_congr s n (γ := fun i => γ (i + 1)) (γ' := fun i => γ' (i + 1))
      (fun i hi => h (i + 1) (by omega))
    simp only [paramFraction, ih, h 0 (by omega)]

theorem paramFraction_schurCohnParams {σ : ℝ} (hσ : σ = 1 ∨ σ = -1) : ∀ (n : ℕ) (u : ℝ[X]),
    RootsInDisc u → u.natDegree = n → ∃ c : ℝ, c ≠ 0 ∧
      paramFraction (fun j => σ * schurCohnParam (schurCohnSeq u j)) σ n =
        (C c * u, C (σ * c) * u.reverse)
  | 0, u, hu, hn => by
    have hu0 := hu.ne_zero
    obtain ⟨a, rfl⟩ : ∃ a, u = C a := ⟨u.coeff 0, eq_C_of_natDegree_eq_zero hn⟩
    have ha : a ≠ 0 := fun h => hu0 (by rw [h, C_0])
    have hσ2 : σ * σ = 1 := by rcases hσ with h | h <;> rw [h] <;> norm_num
    refine ⟨σ / a, div_ne_zero (by rcases hσ with h | h <;> rw [h] <;> norm_num) ha, ?_⟩
    simp only [paramFraction, reverse_C, ← C_mul, Prod.mk.injEq]
    refine ⟨by rw [div_mul_cancel₀ _ ha], ?_⟩
    rw [show σ * (σ / a) * a = σ * σ by field_simp, hσ2, C_1]
  | n + 1, u, hu, hn => by
    have hn1 : 1 ≤ u.natDegree := by omega
    have hγ := abs_schurCohnParam_lt hu hn1
    have hσ2 : C σ * C σ = (1 : ℝ[X]) := by
      rw [← C_mul]; rcases hσ with h | h <;> rw [h] <;> norm_num
    obtain ⟨c1, hc1, h1⟩ := paramFraction_schurCohnParams hσ n (schurCohnStep u)
      (rootsInDisc_schurCohnStep hu hn1) (by rw [natDegree_schurCohnStep hu hn1, hn]; rfl)
    have hshift : (fun i => σ * schurCohnParam (schurCohnSeq u (i + 1))) =
        fun j => σ * schurCohnParam (schurCohnSeq (schurCohnStep u) j) :=
      funext fun j => by rw [schurCohnSeq_schurCohnStep]
    have hrel := mul_one_sub_sq_schurCohnParam hu.ne_zero hγ hn1
    have hX := X_mul_schurCohnStep u hu.ne_zero
    have hR := reverse_schurCohnStep hu hn1
    have hg1 : 1 - schurCohnParam u ^ 2 ≠ 0 := by
      have : schurCohnParam u ^ 2 < 1 := by
        rw [← sq_abs]; nlinarith [abs_nonneg (schurCohnParam u)]
      linarith
    refine ⟨c1 * (1 - schurCohnParam u ^ 2), mul_ne_zero hc1 hg1, ?_⟩
    simp only [paramFraction, hshift, h1]
    simp only [schurCohnSeq, Prod.mk.injEq, C_mul, C_sub, C_1, C_pow] at hrel ⊢
    constructor
    · linear_combination (-C c1) * hrel +
        (C (schurCohnParam u) * C c1 * (schurCohnStep u).reverse) * hσ2
    · rw [hR]
      linear_combination (C σ * C (schurCohnParam u) * C c1) * hX

end

end BoydClean
