import GodelMonodromy.BoydClean.Schur.Algorithm
import Mathlib.LinearAlgebra.Matrix.Rank

namespace BoydClean.Explore

open PowerSeries Finset BoydClean

noncomputable section

def toeplitzLower (g : ℝ⟦X⟧) (N : ℕ) : Matrix (Fin N) (Fin N) ℝ :=
  fun i j => if j.val ≤ i.val then coeff (i.val - j.val) g else 0

def pickMatrix (g : ℝ⟦X⟧) (N : ℕ) : Matrix (Fin N) (Fin N) ℝ :=
  1 - toeplitzLower g N * (toeplitzLower g N).transpose

def HasSchurParams (g : ℝ⟦X⟧) (n : ℕ) : Prop :=
  (∀ j < n, schurParam g j ^ 2 < 1) ∧ schurParam g n ^ 2 = 1

def claim_pick_rank_eq_params : Prop :=
  ∀ (g : ℝ⟦X⟧) (n N : ℕ), IsSchur g → HasSchurParams g n → n ≤ N → (pickMatrix g N).rank = n

def claim_pick_rank_full : Prop :=
  ∀ (g : ℝ⟦X⟧) (N : ℕ), IsSchur g → (∀ j < N, schurParam g j ^ 2 < 1) → (pickMatrix g N).rank = N

def claim_pick_local : Prop :=
  ∀ (g h : ℝ⟦X⟧) (N : ℕ), (∀ j < N, coeff j g = coeff j h) → pickMatrix g N = pickMatrix h N

def claim_index_bound_by_rank : Prop :=
  ∀ (g h : ℝ⟦X⟧) (k n m : ℕ), IsSchur g → IsSchur h → HasSchurParams g k → HasSchurParams h n →
    (∀ j < m, coeff j g = coeff j h) → k < m → k < n → False

def claim_rank_route : Prop :=
  claim_pick_rank_eq_params → claim_pick_rank_full → claim_pick_local → claim_index_bound_by_rank

end

end BoydClean.Explore
