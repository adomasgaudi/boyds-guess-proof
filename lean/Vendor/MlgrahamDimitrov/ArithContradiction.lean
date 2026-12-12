-- Vendored from github.com/mlgraham/lean-eval-dimitrov-submission, commit 661e66a9 (2026-08-27),
-- file dimitrov/Submission/ArithContradiction.lean. Apache License 2.0 (see LICENSE in this folder).
-- Changes: import paths Submission.* -> Vendor.MlgrahamDimitrov.*; port fixes for Lean 4.36 are marked PORT.
import Mathlib
import Vendor.MlgrahamDimitrov.Endgame
import Vendor.MlgrahamDimitrov.RootOfUnity
import Vendor.MlgrahamDimitrov.AlphaPolys

/-!
# The arithmetic contradiction

Assembling the arithmetic side: if the integer series `g = √(P₂P₄)` is **rational**, then `α` is a
root of unity. Everything here is transport — `ℤ → ℚ` for the polynomial algebra, `ℤ → ℂ` for the
roots — around the three real steps proved elsewhere (`Endgame.eq_of_rational`,
`Endgame.exists_pow_eq_one`, `RootOfUnity.isOfFinOrder_of_root_pow_eq_one`).
-/

open Polynomial PowerSeries

namespace LeanEval.ArithContradiction

/-- `reverse` commutes with a ring map on monic polynomials. -/
theorem map_reverse_of_monic {R S : Type*} [CommRing R] [CommRing S] [Nontrivial S]
    {f : R →+* S} {P : R[X]}
    (hP : P.Monic) : (P.reverse).map f = (P.map f).reverse := by
  have hdeg : (P.map f).natDegree = P.natDegree := hP.natDegree_map f
  rw [Polynomial.reverse, Polynomial.reverse, hdeg]
  ext i
  simp [Polynomial.coeff_reflect, Polynomial.coeff_map]

/-- The constant coefficient of `∏ (X − aᵢ)` is nonzero when the `aᵢ` are. -/
theorem prod_coeff_zero_ne_zero {d : ℕ} {a : Fin d → ℂ} (ha : ∀ i, a i ≠ 0) :
    (∏ i, (Polynomial.X - Polynomial.C (a i))).coeff 0 ≠ 0 := by
  rw [Polynomial.coeff_zero_eq_eval_zero, Polynomial.eval_prod]
  refine Finset.prod_ne_zero_iff.mpr fun i _ => ?_
  simp only [Polynomial.eval_sub, Polynomial.eval_X, Polynomial.eval_C, zero_sub, neg_ne_zero]
  exact ha i

variable {K : Type*} [Field K] [NumberField K]

/-- **Rationality of the series forces `α` to be a root of unity.** -/
theorem isOfFinOrder_of_rational {α : K} (hα : IsIntegral ℤ α) (hα0 : α ≠ 0)
    {d : ℕ} (hd : 0 < d) {x : Fin d → ℂ} {P₂ P₄ : ℤ[X]} {g : ℤ⟦X⟧}
    (hmp : (minpoly ℤ α).map (Int.castRingHom ℂ)
      = ∏ i, (Polynomial.X - Polynomial.C (x i)))
    (hP₂ : P₂.map (Int.castRingHom ℂ) = ∏ i, (Polynomial.X - Polynomial.C (x i ^ 2)))
    (hP₄ : P₄.map (Int.castRingHom ℂ) = ∏ i, (Polynomial.X - Polynomial.C (x i ^ 4)))
    (h2m : P₂.Monic) (h4m : P₄.Monic) (hdeg : P₄.natDegree = P₂.natDegree)
    (hg2 : g ^ 2 = (P₂.reverse : ℤ⟦X⟧) * (P₄.reverse : ℤ⟦X⟧))
    (hirr : Irreducible (P₂.map (Int.castRingHom ℚ)))
    {U V : ℚ[X]} (hV : V ≠ 0)
    (hUV : (PowerSeries.map (Int.castRingHom ℚ) g) * (V : PowerSeries ℚ)
      = (U : PowerSeries ℚ)) :
    IsOfFinOrder α := by
  classical
  -- the roots are nonzero
  have hroot : ∀ i, ((minpoly ℤ α).map (Int.castRingHom ℂ)).eval (x i) = 0 := by
    intro i
    rw [hmp, Polynomial.eval_prod]
    refine Finset.prod_eq_zero (Finset.mem_univ i) ?_
    simp
  have hxne : ∀ i, x i ≠ 0 := fun i =>
    LeanEval.RootOfUnity.root_ne_zero hα hα0 (hroot i)
  -- transport to `ℚ`
  set P₂q : ℚ[X] := P₂.map (Int.castRingHom ℚ) with hP₂q
  set P₄q : ℚ[X] := P₄.map (Int.castRingHom ℚ) with hP₄q
  have h2mq : P₂q.Monic := h2m.map _
  have h4mq : P₄q.Monic := h4m.map _
  have hdegq : P₄q.natDegree = P₂q.natDegree := by
    rw [hP₂q, hP₄q, h2m.natDegree_map, h4m.natDegree_map]
    exact hdeg
  -- the square identity over `ℚ`
  have hg2q : (PowerSeries.map (Int.castRingHom ℚ) g) ^ 2
      = ((P₂q.reverse * P₄q.reverse : ℚ[X]) : PowerSeries ℚ) := by
    have hmapped := congrArg (PowerSeries.map (Int.castRingHom ℚ)) hg2
    rw [map_pow, map_mul] at hmapped
    rw [hmapped]
    push_cast
    rw [← Polynomial.polynomial_map_coe, ← Polynomial.polynomial_map_coe,
      map_reverse_of_monic h2m, map_reverse_of_monic h4m]
  -- the constant coefficients are nonzero
  have hc2 : P₂q.coeff 0 ≠ 0 := by
    intro hzero
    have hq0 : ((P₂.coeff 0 : ℤ) : ℚ) = 0 := by
      have h := hzero
      rwa [hP₂q, Polynomial.coeff_map] at h
    have hint : P₂.coeff 0 = 0 := by exact_mod_cast hq0
    have : (P₂.map (Int.castRingHom ℂ)).coeff 0 = 0 := by
      simp [Polynomial.coeff_map, hint]
    rw [hP₂] at this
    exact prod_coeff_zero_ne_zero (fun i => pow_ne_zero 2 (hxne i)) this
  have hc4 : P₄q.coeff 0 ≠ 0 := by
    intro hzero
    have hq0 : ((P₄.coeff 0 : ℤ) : ℚ) = 0 := by
      have h := hzero
      rwa [hP₄q, Polynomial.coeff_map] at h
    have hint : P₄.coeff 0 = 0 := by exact_mod_cast hq0
    have : (P₄.map (Int.castRingHom ℂ)).coeff 0 = 0 := by
      simp [Polynomial.coeff_map, hint]
    rw [hP₄] at this
    exact prod_coeff_zero_ne_zero (fun i => pow_ne_zero 4 (hxne i)) this
  -- rationality forces `P₄ = P₂`
  have heqq : P₄q = P₂q :=
    LeanEval.Endgame.eq_of_rational h2mq h4mq hirr hdegq hc2 hc4 hg2q hV hUV
  have heqZ : P₄ = P₂ := by
    have hinj : Function.Injective (Polynomial.map (Int.castRingHom ℚ)) :=
      Polynomial.map_injective _ fun a b hab => Int.cast_injective hab
    exact hinj heqq
  -- hence the two products agree, and the roots are roots of unity
  have hprod : (∏ i, (Polynomial.X - Polynomial.C (x i ^ 4)))
      = ∏ i, (Polynomial.X - Polynomial.C (x i ^ 2)) := by
    rw [← hP₄, ← hP₂, heqZ]
  obtain ⟨k, hk, hxk⟩ := LeanEval.Endgame.exists_pow_eq_one (P₂ := ∏ i,
      (Polynomial.X - Polynomial.C (x i ^ 2))) (P₄ := ∏ i,
      (Polynomial.X - Polynomial.C (x i ^ 4))) rfl rfl hprod ⟨0, hd⟩ (hxne _)
  exact LeanEval.RootOfUnity.isOfFinOrder_of_root_pow_eq_one hα (hroot _) hk hxk

end LeanEval.ArithContradiction
