import GodelMonodromy.BoydClean.Rows.Reciprocal.EvenReduction
import GodelMonodromy.BoydClean.Rows.Reciprocal.DimitrovIrrational
import Vendor.MlgrahamDimitrov.ModFourCongruence
import Vendor.MlgrahamDimitrov.SqrtIntegrality

namespace BoydClean.Reciprocal

open Polynomial

noncomputable section

theorem palindromic_even {P : ℤ[X]} (hP : Admissible P) (h : Reciprocal P) :
    P.reverse = P ∧ Even P.natDegree := by
  have he (x : ℂ) [Invertible x] :
      aeval (⅟x) P.reverse * x ^ P.natDegree = aeval x P :=
    eval₂_reverse_mul_pow (algebraMap ℤ ℂ) x P
  have hrev : P.reverse = P := by
    rcases h with hp | hn
    · exact hp
    · let _ : Invertible (1 : ℂ) := invertibleOfNonzero one_ne_zero
      have h1 := he 1
      simp only [invOf_eq_inv, inv_one, hn, map_neg, one_pow, mul_one] at h1
      exact False.elim (hP.root_pow_ne_one (α := 1) (by linear_combination -h1 / 2)
        (n := 1) one_pos (by simp))
  refine ⟨hrev, ?_⟩
  by_contra hn
  let _ : Invertible (-1 : ℂ) := invertibleOfNonzero (by norm_num)
  have hm := he (-1)
  rw [hrev, (Nat.not_even_iff_odd.mp hn).neg_one_pow] at hm
  simp only [invOf_eq_inv, inv_neg, inv_one, mul_neg_one] at hm
  exact hP.root_pow_ne_one (α := -1) (by linear_combination -hm / 2)
    (n := 2) two_pos (by norm_num)

theorem reverse_neg_arg {P : ℤ[X]} (hp : P.reverse = P) (hd : Even P.natDegree) :
    (P.comp (-X)).reverse = P.comp (-X) := by
  ext n
  have he : (P.comp (-X)).natDegree = P.natDegree := by rw [natDegree_comp]; simp
  rw [coeff_reverse, he, coeff_comp_neg_X, coeff_comp_neg_X, ← coeff_reverse, hp]
  by_cases hn : n ≤ P.natDegree
  · have eq : (-1 : ℤ) ^ (P.natDegree - n) * (-1) ^ n = 1 := by
      rw [← pow_add, Nat.sub_add_cancel hn, hd.neg_one_pow]
    rw [revAt_le hn, show (-1 : ℤ) ^ (P.natDegree - n) = (-1) ^ n by
      calc
        _ = (-1 : ℤ) ^ (P.natDegree - n) * ((-1) ^ n * (-1) ^ n) := by
          rw [← mul_pow]; norm_num
        _ = _ := by rw [← mul_assoc, eq, one_mul]]
  · rw [coeff_eq_zero_of_natDegree_lt (lt_of_not_ge hn), mul_zero, mul_zero]


private theorem integral_of_congr {Q R : ℤ[X]} (hq : Q.coeff 0 = 1) (hr : R.coeff 0 = 1)
    (hc : ∀ i, (4 : ℤ) ∣ R.coeff i - Q.coeff i) :
    ∃ g : PowerSeries ℤ, PowerSeries.constantCoeff g = 1 ∧ g ^ 2 = ↑(Q * R) := by
  let W := PowerSeries.mk fun i => (R.coeff i - Q.coeff i) / 4
  have hw : (R : PowerSeries ℤ) - ↑Q = 4 * W := by
    ext i
    rw [show (4 : PowerSeries ℤ) = PowerSeries.C 4 by simp, PowerSeries.coeff_C_mul,
      map_sub, Polynomial.coeff_coe, Polynomial.coeff_coe, PowerSeries.coeff_mk]
    exact (Int.mul_ediv_cancel' (hc i)).symm
  have hw0 : PowerSeries.constantCoeff W = 0 := by
    rw [← PowerSeries.coeff_zero_eq_constantCoeff_apply, PowerSeries.coeff_mk, hq, hr]
    norm_num
  have hq0 : PowerSeries.constantCoeff (Q : PowerSeries ℤ) = 1 := by
    rw [← PowerSeries.coeff_zero_eq_constantCoeff_apply, Polynomial.coeff_coe, hq]
  obtain ⟨g, hg, hg0⟩ := Submission.exists_sq_eq_of_sq_add_four_mul ↑Q (↑Q * W) hq0
    (by rw [map_mul, hw0, mul_zero])
  refine ⟨g, hg0, ?_⟩
  rw [hg, Polynomial.coe_mul]
  linear_combination -(Q : PowerSeries ℤ) * hw

private theorem degree_prod {P : ℤ[X]} {d : ℕ} {a : Fin d → ℂ}
    (h : P.map (Int.castRingHom ℂ) = ∏ i, (X - C (a i))) :
    P.natDegree = d := by
  rw [← natDegree_map_eq_of_injective (Int.castRingHom ℂ).injective_int, h,
    Polynomial.natDegree_prod _ _ fun i _ => X_sub_C_ne_zero _]
  simp

private theorem graeffe_prod {P Q : ℤ[X]} {d : ℕ} (a : Fin d → ℂ) (hd : Even d)
    (hp : P.map (Int.castRingHom ℂ) = ∏ i, (X - C (a i)))
    (hq : Q.map (Int.castRingHom ℂ) = ∏ i, (X - C (a i ^ 2))) :
    expand ℤ 2 Q = P * P.comp (-X) := by
  apply map_injective (Int.castRingHom ℂ) (Int.castRingHom ℂ).injective_int
  rw [map_expand, hq, map_prod, Polynomial.map_mul, map_comp, hp, Polynomial.map_neg,
    map_X, prod_comp, ← Finset.prod_mul_distrib]
  calc
    _ = ∏ i, -((X - C (a i)) * ((X - C (a i)).comp (-X))) := by
      refine Finset.prod_congr rfl fun i _ => ?_
      rw [expand_X_sub_C rfl, sub_comp, X_comp, C_comp, C_neg]
      ring
    _ = _ := by rw [Finset.prod_neg, Finset.card_univ, Fintype.card_fin, hd.neg_one_pow, one_mul]

private theorem palindromic_graeffe {P Q : ℤ[X]} (hp : P.reverse = P)
    (hd : Even P.natDegree) (hq : expand ℤ 2 Q = P * P.comp (-X)) : Q.reverse = Q := by
  apply expand_injective two_pos
  rw [← reverse_expand two_pos, hq, reverse_mul_of_domain, reverse_neg_arg hp hd, hp]

private theorem get_map {α β : Type} (l : List α) (f : α → β) :
    (List.ofFn fun i : Fin l.length => f (l.get i)) = l.map f := by simp

theorem exists_integral_graeffe {P : ℤ[X]} (hP : Admissible P) (h : Reciprocal P) :
    ∃ Q R : ℤ[X], IsGraeffe P Q ∧ IsGraeffe Q R ∧ Q.Monic ∧ R.Monic ∧
      Q.natDegree = P.natDegree ∧ R.natDegree = P.natDegree ∧
      Q.reverse = Q ∧ R.reverse = R ∧
      rts Q = (rts P).map (· ^ 2) ∧ rts R = (rts P).map (· ^ 4) ∧ ∃ g : PowerSeries ℤ,
        PowerSeries.constantCoeff g = 1 ∧ g ^ 2 = ↑(Q * R) := by
  classical
  obtain ⟨hp, he⟩ := palindromic_even hP h
  let l := (rts P).toList
  let x := fun i : Fin l.length => l.get i
  have hx : P.map (Int.castRingHom ℂ) = ∏ i, (X - C (x i)) := by
    change P.map (algebraMap ℤ ℂ) = _
    rw [map_complex_eq_prod hP.monic, ← List.prod_ofFn]
    have hl : (List.ofFn fun i : Fin l.length => X - C (x i)) =
        l.map (fun a => X - C a) := get_map l (fun a => X - C a)
    rw [hl, ← Multiset.prod_coe, ← Multiset.map_coe, Multiset.coe_toList]
  have hrts (U : ℤ[X]) (k : ℕ)
      (hu : U.map (Int.castRingHom ℂ) = ∏ i, (X - C (x i ^ k))) :
      rts U = (rts P).map (· ^ k) := by
    change (U.map (Int.castRingHom ℂ)).roots = _
    have hl := get_map l (fun a => X - C (a ^ k))
    rw [hu, ← List.prod_ofFn, hl, ← Multiset.prod_coe, ← Multiset.map_coe, Multiset.coe_toList]
    rw [← roots_multiset_prod_X_sub_C ((rts P).map (· ^ k)), Multiset.map_map]
    rfl
  obtain ⟨Q, R, hQ, hR, hc⟩ := Submission.exists_int_polys_pow_four_two_congr x
    (Submission.aeval_esymm_mem_range_of_map_eq_prod x P hx)
  have he' : Even l.length := degree_prod hx ▸ he
  have h2 := graeffe_prod x he' hx hQ
  have h4 := graeffe_prod (fun i => x i ^ 2) he' hQ (Q := R) (by
    simp only [← pow_mul]; exact hR)
  have dq := degree_prod hQ
  have dr := degree_prod hR
  have mq : Q.Monic := by
    apply (Function.Injective.monic_map_iff (Int.castRingHom ℂ).injective_int).mpr
    rw [hQ]
    exact monic_prod_X_sub_C _ _
  have mr : R.Monic := by
    apply (Function.Injective.monic_map_iff (Int.castRingHom ℂ).injective_int).mpr
    rw [hR]
    exact monic_prod_X_sub_C _ _
  have rq := palindromic_graeffe hp he h2
  have rr := palindromic_graeffe rq (by rw [dq]; exact he') h4
  refine ⟨Q, R, ⟨1, Or.inl rfl, by simpa using h2⟩, ⟨1, Or.inl rfl, by simpa using h4⟩,
    mq, mr, dq.trans (degree_prod hx).symm, dr.trans (degree_prod hx).symm, rq, rr, hrts Q 2 hQ, hrts R 4 hR, ?_⟩
  exact integral_of_congr (by rw [← rq, coeff_zero_reverse, mq.leadingCoeff])
    (by rw [← rr, coeff_zero_reverse, mr.leadingCoeff]) hc

#print axioms palindromic_even
#print axioms exists_integral_graeffe

end
end BoydClean.Reciprocal

