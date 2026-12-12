-- Vendored from github.com/mlgraham/lean-eval-dimitrov-submission, commit 661e66a9 (2026-08-27),
-- file dimitrov/Submission/DescentInduction.lean. Apache License 2.0 (see LICENSE in this folder).
-- Changes: import paths Submission.* -> Vendor.MlgrahamDimitrov.*; port fixes for Lean 4.36 are marked PORT.
import Mathlib
import Vendor.MlgrahamDimitrov.MainChain
import Vendor.MlgrahamDimitrov.P2Irreducible
import Vendor.MlgrahamDimitrov.DescentBranch
import Vendor.MlgrahamDimitrov.Descent
import Vendor.MlgrahamDimitrov.AlphaPolys

/-!
# The descent induction

The two branches of the dichotomy are tied together by an induction on `m`, the number of distinct
arguments among the conjugates.

* If the squares of the conjugates are distinct, `P₂` is irreducible and the main chain applies —
  the conformal bound (Dubinin) contradicts `α` not being a root of unity.
* Otherwise the conjugates are closed under negation, `m` at least halves on passing to `α²`, and
  `Descent.rpow_le_house_of_sq` converts the benchmark for `α²` back to the one for `α`.

`m` strictly decreases in the second branch, so the induction is well founded. The only hypothesis
is Dubinin's bound, packaged as `DubininFor`.
-/

open Polynomial PowerSeries NumberField Set Metric
open scoped Topology

namespace LeanEval.DescentInduction

open LeanEval.InvertedComplement LeanEval.MainChain

variable {K : Type*} [Field K] [NumberField K]

/-- **The Dubinin input for `α`**: a house below the benchmark threshold gives a hedgehog whose
inverted complement carries a Riemann map of conformal radius below `1`. -/
def DubininFor (α : K) : Prop :=
  α ≠ 0 → IsIntegral ℤ α → ¬ IsOfFinOrder α →
  ∀ {n : ℕ}, (Finset.univ.image fun σ : K →+* ℂ => (σ α).arg).card = n →
    house α < (2 : ℝ) ^ ((1 : ℝ) / (4 * (n : ℝ))) →
    ∀ {d : ℕ} (x : Fin d → ℂ),
      (minpoly ℤ α).map (Int.castRingHom ℂ) = ∏ i, (Polynomial.X - Polynomial.C (x i)) →
      ∃ Mb : ℝ, 0 < Mb ∧ (∀ j, ‖spikes x j‖ ≤ Mb) ∧
        ∃ (U : Set ℂ) (f : ℂ → ℂ), U ⊆ invCompl (spikes x) ∧ IsOpen U ∧ IsPreconnected U ∧
          (0 : ℂ) ∈ U ∧ DifferentiableOn ℂ f U ∧ Set.BijOn f U (ball (0 : ℂ) 1) ∧
          f 0 = 0 ∧ deriv f 0 ≠ 0 ∧ ‖deriv f 0‖ < 1

/-- The argument count is positive: a number field has an embedding. -/
theorem card_arg_pos (α : K) : 0 < (Finset.univ.image fun σ : K →+* ℂ => (σ α).arg).card := by
  have : Nonempty (K →+* ℂ) := by
    have := NumberField.Embeddings.card K ℂ
    refine Fintype.card_pos_iff.mp ?_
    rw [this]
    exact Module.finrank_pos
  obtain ⟨σ⟩ := this
  exact Finset.card_pos.mpr ⟨(σ α).arg, Finset.mem_image.mpr ⟨σ, Finset.mem_univ σ, rfl⟩⟩

/-- If `α²` has finite order, so does `α`. -/
theorem isOfFinOrder_of_sq {α : K} (h : IsOfFinOrder (α ^ 2)) : IsOfFinOrder α := by
  obtain ⟨k, hk, hpow⟩ := isOfFinOrder_iff_pow_eq_one.mp h
  refine isOfFinOrder_iff_pow_eq_one.mpr ⟨2 * k, by omega, ?_⟩
  rw [pow_mul]
  exact hpow

/-- **The benchmark, by descent, from Dubinin's bound.** -/
theorem rpow_le_house (hdub : ∀ β : K, DubininFor β) :
    ∀ (n : ℕ) (α : K), (Finset.univ.image fun σ : K →+* ℂ => (σ α).arg).card = n →
      α ≠ 0 → IsIntegral ℤ α → ¬ IsOfFinOrder α →
      (2 : ℝ) ^ ((1 : ℝ) / (4 * (n : ℝ))) ≤ house α := by
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    intro α hm hne0 hint hnru
    by_contra hcon
    push_neg at hcon
    have hnpos : 0 < n := by
      rw [← hm]
      exact card_arg_pos α
    obtain ⟨d, x, P₂, P₄, gs, hmp, hP₂, hP₄, hg0, hg2⟩ :=
      LeanEval.AlphaPolys.exists_alpha_data hint
    have hinjZC : Function.Injective (Int.castRingHom ℂ) := fun a b hab => by simpa using hab
    have hdd : d = (minpoly ℤ α).natDegree := by
      have h := congrArg Polynomial.natDegree hmp
      rw [Polynomial.natDegree_map_eq_of_injective hinjZC,
        Polynomial.natDegree_prod _ _ fun i _ => Polynomial.X_sub_C_ne_zero _] at h
      simp only [Polynomial.natDegree_X_sub_C, Finset.sum_const, Finset.card_univ,
        Fintype.card_fin, smul_eq_mul, mul_one] at h
      exact h.symm
    have hd : 0 < d := by
      rw [hdd]
      exact minpoly.natDegree_pos hint
    have hmon2 : P₂.Monic := by
      refine (Function.Injective.monic_map_iff hinjZC).mpr ?_
      rw [hP₂]
      exact monic_prod_X_sub_C (fun i => x i ^ 2) Finset.univ
    have hmon4 : P₄.Monic := by
      refine (Function.Injective.monic_map_iff hinjZC).mpr ?_
      rw [hP₄]
      exact monic_prod_X_sub_C (fun i => x i ^ 4) Finset.univ
    have hdegeq : P₄.natDegree = P₂.natDegree := by
      have h2 : P₂.natDegree = d := by
        rw [← Polynomial.natDegree_map_eq_of_injective hinjZC, hP₂,
          Polynomial.natDegree_prod _ _ fun i _ => Polynomial.X_sub_C_ne_zero _]
        simp only [Polynomial.natDegree_X_sub_C, Finset.sum_const, Finset.card_univ,
          Fintype.card_fin, smul_eq_mul, mul_one]
      have h4 : P₄.natDegree = d := by
        rw [← Polynomial.natDegree_map_eq_of_injective hinjZC, hP₄,
          Polynomial.natDegree_prod _ _ fun i _ => Polynomial.X_sub_C_ne_zero _]
        simp only [Polynomial.natDegree_X_sub_C, Finset.sum_const, Finset.card_univ,
          Fintype.card_fin, smul_eq_mul, mul_one]
      rw [h2, h4]
    by_cases hinj : Function.Injective fun i => x i ^ 2
    · -- main branch
      have hirr := LeanEval.P2Irreducible.irreducible_of_injective hint hd hmp hP₂ hinj
      obtain ⟨Mb, hMb, hbb, U, f, hUsub, hUo, hUcon, hU0, hfd, hbij, hf0, hd0, hc1⟩ :=
        hdub α hne0 hint hnru hm hcon x hmp
      exact hnru (isOfFinOrder_of_conformal hint hne0 hd hmp hP₂ hP₄ hmon2 hmon4 hdegeq hg0 hg2
        hirr hMb hbb hUsub hUo hUcon hU0 hfd hbij hf0 hd0 hc1)
    · -- descent branch
      set m' : ℕ := (Finset.univ.image fun σ : K →+* ℂ => (σ (α ^ 2)).arg).card with hm'
      have hhalf : 2 * m' ≤ n := by
        rw [← hm]
        exact LeanEval.DescentBranch.two_mul_card_le hint hne0 hmp hinj
      have hm'pos : 0 < m' := by
        rw [hm']
        exact card_arg_pos (α ^ 2)
      have hlt : m' < n := by omega
      have hsq := ih m' hlt (α ^ 2) rfl (pow_ne_zero 2 hne0) (hint.pow 2)
        (fun h => hnru (isOfFinOrder_of_sq h))
      -- transfer the exponent
      have hexp : (1 : ℝ) / (2 * (n : ℝ)) ≤ (1 : ℝ) / (4 * (m' : ℝ)) := by
        have h4 : (4 : ℝ) * (m' : ℝ) ≤ 2 * (n : ℝ) := by
          have : (2 : ℝ) * (m' : ℝ) ≤ (n : ℝ) := by exact_mod_cast hhalf
          linarith
        have hpos : (0 : ℝ) < 4 * (m' : ℝ) := by
          have : (0 : ℝ) < (m' : ℝ) := by exact_mod_cast hm'pos
          linarith
        exact one_div_le_one_div_of_le hpos h4
      have hstep : (2 : ℝ) ^ ((1 : ℝ) / (2 * (n : ℝ))) ≤ house (α ^ 2) :=
        le_trans (Real.rpow_le_rpow_of_exponent_le (by norm_num) hexp) hsq
      have hnR : (0 : ℝ) < (n : ℝ) := by exact_mod_cast hnpos
      exact absurd (LeanEval.Descent.rpow_le_house_of_sq hnR hstep) (not_le.mpr hcon)

end LeanEval.DescentInduction
