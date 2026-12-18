import Mathlib.Data.List.OfFn
import GodelMonodromy.BoydClean.Reciprocal.Branch
import GodelMonodromy.BoydClean.Reciprocal.Needle
import GodelMonodromy.BoydClean.Rows.Reciprocal.EvenReduction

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

/-- It suffices to rule out non-even counterexamples in the small logarithmic
range. No parity or degree assumption occurs in the conclusion. -/
theorem descent
    (H : ∀ P : ℤ[X], Admissible P → Reciprocal P → P.comp (-X) ≠ P →
      (P.natDegree : ℝ) * Real.log (house P) ≤ 0.423 → False) :
    ∀ P : ℤ[X], Admissible P → Reciprocal P → BoydIneq plastic P := by
  suffices h : ∀ n : ℕ, ∀ P : ℤ[X], P.natDegree = n → Admissible P → Reciprocal P →
      ¬ (P.natDegree : ℝ) * Real.log (house P) ≤ 0.423 by
    intro P hP hr
    rw [boydIneq_iff_house hP]
    by_contra hb
    have hp := one_le_house hP
    have hl := Real.log_lt_log (pow_pos (by linarith : 0 < house P) _) (lt_of_not_ge hb)
    rw [Real.log_pow, Real.log_rpow plastic_pos] at hl
    exact h _ P rfl hP hr (by linarith [log_plastic_lt])
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    intro P hn hP hr hc
    by_cases he : P.comp (-X) = P
    · obtain ⟨R, hR⟩ := exists_expand_of_comp_neg_X_eq he
      rw [natDegree_mul_log_house_of_expand hP hR] at hc
      exact ih R.natDegree (hn ▸ natDegree_lt_of_expand hP hR) R rfl (hP.of_expand hR)
        (hr.of_expand hR) hc
    · exact H P hP hr he hc

end
end BoydClean.Reciprocal

#print axioms BoydClean.Reciprocal.pair_actual_tips
#print axioms BoydClean.Reciprocal.descent
