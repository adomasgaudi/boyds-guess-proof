import Mathlib
import GodelMonodromy.BoydTeam.T2.SchurInterface
import GodelMonodromy.BoydTeam.T4.InOut

/-!
# T4: algebra of truncated Schur chains (AI-only, unrefereed)

Lean team member T4, 12-13 Dec 2026.  New file; edits nothing.  Generic facts about T2's `SchurTrunc N`:

* `SchurTrunc.neg`: the chain of `-c` (all `γ_j`, `f_j` negated, same `I`);
* `SchurTrunc.withI`: replace the log-coefficients `I` by any `I'` satisfying the log recursion;
* `coeff_agree`: two series with the same constant term and the same log-coefficients `I_1..I_{m-1}` agree below
  `z^m`;
* `SchurTrunc.share`: two depth-`N` chains whose `f_0` agree in degrees `< m` (`m ≤ N`) and whose parameters
  satisfy `|γ_j| < 1` (`j < m - 1`) have the same `γ_0, …, γ_{m-1}` (the Schur algorithm is determined by the
  Taylor coefficients).
-/

namespace BoydTeam.T4

open BoydTeam.T2

noncomputable section

/-- The chain of `-c`. -/
def SchurTrunc.neg {N : ℕ} (D : SchurTrunc N) : SchurTrunc N where
  γ := fun j => -D.γ j
  f := fun j n => -D.f j n
  I := D.I
  hf0 := fun j hj => by rw [D.hf0 j hj]
  hstep := fun j n h => by
    have := D.hstep j n h
    simp only [neg_mul_neg]
    linear_combination -this
  hlog := fun n h => by
    have := D.hlog n h
    simp only [mul_neg, Finset.sum_neg_distrib]
    linear_combination -this

/-- Replace the log-coefficients. -/
def SchurTrunc.withI {N : ℕ} (D : SchurTrunc N) (I' : ℕ → ℝ)
    (h : ∀ n, n + 1 ≤ N → ((n : ℝ) + 1) * D.f 0 (n + 1) = ∑ i ∈ Finset.range (n + 1), I' (i + 1) * D.f 0 (n - i)) :
    SchurTrunc N where
  γ := D.γ
  f := D.f
  I := I'
  hf0 := D.hf0
  hstep := D.hstep
  hlog := h

/-- Two sequences with the same `c_0` and the same `I_1..I_{m-1}` in the log recursion agree below `m`. -/
theorem coeff_agree (c c' I I' : ℕ → ℝ) (m : ℕ) (h0 : c 0 = c' 0)
    (hc : ∀ n, n + 1 < m → ((n : ℝ) + 1) * c (n + 1) = ∑ i ∈ Finset.range (n + 1), I (i + 1) * c (n - i))
    (hc' : ∀ n, n + 1 < m → ((n : ℝ) + 1) * c' (n + 1) = ∑ i ∈ Finset.range (n + 1), I' (i + 1) * c' (n - i))
    (hI : ∀ n, 1 ≤ n → n < m → I n = I' n) : ∀ n, n < m → c n = c' n := by
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    intro hn
    rcases n with _ | n
    · exact h0
    · have e1 := hc n hn
      have e2 := hc' n hn
      have hs : ∑ i ∈ Finset.range (n + 1), I (i + 1) * c (n - i)
          = ∑ i ∈ Finset.range (n + 1), I' (i + 1) * c' (n - i) := by
        apply Finset.sum_congr rfl
        intro i hi
        rw [Finset.mem_range] at hi
        rw [hI (i + 1) (by omega) (by omega), ih (n - i) (by omega) (by omega)]
      have hpos : ((n : ℝ) + 1) ≠ 0 := by positivity
      rw [hs, ← e2] at e1
      exact mul_left_cancel₀ hpos e1

/-- One level of the uniqueness: if `f_j` agree up to degree `n + 1` and `|γ_j| ≠ 1`, then `f_{j+1}` agree up to
degree `n`. -/
theorem SchurTrunc.step_agree {N : ℕ} (D E : SchurTrunc N) (j : ℕ) (hjN : j + 1 ≤ N)
    (hγ : D.γ j ^ 2 ≠ 1) (s : ℕ) (hs : j + s + 1 ≤ N)
    (hf : ∀ n, n ≤ s + 1 → D.f j n = E.f j n) : ∀ n, n ≤ s → D.f (j + 1) n = E.f (j + 1) n := by
  have hg : D.γ j = E.γ j := by
    rw [← D.hf0 j (by omega), ← E.hf0 j (by omega)]; exact hf 0 (by omega)
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    intro hn
    have e1 := D.hstep j n (by omega)
    have e2 := E.hstep j n (by omega)
    rw [Finset.sum_range_succ', D.hf0 j (by omega)] at e1
    rw [Finset.sum_range_succ', E.hf0 j (by omega)] at e2
    have hs' : ∑ i ∈ Finset.range n, D.f j (i + 1) * D.f (j + 1) (n - (i + 1))
        = ∑ i ∈ Finset.range n, E.f j (i + 1) * E.f (j + 1) (n - (i + 1)) := by
      apply Finset.sum_congr rfl
      intro i hi
      rw [Finset.mem_range] at hi
      rw [hf (i + 1) (by omega), ih (n - (i + 1)) (by omega) (by omega)]
    rw [hs', hf (n + 1) (by omega), hg, Nat.sub_zero] at e1
    rw [Nat.sub_zero] at e2
    have hne : 1 - E.γ j ^ 2 ≠ 0 := by
      rw [← hg]; intro h; exact hγ (by linarith)
    have key : (1 - E.γ j ^ 2) * (D.f (j + 1) n - E.f (j + 1) n) = 0 := by
      linear_combination e2 - e1
    exact sub_eq_zero.mp ((mul_eq_zero.mp key).resolve_left hne)

/-- **Shared Schur parameters.**  If the `f_0` of two depth-`N` chains agree in degrees `< m` (`1 ≤ m ≤ N`) and
`|γ_j(D)| < 1` for `j < m - 1`, then `γ_j(D) = γ_j(E)` for `j < m`. -/
theorem SchurTrunc.share {N : ℕ} (D E : SchurTrunc N) (m : ℕ) (hm : 1 ≤ m) (hmN : m ≤ N)
    (h0 : ∀ n, n < m → D.f 0 n = E.f 0 n) (hlt : ∀ j, j + 1 < m → |D.γ j| < 1) :
    ∀ j, j < m → D.γ j = E.γ j := by
  -- level j: f_j agree in degrees ≤ m - 1 - j
  have lev : ∀ j, j < m → ∀ n, n ≤ m - 1 - j → D.f j n = E.f j n := by
    intro j
    induction j with
    | zero => intro _ n hn; exact h0 n (by omega)
    | succ j ih =>
      intro hj
      have hγ : D.γ j ^ 2 ≠ 1 := by
        have := hlt j (by omega)
        intro h
        have h2 : |D.γ j| ^ 2 = 1 := by rw [sq_abs]; exact h
        nlinarith [abs_nonneg (D.γ j)]
      exact SchurTrunc.step_agree D E j (by omega) hγ (m - 1 - (j + 1)) (by omega)
        (fun n hn => ih (by omega) n (by omega))
  intro j hj
  rw [← D.hf0 j (by omega), ← E.hf0 j (by omega)]
  exact lev j hj 0 (by omega)

end

end BoydTeam.T4
