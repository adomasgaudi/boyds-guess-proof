-- Vendored from github.com/mlgraham/lean-eval-dimitrov-submission, commit 661e66a9 (2026-08-27),
-- file dimitrov/Submission/PolyaEndgame.lean. Apache License 2.0 (see LICENSE in this folder).
-- Changes: import paths Submission.* -> Vendor.MlgrahamDimitrov.*; port fixes for Lean 4.36 are marked PORT.
import Mathlib
import Vendor.MlgrahamDimitrov.Pairing
import Vendor.MlgrahamDimitrov.DetDecay
import Vendor.MlgrahamDimitrov.DetLimit
import Vendor.MlgrahamDimitrov.IntegerHankel

/-!
# Pólya's endgame: geometric decay of the pairings forces a recurrence

The dichotomy of `IntegerHankel` says an integer sequence either satisfies a linear recurrence or has
Hankel determinants of absolute value `≥ 1` arbitrarily late. This file kills the second branch under
the hypothesis the analytic side produces:

  `‖pairing (pᵢ·pⱼ)‖ ≤ C·λ^{i+j}`   with monic `pᵢ` of degree `i` and `λ < 1`.

`HankelTransform` turns those pairings into the entries of a matrix with the **same determinant** as
the Hankel matrix, `DetDecay` (Hadamard) turns geometric entries into `(kC²)^k λ^{k(k−1)}`, and
`DetLimit` says that is eventually `< 1`. An integer determinant cannot be smaller than `1` without
being `0`.
-/

open Matrix Finset

namespace LeanEval.PolyaEndgame

open LeanEval.Pairing LeanEval.HankelTransform LeanEval.IntegerHankel

/-- The complex Hankel matrix of an integer sequence is the integer one, mapped. -/
theorem hankelC_eq_map (a : ℕ → ℤ) (k : ℕ) :
    hankelC (fun n => ((a n : ℤ) : ℂ)) k = (hankelZ a k).map (fun z : ℤ => (z : ℂ)) := by
  ext i j
  simp [hankelC, hankelZ]

theorem det_hankelC (a : ℕ → ℤ) (k : ℕ) :
    (hankelC (fun n => ((a n : ℤ) : ℂ)) k).det = (((hankelZ a k).det : ℤ) : ℂ) := by
  rw [hankelC_eq_map]
  simpa using (RingHom.map_det (Int.castRingHom ℂ) (hankelZ a k)).symm

/-- **Geometric decay of the Pólya pairings forces a linear recurrence.** -/
theorem exists_recurrence_of_decay {a : ℕ → ℤ} {p : ℕ → Polynomial ℂ}
    (hmonic : ∀ i, (p i).Monic) (hdeg : ∀ i, (p i).natDegree = i)
    {C lam : ℝ} (hC : 0 ≤ C) (hl0 : 0 ≤ lam) (hl1 : lam < 1)
    (hbound : ∀ i j : ℕ,
      ‖pairing (fun n => ((a n : ℤ) : ℂ)) (i + j + 1) (p i * p j)‖ ≤ C * lam ^ (i + j)) :
    ∃ r, ∃ c : Fin r → ℚ, ∀ n, ((a (n + r) : ℚ)) = ∑ t : Fin r, c t * ((a (n + t) : ℚ)) := by
  classical
  rcases recurrence_or_one_le_det a with h | h
  · exact h
  exfalso
  set aC : ℕ → ℂ := fun n => ((a n : ℤ) : ℂ) with haC
  obtain ⟨n₀, hn₀⟩ := LeanEval.DetLimit.eventually_lt_one hl0 hl1 hC
  obtain ⟨k, hk, hdet⟩ := h (n₀ + 1)
  obtain ⟨n, rfl⟩ : ∃ n, k = n + 1 := ⟨k - 1, by omega⟩
  have hn : n₀ ≤ n := by omega
  -- the transformed matrix
  set T : Matrix (Fin (n + 1)) (Fin (n + 1)) ℂ :=
    coeffMat p (n + 1) * hankelC aC (n + 1) * (coeffMat p (n + 1))ᵀ with hT
  have hentry : ∀ i j : Fin (n + 1), ‖T i j‖ ≤ C * lam ^ ((i : ℕ) + (j : ℕ)) := by
    intro i j
    have hM : 2 * (n + 1) ≤ 2 * (n + 1) := le_refl _
    have h1 : T i j = pairing aC (2 * (n + 1)) (p i * p j) :=
      conj_apply_pairing aC hdeg hM i j
    have hdeglt : (p (i : ℕ) * p (j : ℕ)).natDegree < (i : ℕ) + (j : ℕ) + 1 := by
      refine lt_of_le_of_lt (Polynomial.natDegree_mul_le) ?_
      rw [hdeg, hdeg]
      omega
    have h2 : pairing aC ((i : ℕ) + (j : ℕ) + 1) (p i * p j)
        = pairing aC (2 * (n + 1)) (p i * p j) := by
      refine pairing_eq_of_lt aC _ hdeglt ?_
      have := i.2
      have := j.2
      omega
    rw [h1, ← h2]
    exact hbound i j
  -- Hadamard
  have hdec := LeanEval.DetDecay.norm_det_sq_le_closed T hC hl0 (le_of_lt hl1) hentry
  -- the determinant is the integer one
  have hdetT : T.det = (((hankelZ a (n + 1)).det : ℤ) : ℂ) := by
    rw [hT, det_conj aC hmonic hdeg (n + 1), det_hankelC]
  have hge : (1 : ℝ) ≤ ‖T.det‖ := by
    rw [hdetT]
    have h1 : ‖(((hankelZ a (n + 1)).det : ℤ) : ℂ)‖ = |((hankelZ a (n + 1)).det : ℤ)| := by
      rw [Complex.norm_intCast]
      simp
    rw [h1]
    exact_mod_cast hdet
  have hsq : (1 : ℝ) ≤ ‖T.det‖ ^ 2 := by nlinarith [hge, norm_nonneg T.det]
  have hlt := hn₀ n hn
  have hcast : (((n + 1 : ℕ) : ℝ) * C ^ 2) ^ (n + 1) * lam ^ ((n + 1) * n)
      = ((((n + 1) : ℕ) : ℝ) * C ^ 2) ^ (n + 1) * lam ^ ((n + 1) * ((n + 1) - 1)) := by
    congr 2
  rw [hcast] at hlt
  linarith [hdec, hsq, hlt]

/-! ### From the recurrence to the rational form the arithmetic side consumes -/

/-- A linear recurrence on the coefficients makes the series rational, in the form
`ArithContradiction` takes: `g·V = U` with `V ≠ 0`. -/
theorem exists_rational_of_recurrence {g : PowerSeries ℤ}
    (h : ∃ r, ∃ c : Fin r → ℚ, ∀ n,
      (((PowerSeries.coeff (n + r) g : ℤ) : ℚ)) = ∑ t : Fin r, c t * ((PowerSeries.coeff (n + t) g : ℤ) : ℚ)) :
    ∃ U V : Polynomial ℚ, V ≠ 0 ∧
      (PowerSeries.map (Int.castRingHom ℚ) g) * (V : PowerSeries ℚ) = (U : PowerSeries ℚ) := by
  obtain ⟨r, c, hrec⟩ := h
  obtain ⟨P, Q, hQ0, hQdeg, hPQ⟩ :=
    Submission.exists_polynomial_mul_eq_of_recurrence
      (fun n => ((PowerSeries.coeff n g : ℤ) : ℚ)) r c hrec
  have hmk : PowerSeries.mk (fun n => ((PowerSeries.coeff n g : ℤ) : ℚ))
      = PowerSeries.map (Int.castRingHom ℚ) g := by
    ext n
    rw [PowerSeries.coeff_mk, PowerSeries.coeff_map]
    simp
  have hQne : Q ≠ 0 := by
    intro hzero
    rw [hzero] at hQ0
    simp at hQ0
  exact ⟨P, Q, hQne, by rw [← hmk]; exact hPQ⟩

end LeanEval.PolyaEndgame
