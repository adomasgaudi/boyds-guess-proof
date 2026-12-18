-- Vendored from github.com/mlgraham/lean-eval-dimitrov-submission, commit 661e66a9 (2026-08-27),
-- file dimitrov/Submission/IntegerHankel.lean. Apache License 2.0 (see LICENSE in this folder).
-- Changes: import paths Submission.* -> Vendor.MlgrahamDimitrov.*; port fixes for Lean 4.36 are marked PORT.
import Mathlib
import Vendor.MlgrahamDimitrov.Kronecker

/-!
# The integrality dichotomy

Dimitrov's use of Pólya's theorem turns on a dichotomy for an **integer** power series: either its
Hankel determinants eventually vanish — in which case Kronecker's criterion makes the series
rational — or infinitely many are non-zero integers, hence of absolute value at least `1`.

The second branch is what forces `d(K) ≥ 1`: a determinant that cannot shrink below `1` contradicts
the decay that small polynomials on `K` would produce.

The content is small, but it isolates the one step where **integrality** enters an otherwise
analytic argument — the step that would fail over `ℝ`.
-/

open Matrix

namespace LeanEval.IntegerHankel

/-- The `k × k` Hankel matrix of an integer sequence. -/
def hankelZ (a : ℕ → ℤ) (k : ℕ) : Matrix (Fin k) (Fin k) ℤ := Matrix.of fun i j => a (i + j)

theorem hankelQ_eq_map (a : ℕ → ℤ) (k : ℕ) :
    Submission.hankel (fun n => ((a n : ℚ))) k = (hankelZ a k).map (fun z : ℤ => (z : ℚ)) := by
  ext i j
  simp [Submission.hankel, hankelZ]

theorem det_hankelQ (a : ℕ → ℤ) (k : ℕ) :
    (Submission.hankel (fun n => ((a n : ℚ))) k).det = ((hankelZ a k).det : ℚ) := by
  rw [hankelQ_eq_map]
  simpa using (RingHom.map_det (Int.castRingHom ℚ) (hankelZ a k)).symm

/-- A non-zero integer determinant has absolute value at least `1`. -/
theorem one_le_abs_det {a : ℕ → ℤ} {k : ℕ} (h : (hankelZ a k).det ≠ 0) :
    1 ≤ |(hankelZ a k).det| :=
  Int.one_le_abs (by simpa using h)

/-- **The dichotomy.** Either the rational generating function satisfies a linear recurrence — so
Kronecker's criterion applies and the series is rational — or integer Hankel determinants of
absolute value at least `1` occur arbitrarily late. -/
theorem recurrence_or_one_le_det (a : ℕ → ℤ) :
    (∃ r, ∃ c : Fin r → ℚ, ∀ n, ((a (n + r) : ℚ)) = ∑ t : Fin r, c t * ((a (n + t) : ℚ)))
      ∨ ∀ k₀ : ℕ, ∃ k, k₀ ≤ k ∧ 1 ≤ |(hankelZ a k).det| := by
  classical
  by_cases hall : ∀ k₀ : ℕ, ∃ k, k₀ ≤ k ∧ (hankelZ a k).det ≠ 0
  · refine Or.inr fun k₀ => ?_
    obtain ⟨k, hk, hne⟩ := hall k₀
    exact ⟨k, hk, one_le_abs_det hne⟩
  · push_neg at hall
    obtain ⟨k₀, hk₀⟩ := hall
    refine Or.inl ?_
    have hQ : ∀ k, k₀ ≤ k → (Submission.hankel (fun n => ((a n : ℚ))) k).det = 0 := by
      intro k hk
      rw [det_hankelQ]
      exact_mod_cast congrArg (fun z : ℤ => (z : ℚ)) (hk₀ k hk)
    obtain ⟨r, -, c, hc⟩ :=
      Submission.exists_recurrence_of_hankel_det_eventually (fun n => ((a n : ℚ))) k₀ hQ
    exact ⟨r, c, hc⟩

end LeanEval.IntegerHankel
