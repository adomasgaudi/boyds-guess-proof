import GodelMonodromy.BoydTeam.T3.Blaschke3
import GodelMonodromy.BoydTeam.T3.SchurShare

/-!
# T3: Lemma S, interface for T4 (AI-only, unrefereed, 12 Dec 2026)

For T4's `InOut` (c_in = σ p/p*, c_out = σ' q/q*):
* `toTrunc_f0`: the chain `Blaschke.toTrunc u ..` has `f 0 n = [z^n] (u / u.reverse)`;
* `negTrunc`: the chain of `-c` (parameters `-γ_j`, same `I`), so `σ = -1` is covered;
* `truncWithI`: replace `I` by any `I'` satisfying the log recursion (e.g. T4's `Iin`, `-Oout`);
* `schurChain`: everything in one statement.
-/

namespace BoydTeam.T3

open BoydTeam.T2 PowerSeries

/-- The chain of `-c`: parameters and coefficients negated, log-derivative coefficients unchanged. -/
def negTrunc {N : ℕ} (D : SchurTrunc N) : SchurTrunc N where
  γ j := - D.γ j
  f j n := - D.f j n
  I := D.I
  hf0 j hj := by rw [D.hf0 j hj]
  hstep j n h := by
    have := D.hstep j n h
    simp only [neg_mul_neg]
    linear_combination -this
  hlog n h := by
    have := D.hlog n h
    simp only [mul_neg, Finset.sum_neg_distrib]
    linear_combination -this

/-- Replace the log-derivative coefficients by any sequence satisfying the same recursion. -/
def truncWithI {N : ℕ} (D : SchurTrunc N) (I' : ℕ → ℝ)
    (h : ∀ n, n + 1 ≤ N → ((n : ℝ) + 1) * D.f 0 (n + 1) = ∑ i ∈ Finset.range (n + 1), I' (i + 1) * D.f 0 (n - i)) :
    SchurTrunc N where
  γ := D.γ
  f := D.f
  I := I'
  hf0 := D.hf0
  hstep := D.hstep
  hlog := h

namespace Blaschke

theorem ser_eq_reverse (u : Polynomial ℝ) :
    ser u = (u : ℝ⟦X⟧) * ((u.reverse : Polynomial ℝ) : ℝ⟦X⟧)⁻¹ := rfl

theorem toTrunc_f0 (u : Polynomial ℝ) (hu : RootsIn u) (h0 : u.coeff 0 ≠ 0) (m : ℕ) (hm : m ≤ u.natDegree)
    (n : ℕ) : (toTrunc u hu h0 m hm).f 0 n = coeff n ((u : ℝ⟦X⟧) * ((u.reverse : Polynomial ℝ) : ℝ⟦X⟧)⁻¹) :=
  rfl

/-- **Lemma S, packaged.**  `u` real of degree `n`, all complex roots in `|z| < 1`, `u(0) ≠ 0`, `σ = ±1`,
`m ≤ n`: there is a depth-`m` truncated Schur chain whose `f 0` are the Taylor coefficients of `σ u/u.reverse`,
with `|γ_j| ≤ 1` for all `j ≤ m` and `|γ_j| < 1` for `j < min(m, n)` (all `j < m` when `m < n`, and
`j < n` always). -/
theorem schurChain (u : Polynomial ℝ) (hu : RootsIn u) (h0 : u.coeff 0 ≠ 0) (σ : ℝ) (hσ : σ = 1 ∨ σ = -1)
    (m : ℕ) (hm : m ≤ u.natDegree) :
    ∃ D : SchurTrunc m,
      (∀ n, D.f 0 n = σ * coeff n ((u : ℝ⟦X⟧) * ((u.reverse : Polynomial ℝ) : ℝ⟦X⟧)⁻¹)) ∧
      (∀ j, j ≤ m → |D.γ j| ≤ 1) ∧ (∀ j, j < u.natDegree → |D.γ j| < 1) := by
  rcases hσ with rfl | rfl
  · refine ⟨toTrunc u hu h0 m hm, fun n => by rw [one_mul]; rfl, fun j hj => ?_, fun j hj => ?_⟩
    · exact toTrunc_abs_le u hu h0 m hm j (hj.trans hm)
    · exact toTrunc_abs_lt u hu h0 m hm j hj
  · refine ⟨negTrunc (toTrunc u hu h0 m hm), fun n => by rw [neg_one_mul]; rfl, fun j hj => ?_, fun j hj => ?_⟩
    · show |-(toTrunc u hu h0 m hm).γ j| ≤ 1
      rw [abs_neg]; exact toTrunc_abs_le u hu h0 m hm j (hj.trans hm)
    · show |-(toTrunc u hu h0 m hm).γ j| < 1
      rw [abs_neg]; exact toTrunc_abs_lt u hu h0 m hm j hj

end Blaschke

end BoydTeam.T3

#print axioms BoydTeam.T3.Blaschke.schurChain
#print axioms BoydTeam.T3.share
