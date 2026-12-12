-- Vendored from github.com/mlgraham/lean-eval-dimitrov-submission, commit 661e66a9 (2026-08-27),
-- file dimitrov/Submission/CotIndep.lean. Apache License 2.0 (see LICENSE in this folder).
-- Changes: import paths Submission.* -> Vendor.MlgrahamDimitrov.*; port fixes for Lean 4.36 are marked PORT.
import Mathlib

/-!
# Cotangent rows over a proper subset are independent

The first-order condition at a max-min configuration involves the matrix

```
M_{k j} = − (p j / 2) · cot ((θ*_k − ψ_j) / 2),
```

whose rows are indexed by **arms** (through their tips `θ*_k`) and whose columns are indexed by the
**positions** `ψ_j`. What the equalisation argument needs is that any set of *fewer than* `n` rows is
linearly independent — then a direction improving all of them exists, and a configuration where some
arm is strictly shortest cannot be optimal.

The proof is a root count, not a determinant. In the circle variable `w = e^{i x}`,

```
cot ((θ − x)/2) = i · (ω + w) / (ω − w),      ω = e^{iθ},
```

so a vanishing combination of rows says that the polynomial

```
P(w) = Σ_k λ_k (ω_k + w) ∏_{m ≠ k} (ω_m − w)
```

vanishes at all `n` points `w_j = e^{i ψ_j}`. Its degree is at most the number of rows, so fewer
rows than points forces `P = 0`; evaluating at `ω_k` — where every other term dies, because the
factor `ω_k − w` appears in it — then forces `λ_k = 0`.

Nothing here is analytic: no total positivity, no Cauchy determinant, no degree theory.
-/

open Polynomial

namespace LeanEval.CotIndep

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- The interpolating polynomial `P(w) = Σ_k λ_k (ω_k + w) ∏_{m ≠ k} (ω_m − w)`. -/
noncomputable def poly (ω lam : ι → ℂ) : ℂ[X] :=
  ∑ k, C (lam k) * ((C (ω k) + X) * ∏ m ∈ Finset.univ.erase k, (C (ω m) - X))

lemma natDegree_poly_le (ω lam : ι → ℂ) :
    (poly ω lam).natDegree ≤ Fintype.card ι := by
  refine natDegree_sum_le_of_forall_le _ _ fun k _ => ?_
  have hk : 1 ≤ Fintype.card ι := Fintype.card_pos_iff.2 ⟨k⟩
  have h1 : ((C (ω k) + X : ℂ[X])).natDegree ≤ 1 := by
    refine (natDegree_add_le _ _).trans ?_
    simp
  have h2 : (∏ m ∈ Finset.univ.erase k, (C (ω m) - X : ℂ[X])).natDegree
      ≤ Fintype.card ι - 1 := by
    refine le_trans (Polynomial.natDegree_prod_le _ _) ?_
    have : ∀ m ∈ Finset.univ.erase k, ((C (ω m) - X : ℂ[X])).natDegree ≤ 1 := by
      intro m _
      refine (natDegree_sub_le _ _).trans ?_
      simp
    refine (Finset.sum_le_sum this).trans ?_
    simp [Finset.card_erase_of_mem]
  refine (natDegree_C_mul_le _ _).trans ?_
  refine (natDegree_mul_le).trans ?_
  omega

lemma eval_poly (ω lam : ι → ℂ) (z : ℂ) :
    (poly ω lam).eval z
      = ∑ k, lam k * (ω k + z) * ∏ m ∈ Finset.univ.erase k, (ω m - z) := by
  simp [poly, eval_finsetSum, eval_prod, mul_assoc]

/-- **Evaluating at a node kills every other term.** -/
lemma eval_poly_at (ω lam : ι → ℂ) (k : ι) :
    (poly ω lam).eval (ω k)
      = lam k * (ω k + ω k) * ∏ m ∈ Finset.univ.erase k, (ω m - ω k) := by
  rw [eval_poly]
  refine Finset.sum_eq_single k (fun b _ hbk => ?_) (fun h => absurd (Finset.mem_univ k) h)
  have hk : k ∈ Finset.univ.erase b := Finset.mem_erase.2 ⟨fun h => hbk h.symm, Finset.mem_univ k⟩
  have : ∏ m ∈ Finset.univ.erase b, (ω m - ω k) = 0 :=
    Finset.prod_eq_zero hk (by simp)
  rw [this, mul_zero]

/-- **The independence statement, in polynomial form.**

If a combination of the rows vanishes at `n` distinct nodes and there are fewer rows than nodes,
the combination is trivial. -/
theorem eq_zero_of_forall_eval {n : ℕ} (ω lam : ι → ℂ) (hinj : Function.Injective ω)
    (hω0 : ∀ k, ω k ≠ 0) (w : Fin n → ℂ) (hw : Function.Injective w)
    (hcard : Fintype.card ι < n)
    (h : ∀ j, ∑ k, lam k * (ω k + w j) * ∏ m ∈ Finset.univ.erase k, (ω m - w j) = 0) :
    ∀ k, lam k = 0 := by
  have hP : poly ω lam = 0 := by
    refine eq_zero_of_natDegree_lt_card_of_eval_eq_zero _ hw (fun j => ?_) ?_
    · rw [eval_poly]; exact h j
    · simpa using lt_of_le_of_lt (natDegree_poly_le ω lam) (by simpa using hcard)
  intro k
  have := eval_poly_at ω lam k
  rw [hP] at this
  simp only [eval_zero] at this
  have hprod : (∏ m ∈ Finset.univ.erase k, (ω m - ω k)) ≠ 0 := by
    refine Finset.prod_ne_zero_iff.2 fun m hm => ?_
    have := (Finset.mem_erase.1 hm).1
    exact sub_ne_zero.2 fun hEq => this (hinj hEq)
  have h2 : ω k + ω k ≠ 0 := by
    intro hEq
    exact hω0 k (by linear_combination hEq / 2)
  rcases mul_eq_zero.1 this.symm with h' | h'
  · rcases mul_eq_zero.1 h' with h'' | h''
    · exact h''
    · exact absurd h'' h2
  · exact absurd h' hprod

end LeanEval.CotIndep
