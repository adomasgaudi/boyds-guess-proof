import GodelMonodromy.BoydTeam.T3.Crude
import GodelMonodromy.BoydF345Chain.Chain

/-!
# T3: the `direct` mode of the region check from the crude remainder (AI-only, unrefereed, 12 Dec 2026)

`mode_direct_crude`: for T2's `SchurReductionData R` (inside chain `R.cin`, `γ0 = e^{-x}`, `|γ_j| ≤ 1` for
`1 ≤ j ≤ m`), bounds `|I_n| ≤ B_n` for `1 ≤ n < m` (in the program: `B_n = Bmax_n = max(B(n,+), B(n,-))`,
valid because `I_n = -O_n` for `n < m`), and the program's test `qrem B m < m - B(m,sig) - 2 m sh`
(`pipe.py region`, crude branch, `rem = qplus_m(m, Bmax)`), the cell is accepted in mode
`BoydF345Chain.Mode.direct`.  This removes the `direct` part of the per-cell hypothesis for every `m ≥ 1`.
-/

namespace BoydTeam.T3

open Polynomial BoydAssembly BoydTeam.T2

theorem cin_gamma_sq_le {P : ℤ[X]} (R : SchurReductionData P) (hx : 0 ≤ xOut P) :
    ∀ j, j ≤ R.m → R.cin.γ j ^ 2 ≤ 1 := by
  intro j hj
  rcases Nat.eq_zero_or_pos j with rfl | hj0
  · rw [R.hγ0in]
    have h1 : Real.exp (-xOut P) ≤ 1 := by rw [Real.exp_le_one_iff]; linarith
    have h2 : 0 < Real.exp (-xOut P) := Real.exp_pos _
    nlinarith
  · have := R.hγin j hj0 hj
    have h := sq_abs (R.cin.γ j)
    nlinarith [abs_nonneg (R.cin.γ j)]

/-- **Direct mode from the crude remainder.** -/
theorem mode_direct_crude {P : ℤ[X]} (R : SchurReductionData P) (hx : 0 < xOut P) (B : ℕ → ℝ)
    (hB : ∀ n, 1 ≤ n → n < R.m → |R.cin.I n| ≤ B n) {sig : ℝ} (hsig : sig = 1 ∨ sig = -1)
    {sh Bm Sm : ℝ} (hcheck : qrem B R.m < R.m - Bm - 2 * R.m * sh) :
    BoydF345Chain.Mode R.m (xOut P) sh Bm Sm (R.cin.I R.m) sig :=
  BoydF345Chain.Mode.direct (qrem B R.m)
    (crude_hvalid R.cin (cin_gamma_sq_le R hx.le) hx R.hγ0in R.hm1 le_rfl B hB hsig) hcheck

end BoydTeam.T3

#print axioms BoydTeam.T3.mode_direct_crude
