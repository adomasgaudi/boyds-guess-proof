import GodelMonodromy.BoydTeam.T2.SchurInterface

/-!
# T3: shared Schur parameters (AI-only, unrefereed, 12 Dec 2026)

`share`: if two depth-`N` truncated Schur chains have the same Taylor coefficients `c_0 .. c_(m-1)` (`m ≤ N`)
and `γ_j² ≠ 1` for `j + 1 < m` (true for the inside / outside Blaschke products, whose degrees are `≥ m`:
`Blaschke.toTrunc_abs_lt`), then they have the same parameters `γ_0 .. γ_(m-1)`.  This is the field `hshare` of
T2's `SchurReductionData` from `εP/P* = c_in/c_out = 1 + O(z^m)`.  Pure algebra: `γ_j` depends only on
`c_0 .. c_j`.
-/

namespace BoydTeam.T3

open BoydTeam.T2

/-- Coefficient `n` of `f_(j+1)` from the step: `(1 - γ_j²) f_(j+1),n = f_j,(n+1) + γ_j Σ_(i<n) f_j,(i+1) f_(j+1),(n-1-i)`. -/
theorem step_solved {N : ℕ} (D : SchurTrunc N) (j n : ℕ) (h : j + n + 1 ≤ N) :
    (1 - D.γ j ^ 2) * D.f (j + 1) n =
      D.f j (n + 1) + D.γ j * ∑ i ∈ Finset.range n, D.f j (i + 1) * D.f (j + 1) (n - (i + 1)) := by
  have hs := D.hstep j n h
  rw [Finset.sum_range_succ', D.hf0 j (by omega), Nat.sub_zero] at hs
  linear_combination -hs

theorem share_coeff {N m : ℕ} (hm : m ≤ N) (D D' : SchurTrunc N)
    (hg : ∀ j, j + 1 < m → D.γ j ^ 2 ≠ 1) (hc : ∀ n, n < m → D.f 0 n = D'.f 0 n) :
    ∀ j n, j + n < m → D.f j n = D'.f j n := by
  intro j
  induction j with
  | zero => intro n hn; exact hc n (by omega)
  | succ j ih =>
    intro n
    induction n using Nat.strong_induction_on with
    | _ n ihn =>
      intro hn
      have hγ : D.γ j = D'.γ j := by
        rw [← D.hf0 j (by omega), ← D'.hf0 j (by omega)]
        exact ih 0 (by omega)
      have e := step_solved D j n (by omega)
      have e' := step_solved D' j n (by omega)
      have hsum : ∑ i ∈ Finset.range n, D.f j (i + 1) * D.f (j + 1) (n - (i + 1)) =
          ∑ i ∈ Finset.range n, D'.f j (i + 1) * D'.f (j + 1) (n - (i + 1)) := by
        apply Finset.sum_congr rfl
        intro i hi
        rw [Finset.mem_range] at hi
        rw [ih (i + 1) (by omega), ihn (n - (i + 1)) (by omega) (by omega)]
      rw [ih (n + 1) (by omega), hsum] at e
      have hne : 1 - D.γ j ^ 2 ≠ 0 := by
        have := hg j (by omega)
        intro h; apply this; linarith
      rw [← hγ] at e'
      exact mul_left_cancel₀ hne (e.trans e'.symm)

/-- **Shared parameters.**  Equal Taylor coefficients below `z^m` give equal Schur parameters below `m`. -/
theorem share {N m : ℕ} (hm : m ≤ N) (D D' : SchurTrunc N)
    (hg : ∀ j, j + 1 < m → D.γ j ^ 2 ≠ 1) (hc : ∀ n, n < m → D.f 0 n = D'.f 0 n) :
    ∀ j, j < m → D.γ j = D'.γ j := by
  intro j hj
  rw [← D.hf0 j (by omega), ← D'.hf0 j (by omega)]
  exact share_coeff hm D D' hg hc j 0 (by omega)

end BoydTeam.T3

#print axioms BoydTeam.T3.share
