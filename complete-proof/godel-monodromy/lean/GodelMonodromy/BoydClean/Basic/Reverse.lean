import Mathlib.Algebra.Polynomial.Reverse
import Mathlib.Algebra.Polynomial.Expand
import Mathlib.RingTheory.Polynomial.Content

namespace BoydClean

open Polynomial

theorem reverse_map_of_injective {R S : Type*} [Semiring R] [Semiring S] (f : R →+* S)
    (hf : Function.Injective f) (p : R[X]) : (p.map f).reverse = p.reverse.map f := by
  ext n
  simp [coeff_reverse, coeff_map, natDegree_map_eq_of_injective hf]

theorem reverse_X_sub_C {K : Type*} [Field K] (a : K) :
    (X - C a : K[X]).reverse = 1 - C a * X := by
  rw [sub_eq_add_neg, ← C_neg, reverse_add_C, natDegree_X, pow_one, C_neg]
  have hX : (X : K[X]).reverse = 1 := by
    have h := reverse_mul_X (1 : K[X])
    rw [one_mul] at h
    rw [h, ← C_1, reverse_C]
  rw [hX]
  ring

theorem reverse_prod_X_sub_C {K : Type*} [Field K] (s : Multiset K) :
    ((s.map fun a => (X - C a : K[X])).prod).reverse =
      (s.map fun a => (1 - C a * X : K[X])).prod := by
  induction s using Multiset.induction_on with
  | empty => simpa using reverse_C (1 : K)
  | cons a s ih =>
    rw [Multiset.map_cons, Multiset.prod_cons, reverse_mul_of_domain, ih, reverse_X_sub_C,
      Multiset.map_cons, Multiset.prod_cons]

theorem natDegree_reverse_of_coeff_zero_ne_zero {R : Type*} [Semiring R] {P : R[X]}
    (h0 : P.coeff 0 ≠ 0) :
    P.reverse.natDegree = P.natDegree := by
  rw [reverse_natDegree, natTrailingDegree_eq_zero.mpr (Or.inr h0), Nat.sub_zero]

theorem reverse_reverse_of_coeff_zero_ne_zero {R : Type*} [Semiring R] {P : R[X]}
    (h0 : P.coeff 0 ≠ 0) :
    P.reverse.reverse = P := by
  ext n
  rw [coeff_reverse, coeff_reverse, natDegree_reverse_of_coeff_zero_ne_zero h0, revAt_invol]

theorem irreducible_reverse {R : Type*} [CommRing R] [IsDomain R] {P : R[X]} (hirr : Irreducible P)
    (hlead : IsUnit P.leadingCoeff) (h0 : P.coeff 0 ≠ 0) : Irreducible P.reverse := by
  have hdeg := natDegree_reverse_of_coeff_zero_ne_zero h0
  have hc0 : IsUnit (P.reverse.coeff 0) := by rw [coeff_zero_reverse]; exact hlead
  refine irreducible_iff.mpr ⟨?_, ?_⟩
  · intro hu
    have h := natDegree_eq_zero_of_isUnit hu
    rw [hdeg] at h
    apply hirr.not_isUnit
    rw [eq_C_of_natDegree_eq_zero h]
    rw [leadingCoeff, h] at hlead
    exact isUnit_C.mpr hlead
  · intro a b hab
    have hP : P = a.reverse * b.reverse := by
      rw [← reverse_reverse_of_coeff_zero_ne_zero h0, hab, reverse_mul_of_domain]
    have hab0 : IsUnit (a.coeff 0 * b.coeff 0) := by rw [← mul_coeff_zero, ← hab]; exact hc0
    have key : ∀ c : R[X], IsUnit (c.coeff 0) → IsUnit c.reverse → IsUnit c := by
      intro c hcu hr
      have h1 := natDegree_eq_zero_of_isUnit hr
      rw [natDegree_reverse_of_coeff_zero_ne_zero hcu.ne_zero] at h1
      rw [eq_C_of_natDegree_eq_zero h1]
      exact isUnit_C.mpr hcu
    rcases hirr.isUnit_or_isUnit hP with h | h
    · exact Or.inl (key a (isUnit_of_mul_isUnit_left hab0) h)
    · exact Or.inr (key b (isUnit_of_mul_isUnit_right hab0) h)

theorem reverse_expand {R : Type*} [CommRing R] {q : ℕ} (hq : 0 < q) (Q : R[X]) :
    (Polynomial.expand R q Q).reverse = Polynomial.expand R q Q.reverse := by
  ext n
  rw [Polynomial.coeff_reverse, Polynomial.natDegree_expand, Polynomial.coeff_expand hq,
    Polynomial.coeff_expand hq, Polynomial.coeff_reverse]
  by_cases hn : n ≤ Q.natDegree * q
  · rw [Polynomial.revAt_le hn]
    by_cases hd : q ∣ n
    · obtain ⟨t, rfl⟩ := hd
      have ht : t ≤ Q.natDegree := by
        by_contra h
        push Not at h
        nlinarith
      have hdv : q ∣ Q.natDegree * q - q * t := ⟨Q.natDegree - t, by rw [Nat.mul_sub,
          mul_comm Q.natDegree q]⟩
      rw [if_pos hdv, if_pos (dvd_mul_right q t),
        Nat.mul_div_cancel_left t hq, Polynomial.revAt_le ht]
      congr 1
      rw [show Q.natDegree * q - q * t = q * (Q.natDegree - t) by rw [Nat.mul_sub, mul_comm],
        Nat.mul_div_cancel_left _ hq]
    · rw [if_neg hd, if_neg]
      intro h
      have h2 := Nat.dvd_sub (dvd_mul_left q Q.natDegree) h
      rw [show Q.natDegree * q - (Q.natDegree * q - n) = n by omega] at h2
      exact hd h2
  · push Not at hn
    have key : Polynomial.revAt (Q.natDegree * q) n = n := by
      rw [← Polynomial.revAtFun_eq, Polynomial.revAtFun, if_neg (by omega)]
    rw [key]
    by_cases hd : q ∣ n
    · obtain ⟨t, rfl⟩ := hd
      have ht : Q.natDegree < t := by
        by_contra h
        push Not at h
        nlinarith
      have key2 : Polynomial.revAt Q.natDegree t = t := by
        rw [← Polynomial.revAtFun_eq, Polynomial.revAtFun, if_neg (by omega)]
      rw [if_pos (dvd_mul_right q t), Nat.mul_div_cancel_left t hq, key2,
        Polynomial.coeff_eq_zero_of_natDegree_lt ht, ite_self]
    · simp [hd]

end BoydClean
