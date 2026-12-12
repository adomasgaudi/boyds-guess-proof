-- Vendored from github.com/mlgraham/lean-eval-dimitrov-submission, commit 661e66a9 (2026-08-27),
-- file dimitrov/Submission/Equalize.lean. Apache License 2.0 (see LICENSE in this folder).
-- Changes: import paths Submission.* -> Vendor.MlgrahamDimitrov.*; port fixes for Lean 4.36 are marked PORT.
import Vendor.MlgrahamDimitrov.CotRows
import Vendor.MlgrahamDimitrov.MaxMin

/-!
# At the optimum every arm is shortest

Putting the two halves together. At a configuration where `min_k L_k` is largest:

* if some arm were strictly longer than the shortest, the active arms would number fewer than the
  positions, so their derivative rows — cotangent rows — would be independent (`CotRows`);
* independent rows admit a direction raising all of them (`MaxMin.exists_mulVec_eq`);
* but no such direction can exist at a max-min point (`MaxMin.no_improving_direction`).

Hence the active set is everything: **all arms are equal**. This is the step that a fixed-point
theorem would otherwise be needed for, and it is what makes the equalised configuration reachable
without degree theory.
-/

open Matrix

namespace LeanEval.Equalize

/-- The derivative of arm `k` with respect to position `j`: `−(p j / 2) · cot((θ k − x j)/2)`. -/
noncomputable def row {n : ℕ} (p : Fin n → ℝ) (tip : ℝ) (x : Fin n → ℝ) (j : Fin n) : ℝ :=
  -(p j / 2) * (Real.cos ((tip - x j) / 2) / Real.sin ((tip - x j) / 2))

/-- **Every arm attains the minimum at a max-min configuration.** -/
theorem all_active {n : ℕ} {U : Set (Fin n → ℝ)} (hU : IsOpen U)
    {L : Fin n → (Fin n → ℝ) → ℝ} {f : Fin n → ((Fin n → ℝ) →L[ℝ] ℝ)}
    {θ p x : Fin n → ℝ} (hx : x ∈ U) {m : ℝ}
    (hp : ∀ j, 0 < p j)
    (hf : ∀ k (v : Fin n → ℝ), f k v = ∑ j, row p (θ k) x j * v j)
    (hderiv : ∀ k, HasFDerivAt (L k) (f k) x)
    (hmin : ∀ k, m ≤ L k x)
    (hmax : ∀ y ∈ U, ∃ k, L k y ≤ m)
    (hθ : Function.Injective fun k => Complex.exp ((θ k : ℂ) * Complex.I))
    (hxinj : Function.Injective fun j => Complex.exp ((x j : ℂ) * Complex.I))
    (hne : ∀ k j, Real.sin ((θ k - x j) / 2) ≠ 0) :
    ∀ k, L k x = m := by
  classical
  by_contra hcon
  push Not at hcon
  obtain ⟨k₀, hk₀⟩ := hcon
  set A : Finset (Fin n) := Finset.univ.filter (fun k => L k x = m) with hA
  have hk₀A : k₀ ∉ A := by simp [hA, hk₀]
  have hssub : A ⊂ Finset.univ :=
    ⟨Finset.subset_univ _, fun h => hk₀A (h (Finset.mem_univ _))⟩
  have hcard : Fintype.card {k // k ∈ A} < n := by
    have h1 := Finset.card_lt_card hssub
    simpa [Fintype.card_coe] using h1
  set M : Matrix {k // k ∈ A} (Fin n) ℝ := Matrix.of fun k j => row p (θ k.1) x j with hM
  have hindep : LinearIndependent ℝ M.row := by
    rw [Fintype.linearIndependent_iff]
    intro lam hlam
    have hj : ∀ j, ∑ i : {k // k ∈ A}, lam i * row p (θ i.1) x j = 0 := by
      intro j
      have h := congrFun hlam j
      simpa [hM, Matrix.row, Finset.sum_apply, smul_eq_mul] using h
    have hcot : ∀ j, ∑ i : {k // k ∈ A},
        lam i * (Real.cos ((θ i.1 - x j) / 2) / Real.sin ((θ i.1 - x j) / 2)) = 0 := by
      intro j
      have hpj : -(p j / 2) ≠ 0 := by
        have := hp j; intro h; nlinarith [this]
      have h1 : (-(p j / 2)) * ∑ i : {k // k ∈ A},
          lam i * (Real.cos ((θ i.1 - x j) / 2) / Real.sin ((θ i.1 - x j) / 2)) = 0 := by
        rw [Finset.mul_sum]
        rw [← hj j]
        refine Finset.sum_congr rfl fun i _ => ?_
        simp only [row]
        ring
      exact (mul_eq_zero.1 h1).resolve_left hpj
    exact CotRows.eq_zero_of_sum_cot (fun i : {k // k ∈ A} => θ i.1) x
      (fun a b hab => Subtype.ext (hθ hab)) hxinj (fun i j => hne i.1 j) hcard lam hcot
  obtain ⟨v, hv⟩ := MaxMin.exists_mulVec_eq M hindep (fun _ => 1)
  refine MaxMin.no_improving_direction hU hx hderiv hmin hmax v ?_
  intro k hk
  have hkA : k ∈ A := by simp [hA, hk]
  have h1 := congrFun hv ⟨k, hkA⟩
  rw [hf]
  have : ∑ j, row p (θ k) x j * v j = 1 := by
    simpa [hM, Matrix.mulVec, dotProduct] using h1
  rw [this]
  norm_num

end LeanEval.Equalize
