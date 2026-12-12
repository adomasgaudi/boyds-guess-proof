-- Vendored from github.com/mlgraham/lean-eval-dimitrov-submission, commit 661e66a9 (2026-08-27),
-- file dimitrov/Submission/MainChain.lean. Apache License 2.0 (see LICENSE in this folder).
-- Changes: import paths Submission.* -> Vendor.MlgrahamDimitrov.*; port fixes for Lean 4.36 are marked PORT.
import Mathlib
import Vendor.MlgrahamDimitrov.PolyaSeries
import Vendor.MlgrahamDimitrov.PolyaInstance
import Vendor.MlgrahamDimitrov.ArithContradiction
import Vendor.MlgrahamDimitrov.ReversedPoly

/-!
# The main chain: conformal radius below one forces a root of unity

Everything assembled. Given `α` and its integer data (`AlphaPolys`), the hedgehog of its conjugate
squares and fourth powers, and a Riemann map of the inverted complement with conformal radius
`< 1`:

* the reversed product `P₂ᵣ·P₄ᵣ` is zero-free on the inverted complement (`ReversedPoly`), so
  `PolyaSeries` continues `√(P₂P₄)` there with integer Taylor coefficients;
* `PolyaInstance` turns the conformal bound into a linear recurrence on those coefficients;
* `PolyaEndgame` puts the recurrence in rational form, and `ArithContradiction` concludes that `α`
  is a root of unity.

That is Dimitrov's argument, end to end, with the single remaining input being the conformal bound
itself — Dubinin's theorem.
-/

open Polynomial PowerSeries Set Metric
open scoped Topology

namespace LeanEval.MainChain

open LeanEval.Hedgehog LeanEval.InvertedComplement LeanEval.ReversedPoly

variable {K : Type*} [Field K] [NumberField K]

/-- The spikes: the squares and fourth powers of the conjugates. -/
noncomputable def spikes {d : ℕ} (x : Fin d → ℂ) : Fin d ⊕ Fin d → ℂ :=
  Sum.elim (fun i => x i ^ 2) (fun i => x i ^ 4)

theorem mem_hedgehog_spikes {d : ℕ} (x : Fin d → ℂ) (j : Fin d ⊕ Fin d) :
    spikes x j ∈ hedgehog (spikes x) := by
  refine mem_hedgehog.mpr ⟨j, ?_⟩
  exact right_mem_segment ℝ 0 (spikes x j)

/-- **The main chain.** -/
theorem isOfFinOrder_of_conformal {α : K} (hα : IsIntegral ℤ α) (hα0 : α ≠ 0)
    {d : ℕ} (hd : 0 < d) {x : Fin d → ℂ} {P₂ P₄ : ℤ[X]} {gs : ℤ⟦X⟧}
    (hmp : (minpoly ℤ α).map (Int.castRingHom ℂ)
      = ∏ i, (Polynomial.X - Polynomial.C (x i)))
    (hP₂ : P₂.map (Int.castRingHom ℂ) = ∏ i, (Polynomial.X - Polynomial.C (x i ^ 2)))
    (hP₄ : P₄.map (Int.castRingHom ℂ) = ∏ i, (Polynomial.X - Polynomial.C (x i ^ 4)))
    (h2m : P₂.Monic) (h4m : P₄.Monic) (hdegeq : P₄.natDegree = P₂.natDegree)
    (hg0 : constantCoeff gs = 1)
    (hg2 : gs ^ 2 = (P₂.reverse : ℤ⟦X⟧) * (P₄.reverse : ℤ⟦X⟧))
    (hirr : Irreducible (P₂.map (Int.castRingHom ℚ)))
    {Mb : ℝ} (hMb : 0 < Mb) (hbb : ∀ j, ‖spikes x j‖ ≤ Mb)
    {U : Set ℂ} (hUsub : U ⊆ invCompl (spikes x)) (hUo : IsOpen U) (hUcon : IsPreconnected U)
    (hU0 : (0 : ℂ) ∈ U)
    {f : ℂ → ℂ} (hfd : DifferentiableOn ℂ f U) (hbij : Set.BijOn f U (ball (0 : ℂ) 1))
    (hf0 : f 0 = 0) (hd0 : deriv f 0 ≠ 0) (hc1 : ‖deriv f 0‖ < 1) :
    IsOfFinOrder α := by
  classical
  set b : Fin d ⊕ Fin d → ℂ := spikes x with hb
  set Qz : ℤ[X] := P₂.reverse * P₄.reverse with hQz
  -- the constant coefficient is `1`
  have hrev0 : ∀ P : ℤ[X], P.Monic → P.reverse.coeff 0 = 1 := by
    intro P hP
    rw [Polynomial.coeff_zero_reverse, hP.leadingCoeff]
  have hQ0 : Qz.coeff 0 = 1 := by
    rw [hQz, Polynomial.mul_coeff_zero, hrev0 _ h2m, hrev0 _ h4m, one_mul]
  -- zero-freeness on the inverted complement
  have hmapmul : Qz.map (Int.castRingHom ℂ)
      = ((P₂.map (Int.castRingHom ℂ)).reverse) * ((P₄.map (Int.castRingHom ℂ)).reverse) := by
    rw [hQz, Polynomial.map_mul, LeanEval.ArithContradiction.map_reverse_of_monic h2m,
      LeanEval.ArithContradiction.map_reverse_of_monic h4m]
  have hroot2 : ∀ z : ℂ, (P₂.map (Int.castRingHom ℂ)).eval z = 0 → z ∈ hedgehog b := by
    intro z hz
    rw [hP₂, Polynomial.eval_prod, Finset.prod_eq_zero_iff] at hz
    obtain ⟨i, -, hi⟩ := hz
    simp only [Polynomial.eval_sub, Polynomial.eval_X, Polynomial.eval_C, sub_eq_zero] at hi
    rw [hi, hb]
    exact mem_hedgehog_spikes x (Sum.inl i)
  have hroot4 : ∀ z : ℂ, (P₄.map (Int.castRingHom ℂ)).eval z = 0 → z ∈ hedgehog b := by
    intro z hz
    rw [hP₄, Polynomial.eval_prod, Finset.prod_eq_zero_iff] at hz
    obtain ⟨i, -, hi⟩ := hz
    simp only [Polynomial.eval_sub, Polynomial.eval_X, Polynomial.eval_C, sub_eq_zero] at hi
    rw [hi, hb]
    exact mem_hedgehog_spikes x (Sum.inr i)
  have hmonic2 : (P₂.map (Int.castRingHom ℂ)).Monic := by
    rw [hP₂]; exact monic_prod_X_sub_C (fun i => x i ^ 2) Finset.univ
  have hmonic4 : (P₄.map (Int.castRingHom ℂ)).Monic := by
    rw [hP₄]; exact monic_prod_X_sub_C (fun i => x i ^ 4) Finset.univ
  have hQne : ∀ w ∈ invCompl b, (Qz.map (Int.castRingHom ℂ)).eval w ≠ 0 := by
    intro w hw
    rw [hmapmul, Polynomial.eval_mul]
    exact mul_ne_zero (eval_reverse_ne_zero hmonic2 hroot2 hw)
      (eval_reverse_ne_zero hmonic4 hroot4 hw)
  -- the analytic continuation
  have hQcoe : (Qz : ℤ⟦X⟧) = (P₂.reverse : ℤ⟦X⟧) * (P₄.reverse : ℤ⟦X⟧) := by
    rw [hQz, Polynomial.coe_mul]
  have hg2' : gs ^ 2 = (Qz : ℤ⟦X⟧) := by rw [hQcoe]; exact hg2
  obtain ⟨S, hSd, hS0, hSsq, hScoeff⟩ :=
    LeanEval.PolyaSeries.exists_analytic_sqrt hMb hbb hQ0 hQne hg0 hg2'
  -- the recurrence, run on the *containing* domain `U` — where the conformal map is explicit
  obtain ⟨q, c, hrec⟩ := LeanEval.PolyaInstance.exists_recurrence_of_conformal_lt_one_of
    hUo hUcon hU0 hfd hbij hf0 hd0 hc1 (hSd.mono hUsub) hScoeff
  -- rationality, and the arithmetic contradiction
  obtain ⟨V, W, hWne, hVW⟩ :=
    LeanEval.PolyaEndgame.exists_rational_of_recurrence (g := gs) ⟨q, c, hrec⟩
  exact LeanEval.ArithContradiction.isOfFinOrder_of_rational hα hα0 hd hmp hP₂ hP₄ h2m h4m
    hdegeq hg2 hirr hWne hVW

end LeanEval.MainChain
