-- Vendored from github.com/mlgraham/lean-eval-dimitrov-submission, commit 661e66a9 (2026-08-27),
-- file dimitrov/Submission/DescentBranch.lean. Apache License 2.0 (see LICENSE in this folder).
-- Changes: import paths Submission.* -> Vendor.MlgrahamDimitrov.*; port fixes for Lean 4.36 are marked PORT.
import Mathlib
import Vendor.MlgrahamDimitrov.P2Irreducible
import Vendor.MlgrahamDimitrov.NegClosed
import Vendor.MlgrahamDimitrov.ArgHalving

/-!
# The descent branch: when the squares collide

If `P₂` is *not* irreducible then two conjugates share a square, hence differ by a sign, and
`NegClosed` propagates that to the whole conjugate set. `ArgHalving` then halves the argument count,
which is exactly what `Descent.rpow_le_house_of_sq` consumes.

The conjugates are distinct because the minimal polynomial is separable in characteristic zero —
that is the only place separability is used in the whole development.
-/

open Polynomial

namespace LeanEval.DescentBranch

variable {K : Type*} [Field K] [NumberField K]

/-- The enumeration of the conjugates is injective. -/
theorem injective_roots {α : K} (hα : IsIntegral ℤ α) {d : ℕ} {x : Fin d → ℂ}
    (hmp : (minpoly ℤ α).map (Int.castRingHom ℂ) = ∏ i, (Polynomial.X - Polynomial.C (x i))) :
    Function.Injective x := by
  classical
  have hint : IsIntegral ℚ α := hα.tower_top
  have hmapeq : (minpoly ℚ α).map (algebraMap ℚ ℂ)
      = ∏ i, (Polynomial.X - Polynomial.C (x i)) := by
    rw [minpoly.isIntegrallyClosed_eq_field_fractions' ℚ hα, Polynomial.map_map, ← hmp]
    congr 1
  have hsep : ((minpoly ℚ α).map (algebraMap ℚ ℂ)).Separable :=
    ((minpoly.irreducible hint).separable).map
  have hnodup : ((minpoly ℚ α).map (algebraMap ℚ ℂ)).roots.Nodup :=
    Polynomial.nodup_roots hsep
  have hprodeq : (∏ i, (Polynomial.X - Polynomial.C (x i)))
      = ((Multiset.map x Finset.univ.val).map fun a => Polynomial.X - Polynomial.C a).prod := by
    rw [Finset.prod_eq_multiset_prod, Multiset.map_map]
    rfl
  have hroots : ((minpoly ℚ α).map (algebraMap ℚ ℂ)).roots
      = Multiset.map x Finset.univ.val := by
    rw [hmapeq, hprodeq, Polynomial.roots_multiset_prod_X_sub_C]
  rw [hroots] at hnodup
  have := Multiset.nodup_map_iff_inj_on (Finset.univ.nodup) |>.mp hnodup
  intro i j hij
  exact this i (Finset.mem_univ i) j (Finset.mem_univ j) hij

/-- **The descent branch.** If two conjugates share a square, every conjugate's negative is a
conjugate. -/
theorem exists_neg_embedding {α : K} (hα : IsIntegral ℤ α) {d : ℕ} {x : Fin d → ℂ}
    (hmp : (minpoly ℤ α).map (Int.castRingHom ℂ) = ∏ i, (Polynomial.X - Polynomial.C (x i)))
    (hninj : ¬ Function.Injective fun i => x i ^ 2) :
    ∀ σ : K →+* ℂ, ∃ τ : K →+* ℂ, τ α = -(σ α) := by
  classical
  have hint : IsIntegral ℚ α := hα.tower_top
  have hxinj : Function.Injective x := injective_roots hα hmp
  -- two conjugates with the same square differ by a sign
  obtain ⟨i, j, hsq, hne⟩ : ∃ i j : Fin d, x i ^ 2 = x j ^ 2 ∧ i ≠ j := by
    by_contra hcon
    push_neg at hcon
    exact hninj fun i j hij => hcon i j hij
  have hxne : x i ≠ x j := fun h => hne (hxinj h)
  have hnegj : x j = -(x i) := by
    have hfac : (x i - x j) * (x i + x j) = 0 := by linear_combination hsq
    rcases mul_eq_zero.mp hfac with h | h
    · exact absurd (sub_eq_zero.mp h) hxne
    · exact eq_neg_of_add_eq_zero_right h
  -- the minimal polynomial vanishes at each conjugate and at its negative
  have hmapeq : (minpoly ℚ α).map (algebraMap ℚ ℂ)
      = ∏ k, (Polynomial.X - Polynomial.C (x k)) := by
    rw [minpoly.isIntegrallyClosed_eq_field_fractions' ℚ hα, Polynomial.map_map, ← hmp]
    congr 1
  have hrooteq : ∀ k : Fin d, (Polynomial.aeval (x k)) (minpoly ℚ α) = 0 := by
    intro k
    rw [Polynomial.aeval_def, ← Polynomial.eval_map, hmapeq, Polynomial.eval_prod]
    refine Finset.prod_eq_zero (Finset.mem_univ k) ?_
    simp
  have hnegroot : ∀ z : ℂ, (Polynomial.aeval z) (minpoly ℚ α) = 0 →
      (Polynomial.aeval (-z)) (minpoly ℚ α) = 0 := by
    intro z hz
    refine LeanEval.NegClosed.aeval_neg_eq_zero (minpoly.irreducible hint) (minpoly.monic hint)
      (x := x i) ?_ (hrooteq i) hz
    rw [← hnegj]
    exact hrooteq j
  -- transport along the embeddings
  intro σ
  have hσroot : (Polynomial.aeval (σ α)) (minpoly ℚ α) = 0 := by
    have : (σ.toRatAlgHom) α = σ α := rfl
    rw [← this, Polynomial.aeval_algHom_apply, minpoly.aeval, map_zero]
  have hmem : -(σ α) ∈ (minpoly ℚ α).rootSet ℂ := by
    rw [Polynomial.mem_rootSet]
    exact ⟨minpoly.ne_zero hint, hnegroot _ hσroot⟩
  rw [← NumberField.Embeddings.range_eval_eq_rootSet_minpoly K ℂ α] at hmem
  obtain ⟨τ, hτ⟩ := hmem
  exact ⟨τ, hτ⟩

/-- **The halving, in the descent branch.** -/
theorem two_mul_card_le {α : K} (hα : IsIntegral ℤ α) (hα0 : α ≠ 0) {d : ℕ} {x : Fin d → ℂ}
    (hmp : (minpoly ℤ α).map (Int.castRingHom ℂ) = ∏ i, (Polynomial.X - Polynomial.C (x i)))
    (hninj : ¬ Function.Injective fun i => x i ^ 2) :
    2 * (Finset.univ.image fun σ : K →+* ℂ => (σ (α ^ 2)).arg).card
      ≤ (Finset.univ.image fun σ : K →+* ℂ => (σ α).arg).card :=
  LeanEval.ArgHalving.two_mul_card_image_arg_sq_le α hα0 (exists_neg_embedding hα hmp hninj)

end LeanEval.DescentBranch
