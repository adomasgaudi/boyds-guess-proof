-- Vendored from github.com/mlgraham/lean-eval-dimitrov-submission, commit 661e66a9 (2026-08-27),
-- file dimitrov/Submission/AlphaPolys.lean. Apache License 2.0 (see LICENSE in this folder).
-- Changes: import paths Submission.* -> Vendor.MlgrahamDimitrov.*; port fixes for Lean 4.36 are marked PORT.
import Mathlib
import Vendor.MlgrahamDimitrov.SymmetricIntegrality
import Vendor.MlgrahamDimitrov.ModFourCongruence
import Vendor.MlgrahamDimitrov.AlphaSeries

/-!
# From `α` to the integer series

The arithmetic side of Dimitrov's argument runs on the roots of the **minimal polynomial** of `α`
over `ℤ`, not on the embeddings: the elementary symmetric functions of those roots are, up to sign,
the coefficients of an integer polynomial, so the integrality hypothesis that
`SymmetricIntegrality` and `ModFourCongruence` consume is immediate. (The hedgehog is unaffected:
it depends only on the *set* of conjugate values, and the roots of the minimal polynomial and the
images of the embeddings are the same set.)

Chaining that with `AlphaSeries` produces the object the Hankel argument runs on: an integer power
series `g` with `g(0) = 1` and `g² · reverse P₂ = reverse P₄`.
-/

open Polynomial PowerSeries MvPolynomial

namespace LeanEval.AlphaPolys

/-- `List.ofFn` of a function of the entries is the map. -/
theorem ofFn_get_map {α β : Type*} (l : List α) (f : α → β) :
    (List.ofFn fun i : Fin l.length => f (l.get i)) = l.map f := by simp

/-- Enumerate the complex roots of a monic integer polynomial. -/
theorem exists_root_enum {P : ℤ[X]} (hP : P.Monic) :
    ∃ (d : ℕ) (x : Fin d → ℂ),
      P.map (Int.castRingHom ℂ) = ∏ i, (Polynomial.X - Polynomial.C (x i)) := by
  classical
  set Q : ℂ[X] := P.map (Int.castRingHom ℂ) with hQ
  have hQm : Q.Monic := hP.map _
  have hsplit : Q = (Q.roots.map fun a => Polynomial.X - Polynomial.C a).prod :=
    Polynomial.Splits.eq_prod_roots_of_monic (IsAlgClosed.splits Q) hQm
  set l : List ℂ := Q.roots.toList with hl
  have hcoe : Q.roots = (l : Multiset ℂ) := (Multiset.coe_toList Q.roots).symm
  have hlist := ofFn_get_map l (fun a => Polynomial.X - Polynomial.C a)
  refine ⟨l.length, fun i => l.get i, ?_⟩
  rw [hsplit, hcoe, Multiset.map_coe, Multiset.prod_coe, ← List.prod_ofFn, hlist]

/-- **The integer data attached to `α`.** -/
theorem exists_alpha_data {K : Type*} [Field K] [NumberField K] {α : K}
    (hα : IsIntegral ℤ α) :
    ∃ (d : ℕ) (x : Fin d → ℂ) (P₂ P₄ : ℤ[X]) (g : ℤ⟦X⟧),
      (minpoly ℤ α).map (Int.castRingHom ℂ) = ∏ i, (Polynomial.X - Polynomial.C (x i)) ∧
      P₂.map (Int.castRingHom ℂ) = ∏ i, (Polynomial.X - Polynomial.C (x i ^ 2)) ∧
      P₄.map (Int.castRingHom ℂ) = ∏ i, (Polynomial.X - Polynomial.C (x i ^ 4)) ∧
      constantCoeff g = 1 ∧
      g ^ 2 = (P₂.reverse : ℤ⟦X⟧) * (P₄.reverse : ℤ⟦X⟧) := by
  classical
  have hmon : (minpoly ℤ α).Monic := minpoly.monic hα
  obtain ⟨d, x, hx⟩ := exists_root_enum hmon
  -- the elementary symmetric functions of the roots are integers
  have hesymm : ∀ k, aeval x (esymm (Fin d) ℤ k) ∈ Set.range (algebraMap ℤ ℂ) := by
    intro k
    exact Submission.aeval_esymm_mem_range_of_map_eq_prod x (minpoly ℤ α) hx k
  obtain ⟨P₂, P₄, hP₂, hP₄, hcong⟩ :=
    Submission.exists_int_polys_pow_four_two_congr x hesymm
  -- both are monic of the same degree
  have hinj : Function.Injective (Int.castRingHom ℂ) := fun a b hab => by
    simpa using hab
  have hmon2 : P₂.Monic := by
    refine (Function.Injective.monic_map_iff hinj).mpr ?_
    rw [hP₂]
    exact monic_prod_X_sub_C (fun i => x i ^ 2) Finset.univ
  have hmon4 : P₄.Monic := by
    refine (Function.Injective.monic_map_iff hinj).mpr ?_
    rw [hP₄]
    exact monic_prod_X_sub_C (fun i => x i ^ 4) Finset.univ
  have hdeg : P₂.natDegree = P₄.natDegree := by
    have h2 : P₂.natDegree = d := by
      rw [← Polynomial.natDegree_map_eq_of_injective hinj, hP₂,
        Polynomial.natDegree_prod _ _ fun i _ => X_sub_C_ne_zero _]
      simp only [Polynomial.natDegree_X_sub_C, Finset.sum_const, Finset.card_univ,
        Fintype.card_fin, smul_eq_mul, mul_one]
    have h4 : P₄.natDegree = d := by
      rw [← Polynomial.natDegree_map_eq_of_injective hinj, hP₄,
        Polynomial.natDegree_prod _ _ fun i _ => X_sub_C_ne_zero _]
      simp only [Polynomial.natDegree_X_sub_C, Finset.sum_const, Finset.card_univ,
        Fintype.card_fin, smul_eq_mul, mul_one]
    rw [h2, h4]
  obtain ⟨g, hg0, hg⟩ := LeanEval.AlphaSeries.exists_sqrt_product hmon2 hmon4 hdeg hcong
  exact ⟨d, x, P₂, P₄, g, hx, hP₂, hP₄, hg0, hg⟩

end LeanEval.AlphaPolys
