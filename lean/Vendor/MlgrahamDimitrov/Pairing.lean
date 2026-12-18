-- Vendored from github.com/mlgraham/lean-eval-dimitrov-submission, commit 661e66a9 (2026-08-27),
-- file dimitrov/Submission/Pairing.lean. Apache License 2.0 (see LICENSE in this folder).
-- Changes: import paths Submission.* -> Vendor.MlgrahamDimitrov.*; port fixes for Lean 4.36 are marked PORT.
import Mathlib
import Vendor.MlgrahamDimitrov.HankelTransform

/-!
# The Pólya pairing

`ResidueTransfer.norm_lfun_le` bounds `∑_{n < M} q.coeff n · aₙ` for a polynomial `q`; the
transformed Hankel entries of `HankelTransform.conj_apply` are double sums
`∑_l ∑_m (p i).coeff l · (p j).coeff m · a_{l+m}`. This file identifies the two: the pairing is
linear, it sends `c·X^d` to `c·a_d`, and a product of two polynomials expands into monomials.

No antidiagonals: expanding `p·q` as a double sum of monomials and using linearity is shorter than
reindexing a convolution.
-/

open Polynomial Finset Matrix

namespace LeanEval.Pairing

variable (a : ℕ → ℂ)

/-- The Pólya pairing of a polynomial with a coefficient sequence. -/
noncomputable def pairing (M : ℕ) (q : Polynomial ℂ) : ℂ := ∑ n ∈ range M, q.coeff n * a n

theorem pairing_add (M : ℕ) (p q : Polynomial ℂ) :
    pairing a M (p + q) = pairing a M p + pairing a M q := by
  simp only [pairing, Polynomial.coeff_add, add_mul]
  exact Finset.sum_add_distrib

theorem pairing_sum {ι : Type*} (M : ℕ) (s : Finset ι) (f : ι → Polynomial ℂ) :
    pairing a M (∑ i ∈ s, f i) = ∑ i ∈ s, pairing a M (f i) := by
  simp only [pairing, Polynomial.finsetSum_coeff, Finset.sum_mul] -- PORT: finset_sum/prod -> finsetSum/Prod (Mathlib rename)
  exact Finset.sum_comm

theorem pairing_monomial {M d : ℕ} (hd : d < M) (c : ℂ) :
    pairing a M (Polynomial.monomial d c) = c * a d := by
  simp only [pairing, Polynomial.coeff_monomial]
  rw [Finset.sum_eq_single d]
  · simp
  · intro n _ hn
    simp [Ne.symm hn]
  · intro hd'
    exact absurd (Finset.mem_range.mpr hd) hd'

/-- **The pairing of a product**, as the double sum the Hankel transform produces. -/
theorem pairing_mul {M N : ℕ} (hM : 2 * N ≤ M) (p q : Polynomial ℂ)
    (hp : p.natDegree < N) (hq : q.natDegree < N) :
    pairing a M (p * q)
      = ∑ l ∈ range N, ∑ m ∈ range N, p.coeff l * (q.coeff m * a (l + m)) := by
  classical
  have hpsum : p = ∑ l ∈ range N, Polynomial.monomial l (p.coeff l) :=
    Polynomial.as_sum_range' p N hp
  have hqsum : q = ∑ m ∈ range N, Polynomial.monomial m (q.coeff m) :=
    Polynomial.as_sum_range' q N hq
  have hexp : p * q = ∑ l ∈ range N, ∑ m ∈ range N,
      Polynomial.monomial (l + m) (p.coeff l * q.coeff m) := by
    conv_lhs => rw [hpsum, hqsum]
    rw [Finset.sum_mul]
    refine Finset.sum_congr rfl fun l _ => ?_
    rw [Finset.mul_sum]
    refine Finset.sum_congr rfl fun m _ => ?_
    rw [Polynomial.monomial_mul_monomial]
  rw [hexp, pairing_sum]
  refine Finset.sum_congr rfl fun l hl => ?_
  rw [pairing_sum]
  refine Finset.sum_congr rfl fun m hm => ?_
  have hlm : l + m < M := by
    have hl' := Finset.mem_range.mp hl
    have hm' := Finset.mem_range.mp hm
    omega
  rw [pairing_monomial a hlm]
  ring

/-- The pairing does not depend on the cutoff, once it exceeds the degree. -/
theorem pairing_eq_of_lt {M M' : ℕ} (q : Polynomial ℂ) (h : q.natDegree < M) (hMM : M ≤ M') :
    pairing a M q = pairing a M' q := by
  refine Finset.sum_subset (fun n hn => Finset.mem_range.mpr
    (lt_of_lt_of_le (Finset.mem_range.mp hn) hMM)) fun n _ hn => ?_
  have hdeg : q.natDegree < n := by
    have := Finset.mem_range.not.mp hn
    omega
  rw [Polynomial.coeff_eq_zero_of_natDegree_lt hdeg, zero_mul]

/-! ### The transformed Hankel entries are pairings -/

open LeanEval.HankelTransform

/-- **The transformed Hankel entry is the pairing of the product.** -/
theorem conj_apply_pairing {p : ℕ → Polynomial ℂ} (hdeg : ∀ i, (p i).natDegree = i)
    {k M : ℕ} (hM : 2 * k ≤ M) (i j : Fin k) :
    (coeffMat p k * hankelC a k * (coeffMat p k)ᵀ) i j = pairing a M (p i * p j) := by
  rw [conj_apply a p k i j, pairing_mul a hM (p i) (p j) (by rw [hdeg]; exact i.2)
    (by rw [hdeg]; exact j.2)]
  rw [Finset.sum_comm]
  simp only [← Fin.sum_univ_eq_sum_range]

end LeanEval.Pairing
