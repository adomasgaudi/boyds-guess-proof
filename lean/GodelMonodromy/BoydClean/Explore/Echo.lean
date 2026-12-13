import GodelMonodromy.BoydClean.Schur.Contraction
import Mathlib.Analysis.SpecialFunctions.Log.Basic

namespace BoydClean.Explore

open PowerSeries Finset BoydClean

noncomputable section

def IsLogCoeffOf (g : ℝ⟦X⟧) (ℓ : ℕ → ℝ) : Prop :=
  ∀ n : ℕ, ((n : ℝ) + 1) * coeff (n + 1) g = ∑ i ∈ range (n + 1), ℓ (i + 1) * coeff (n - i) g

def AgreeBelow (m : ℕ) (g h : ℝ⟦X⟧) : Prop := ∀ j < m, coeff j g = coeff j h

def intToReal (A : ℤ⟦X⟧) : ℝ⟦X⟧ := PowerSeries.map (Int.castRingHom ℝ) A

def OrderAtLeast (m : ℕ) (A : ℤ⟦X⟧) : Prop := coeff 0 A = 1 ∧ ∀ j, 1 ≤ j → j < m → coeff j A = 0

def claim_logDerivCoeff_first_difference : Prop :=
  ∀ (g h : ℝ⟦X⟧) (ℓ ℓ' : ℕ → ℝ) (m : ℕ), IsLogCoeffOf g ℓ → IsLogCoeffOf h ℓ' →
    coeff 0 g ≠ 0 → 1 ≤ m → AgreeBelow m g h →
      (∀ n, 1 ≤ n → n < m → ℓ n = ℓ' n) ∧
        ℓ m - ℓ' m = (m : ℝ) * (coeff m g - coeff m h) / coeff 0 g

def claim_quantisation : Prop :=
  ∀ (A : ℤ⟦X⟧) (ℓ : ℕ → ℝ) (m : ℕ), IsLogCoeffOf (intToReal A) ℓ → OrderAtLeast m A → 1 ≤ m →
    ℓ m = (m : ℝ) * ((coeff m A : ℤ) : ℝ)

def claim_echo_coeff : Prop :=
  ∀ (A : ℤ⟦X⟧) (g : ℝ⟦X⟧) (m : ℕ), OrderAtLeast m A → 1 ≤ m →
    AgreeBelow m (intToReal A * g) g ∧
      coeff m (intToReal A * g) - coeff m g = ((coeff m A : ℤ) : ℝ) * coeff 0 g

def claim_echo_bound : Prop :=
  ∀ (A : ℤ⟦X⟧) (g : ℝ⟦X⟧) (m : ℕ), IsSchur g → IsSchur (intToReal A * g) →
    OrderAtLeast m A → 1 ≤ m →
      |((coeff m A : ℤ) : ℝ)| * coeff 0 g ≤ 2 * (1 - coeff 0 g ^ 2)

def claim_echo_bound_sinh : Prop :=
  ∀ x a : ℝ, |a| * Real.exp (-x) ≤ 2 * (1 - Real.exp (-x) ^ 2) → |a| ≤ 4 * Real.sinh x

def claim_lemma_S0_route : Prop :=
  claim_echo_coeff → claim_echo_bound

def claim_smyth_is_echo : Prop :=
  ∀ c : ℝ, 0 < c → (c ^ 3 + c ^ 2 ≤ 1 ↔ c ≤ (1 - c ^ 2) * (1 + c))

def claim_double_echo_beats_smyth : Prop :=
  ∀ c : ℝ, 0 < c → 2 * c ≤ 2 * (1 - c ^ 2) → c ^ 3 + c ^ 2 ≤ 1

def claim_echo_balance : Prop :=
  ∀ M : ℝ, 1 < M → ((M - 1 / M) * (1 + 1 / M) = 1 ↔ M ^ 3 = M + 1)

def phaseTriangle (θ κ x : ℝ) : Prop :=
  Real.log θ ≤ x ∧ x < 3 / 2 * Real.log θ * (1 - κ)

def claim_triangle_nonempty_iff : Prop :=
  ∀ θ : ℝ, 1 < θ → ∀ κ : ℝ, (∃ x, phaseTriangle θ κ x) ↔ κ < 1 / 3

def claim_triangle_apex : Prop :=
  ∀ θ : ℝ, 3 / 2 * Real.log θ * (1 - 1 / 3) = Real.log θ

end

end BoydClean.Explore
