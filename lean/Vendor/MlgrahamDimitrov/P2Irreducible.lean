-- Vendored from github.com/mlgraham/lean-eval-dimitrov-submission, commit 661e66a9 (2026-08-27),
-- file dimitrov/Submission/P2Irreducible.lean. Apache License 2.0 (see LICENSE in this folder).
-- Changes: import paths Submission.* -> Vendor.MlgrahamDimitrov.*; port fixes for Lean 4.36 are marked PORT.
import Mathlib

/-!
# When the squares are distinct, `P₂` is irreducible

The descent splits on whether `P₂ = ∏(X − xᵢ²)` is irreducible over `ℚ`. This file settles the
main branch: **if the squares of the conjugates are pairwise distinct, `P₂` is the minimal
polynomial of `α²`, hence irreducible.**

Both directions of the degree count are short. `α²` is a root of `P₂` (evaluate through an
embedding), so `minpoly ℚ (α²) ∣ P₂` and its degree is at most `d`. Conversely every `xᵢ²` is a root
of `minpoly ℚ (α²)` — each `xᵢ` is `σ α` for some embedding — and if the `xᵢ²` are distinct that is
`d` distinct roots, so the degree is at least `d`. Equal degrees and monicity finish it.
-/

open Polynomial

namespace LeanEval.P2Irreducible

variable {K : Type*} [Field K] [NumberField K]

/-- Every root of the minimal polynomial is the image of `α` under some embedding. -/
theorem exists_embedding_eq {α : K} (hα : IsIntegral ℤ α) {d : ℕ} {x : Fin d → ℂ}
    (hmp : (minpoly ℤ α).map (Int.castRingHom ℂ) = ∏ i, (Polynomial.X - Polynomial.C (x i)))
    (i : Fin d) : ∃ σ : K →+* ℂ, σ α = x i := by
  have hint : IsIntegral ℚ α := hα.tower_top
  have hmapeq : (minpoly ℚ α).map (algebraMap ℚ ℂ)
      = ∏ i, (Polynomial.X - Polynomial.C (x i)) := by
    rw [minpoly.isIntegrallyClosed_eq_field_fractions' ℚ hα, Polynomial.map_map, ← hmp]
    congr 1
  have hroot : (Polynomial.aeval (x i)) (minpoly ℚ α) = 0 := by
    rw [Polynomial.aeval_def, ← Polynomial.eval_map, hmapeq, Polynomial.eval_prod]
    refine Finset.prod_eq_zero (Finset.mem_univ i) ?_
    simp
  have hmem : x i ∈ (minpoly ℚ α).rootSet ℂ := by
    rw [Polynomial.mem_rootSet]
    exact ⟨minpoly.ne_zero hint, hroot⟩
  have hrange := NumberField.Embeddings.range_eval_eq_rootSet_minpoly K ℂ α
  rw [← hrange] at hmem
  obtain ⟨σ, hσ⟩ := hmem
  exact ⟨σ, hσ⟩

/-- **The main branch of the descent.** -/
theorem irreducible_of_injective {α : K} (hα : IsIntegral ℤ α) {d : ℕ} (hd : 0 < d)
    {x : Fin d → ℂ} {P₂ : ℤ[X]}
    (hmp : (minpoly ℤ α).map (Int.castRingHom ℂ) = ∏ i, (Polynomial.X - Polynomial.C (x i)))
    (hP₂ : P₂.map (Int.castRingHom ℂ) = ∏ i, (Polynomial.X - Polynomial.C (x i ^ 2)))
    (hinj : Function.Injective fun i => x i ^ 2) :
    Irreducible (P₂.map (Int.castRingHom ℚ)) := by
  classical
  have hintα : IsIntegral ℚ α := hα.tower_top
  have hint2 : IsIntegral ℚ (α ^ 2) := hintα.pow 2
  set Q : ℚ[X] := P₂.map (Int.castRingHom ℚ) with hQ
  have hinjZC : Function.Injective (Int.castRingHom ℂ) := fun a b hab => by simpa using hab
  have hinjZQ : Function.Injective (Int.castRingHom ℚ) := fun a b hab => by simpa using hab
  have hinjQC : Function.Injective (algebraMap ℚ ℂ) := (algebraMap ℚ ℂ).injective
  -- `Q` maps to the same product over `ℂ`
  have hQC : Q.map (algebraMap ℚ ℂ) = ∏ i, (Polynomial.X - Polynomial.C (x i ^ 2)) := by
    rw [hQ, Polynomial.map_map, ← hP₂]
    congr 1
  have hQmonic : Q.Monic := by
    refine (Function.Injective.monic_map_iff hinjQC).mpr ?_
    rw [hQC]
    exact monic_prod_X_sub_C (fun i => x i ^ 2) Finset.univ
  have hQdeg : Q.natDegree = d := by
    rw [← Polynomial.natDegree_map_eq_of_injective hinjQC, hQC,
      Polynomial.natDegree_prod _ _ fun i _ => Polynomial.X_sub_C_ne_zero _]
    simp only [Polynomial.natDegree_X_sub_C, Finset.sum_const, Finset.card_univ,
      Fintype.card_fin, smul_eq_mul, mul_one]
  -- `α²` is a root of `Q`
  obtain ⟨σ₀, hσ₀⟩ := exists_embedding_eq hα hmp ⟨0, hd⟩
  have hroot : (Polynomial.aeval (α ^ 2)) Q = 0 := by
    have hσ : σ₀ ((Polynomial.aeval (α ^ 2)) Q) = 0 := by
      show σ₀.toRatAlgHom ((Polynomial.aeval (α ^ 2)) Q) = 0
      rw [← Polynomial.aeval_algHom_apply σ₀.toRatAlgHom]
      have : (σ₀.toRatAlgHom) (α ^ 2) = (x ⟨0, hd⟩) ^ 2 := by
        show σ₀ (α ^ 2) = (x ⟨0, hd⟩) ^ 2
        rw [map_pow, hσ₀]
      rw [this, Polynomial.aeval_def, ← Polynomial.eval_map]
      show Polynomial.eval ((x ⟨0, hd⟩) ^ 2) (Q.map (algebraMap ℚ ℂ)) = 0
      rw [hQC, Polynomial.eval_prod]
      refine Finset.prod_eq_zero (Finset.mem_univ ⟨0, hd⟩) ?_
      simp
    exact (map_eq_zero_iff σ₀ σ₀.injective).mp hσ
  -- the minimal polynomial of `α²` divides `Q`
  have hdvd : minpoly ℚ (α ^ 2) ∣ Q := minpoly.dvd ℚ (α ^ 2) hroot
  have hQne : Q ≠ 0 := hQmonic.ne_zero
  have hle : (minpoly ℚ (α ^ 2)).natDegree ≤ d := by
    rw [← hQdeg]
    exact Polynomial.natDegree_le_of_dvd hdvd hQne
  -- every `xᵢ²` is a root of the minimal polynomial, and they are distinct
  have hroots : ∀ i : Fin d, (Polynomial.aeval (x i ^ 2)) (minpoly ℚ (α ^ 2)) = 0 := by
    intro i
    obtain ⟨σ, hσ⟩ := exists_embedding_eq hα hmp i
    have hx : (σ.toRatAlgHom) (α ^ 2) = x i ^ 2 := by
      show σ (α ^ 2) = x i ^ 2
      rw [map_pow, hσ]
    rw [← hx, Polynomial.aeval_algHom_apply, minpoly.aeval, map_zero]
  have hge : d ≤ (minpoly ℚ (α ^ 2)).natDegree := by
    have hsub : (Finset.univ.image fun i => x i ^ 2) ⊆
        ((minpoly ℚ (α ^ 2)).map (algebraMap ℚ ℂ)).roots.toFinset := by
      intro z hz
      obtain ⟨i, -, rfl⟩ := Finset.mem_image.mp hz
      rw [Multiset.mem_toFinset,
        Polynomial.mem_roots (Polynomial.map_ne_zero (minpoly.ne_zero hint2))]
      have h := hroots i
      rw [Polynomial.aeval_def, ← Polynomial.eval_map] at h
      exact h
    have hcard : d = (Finset.univ.image fun i => x i ^ 2).card := by
      rw [Finset.card_image_of_injective _ hinj, Finset.card_univ, Fintype.card_fin]
    rw [hcard]
    calc (Finset.univ.image fun i => x i ^ 2).card
        ≤ ((minpoly ℚ (α ^ 2)).map (algebraMap ℚ ℂ)).roots.toFinset.card :=
          Finset.card_le_card hsub
      _ ≤ Multiset.card ((minpoly ℚ (α ^ 2)).map (algebraMap ℚ ℂ)).roots :=
          Multiset.toFinset_card_le _
      _ ≤ ((minpoly ℚ (α ^ 2)).map (algebraMap ℚ ℂ)).natDegree :=
          Polynomial.card_roots' _
      _ = (minpoly ℚ (α ^ 2)).natDegree :=
          Polynomial.natDegree_map_eq_of_injective hinjQC _
  -- so `Q` is the minimal polynomial
  have hdegeq : (minpoly ℚ (α ^ 2)).natDegree = Q.natDegree := by omega
  have hQeq : Q = minpoly ℚ (α ^ 2) :=
    (Polynomial.eq_of_monic_of_dvd_of_natDegree_le (minpoly.monic hint2) hQmonic hdvd
      (le_of_eq hdegeq.symm))
  rw [hQeq]
  exact minpoly.irreducible hint2

end LeanEval.P2Irreducible
