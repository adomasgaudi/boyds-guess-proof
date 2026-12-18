import Mathlib.Data.List.OfFn
import Boyd.Reciprocal.Branch
import Boyd.Reciprocal.Needle
import Boyd.Rows.Reciprocal.EvenReduction

namespace BoydClean.Reciprocal
open Polynomial
open scoped ComplexConjugate
noncomputable section

/-- Root multiplicities are retained, so that one may pair coincident endpoints. -/
structure CirclePairs (P : ℤ[X]) (E : Set ℂ) where
  n : ℕ
  a : Fin n → ℂ
  b : Fin n → ℂ
  u : Fin n → ℂ
  phase : ∀ i, u i ≠ 0
  cuts : ∀ i, pairCut (a i) (b i) (u i) ⊆ E
  endpoints : circleTips P = (List.ofFn a : Multiset ℂ) + (List.ofFn b : Multiset ℂ)

theorem eval_rts {Q : ℤ[X]} (hm : Q.Monic) (z : ℂ) :
    aeval z Q = ((rts Q).map (fun a => z - a)).prod := by
  rw [aeval_def, ← eval_map, map_complex_eq_prod hm, eval_multiset_prod, Multiset.map_map]
  simp

private theorem prod_ofFn_sub {n : ℕ} (a : Fin n → ℂ) (z : ℂ) :
    ((List.ofFn a : Multiset ℂ).map (fun w => z - w)).prod = ∏ i, (z - a i) := by
  rw [Multiset.map_coe, Multiset.prod_coe, List.map_ofFn, List.prod_ofFn]
  rfl

theorem pair_actual_tips {P Q R : ℤ[X]} {E : Set ℂ}
    (mq : Q.Monic) (mr : R.Monic)
    (hq : rts Q = (rts P).map (· ^ 2)) (hr : rts R = (rts P).map (· ^ 4))
    (hs : tips (rts P) = circleTips P + needleTips P +
      (needleTips P).map (fun w => (conj w)⁻¹))
    (p : CirclePairs P E)
    (hN : ∀ w ∈ needleTips P, pairCut w (conj w)⁻¹ 1 ⊆ E) :
    Nonempty (Pairing (Q * R) E) := by
  let l := (needleTips P).toList
  let t : Fin l.length → ℂ := l.get
  have ht (i : Fin l.length) : t i ∈ needleTips P := by
    have h : t i ∈ l := List.get_mem _ _
    simpa [l] using h
  have he : needleTips P = (List.ofFn t : Multiset ℂ) := by
    unfold t
    rw [List.ofFn_get, Multiset.coe_toList]
  refine ⟨⟨p.n + l.length, Fin.append p.a t, Fin.append p.b (fun i => (conj (t i))⁻¹),
    Fin.append p.u (fun _ => 1), ?_, ?_, ?_⟩⟩
  · intro i
    refine Fin.addCases ?_ ?_ i
    · intro j
      simpa using p.phase j
    · intro j
      simp
  · intro i
    refine Fin.addCases ?_ ?_ i
    · intro j
      simpa using p.cuts j
    · intro j
      simpa using hN _ (ht j)
  · intro z
    have ev : aeval z (Q * R) = ((tips (rts P)).map (fun w => z - w)).prod := by
      rw [map_mul, eval_rts mq, eval_rts mr, hq, hr, tips, Multiset.map_add, Multiset.prod_add]
    rw [ev, hs, p.endpoints, he, Multiset.map_coe, List.map_ofFn]
    simp only [Multiset.map_add, Multiset.prod_add, prod_ofFn_sub,
      Fin.prod_univ_add, Fin.append_left, Fin.append_right, Finset.prod_mul_distrib,
      Function.comp_apply]
    ring

end
end BoydClean.Reciprocal

#print axioms BoydClean.Reciprocal.pair_actual_tips
