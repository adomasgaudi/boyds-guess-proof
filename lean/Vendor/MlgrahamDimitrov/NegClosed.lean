-- Vendored from github.com/mlgraham/lean-eval-dimitrov-submission, commit 661e66a9 (2026-08-27),
-- file dimitrov/Submission/NegClosed.lean. Apache License 2.0 (see LICENSE in this folder).
-- Changes: import paths Submission.* -> Vendor.MlgrahamDimitrov.*; port fixes for Lean 4.36 are marked PORT.
import Mathlib

/-!
# When one root's negative is a root, they all are

The descent case of Dimitrov's argument is the one where `P₂ = ∏(X − xᵢ²)` fails to be irreducible,
which happens exactly when two roots of the minimal polynomial share a square — that is, when some
root's negative is again a root. This file shows that a single such coincidence forces the **whole**
root set to be closed under negation.

No Galois theory: if `m` is irreducible and monic with `m(x) = m(−x) = 0`, then
`N := (−1)^{deg m}·m(−X)` is monic of the same degree and also vanishes at `x`, so `m ∣ N` (as `m`
is the minimal polynomial of `x`), hence `N = m`; and `N = m` says precisely that the roots come in
`±` pairs.
-/

open Polynomial

namespace LeanEval.NegClosed

variable {F E : Type*} [Field F] [Field E] [Algebra F E]

/-- The reflected polynomial `(−1)^{deg m}·m(−X)`. -/
noncomputable def refl (m : F[X]) : F[X] :=
  Polynomial.C ((-1 : F) ^ m.natDegree) * m.comp (-Polynomial.X)

theorem aeval_refl (m : F[X]) (z : E) :
    Polynomial.aeval z (refl m) = (algebraMap F E ((-1) ^ m.natDegree)) * Polynomial.aeval (-z) m := by
  rw [refl, map_mul, Polynomial.aeval_C, Polynomial.aeval_comp]
  congr 1
  simp

theorem natDegree_refl {m : F[X]} (hm : m ≠ 0) : (refl m).natDegree = m.natDegree := by
  have hne : ((-1 : F) ^ m.natDegree) ≠ 0 := pow_ne_zero _ (by norm_num)
  have hcomp : (m.comp (-Polynomial.X)).natDegree = m.natDegree := by
    rw [Polynomial.natDegree_comp]
    simp
  rw [refl, Polynomial.natDegree_C_mul hne, hcomp]

theorem monic_refl {m : F[X]} (hm : m.Monic) : (refl m).Monic := by
  have hlead : (m.comp (-Polynomial.X)).leadingCoeff = m.leadingCoeff * (-1) ^ m.natDegree := by
    rw [Polynomial.leadingCoeff_comp (by simp)]
    congr 1
    simp
  rw [Polynomial.Monic, refl, Polynomial.leadingCoeff_mul, Polynomial.leadingCoeff_C, hlead,
    hm.leadingCoeff, one_mul, ← mul_pow]
  simp

/-- **One coincidence forces the whole root set to be closed under negation.** -/
theorem aeval_neg_eq_zero {m : F[X]} (hirr : Irreducible m) (hmon : m.Monic)
    {x : E} (hnx : Polynomial.aeval (-x) m = 0)
    (hx : Polynomial.aeval x m = 0) {z : E} (hz : Polynomial.aeval z m = 0) :
    Polynomial.aeval (-z) m = 0 := by
  have hm0 : m ≠ 0 := hmon.ne_zero
  -- the reflected polynomial vanishes at `x`
  have hNx : Polynomial.aeval x (refl m) = 0 := by
    rw [aeval_refl, hnx, mul_zero]
  -- `m` is the minimal polynomial of `x`, so it divides the reflection
  have hmin : m = minpoly F x := minpoly.eq_of_irreducible_of_monic hirr hx hmon
  have hdvd : m ∣ refl m := (dvd_of_eq hmin).trans (minpoly.dvd F x hNx)
  have heq : refl m = m :=
    Polynomial.eq_of_monic_of_dvd_of_natDegree_le hmon (monic_refl hmon) hdvd
      (le_of_eq (natDegree_refl hm0))
  -- and that is the statement
  have hval := aeval_refl m (-z)
  rw [heq, neg_neg, hz, mul_zero] at hval
  exact hval

end LeanEval.NegClosed
