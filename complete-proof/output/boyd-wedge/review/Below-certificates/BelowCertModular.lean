import NineSchur
import Mathlib.FieldTheory.Finite.Extension
import Mathlib.RingTheory.Polynomial.GaussLemma

namespace BoydClean.BelowCert

open Polynomial

def degreeSums : List ℕ → List ℕ
  | [] => [0]
  | d :: ds => let prev := degreeSums ds; prev ++ prev.map (d + ·)

theorem degree_mem_of_product {k : Type*} [Field k] (fs : List k[X])
    (hf : ∀ f ∈ fs, Irreducible f) {c : k} (hc : c ≠ 0) {a b : k[X]}
    (ha : a ≠ 0) (hb : b ≠ 0) (he : a*b = C c * fs.prod) :
    a.natDegree ∈ degreeSums (fs.map natDegree) := by
  induction fs generalizing a b with
  | nil =>
    have h := congrArg natDegree he
    simp [natDegree_mul ha hb] at h
    have hh : a.natDegree = 0 := by omega
    simp [degreeSums,hh]
  | cons f fs ih =>
    have hfi := hf f (by simp)
    have hft : ∀ q ∈ fs, Irreducible q := fun q hq => hf q (List.mem_cons_of_mem _ hq)
    have hprod : a*b = f*(C c * fs.prod) := by simpa [List.prod_cons,mul_left_comm] using he
    have hdvd : f ∣ a*b := ⟨_,hprod⟩
    rw [hfi.prime.dvd_mul] at hdvd
    rcases hdvd with ⟨g,hg⟩ | ⟨g,hg⟩
    · have hgn : g ≠ 0 := by
        intro h
        simp [h] at hg
        exact ha hg
      rw [hg,mul_assoc] at hprod
      have hh := ih hft hgn hb (mul_left_cancel₀ hfi.ne_zero hprod)
      rw [hg,natDegree_mul hfi.ne_zero hgn]
      exact List.mem_append.mpr (Or.inr (List.mem_map_of_mem hh))
    · have hgn : g ≠ 0 := by
        intro h
        simp [h] at hg
        exact hb hg
      rw [hg,mul_left_comm] at hprod
      have hh := ih hft ha hgn (mul_left_cancel₀ hfi.ne_zero hprod)
      exact List.mem_append.mpr (Or.inl hh)

def ModDegreePattern (p : ℤ[X]) (ds : List ℕ) : Prop :=
  ∀ a b : ℤ[X], p = a*b → a.natDegree ∈ degreeSums ds

theorem modDegreePattern {p : ℤ[X]} {k : Type*} [Field k] (ν : ℤ →+* k)
    (hl : ν p.leadingCoeff ≠ 0) (fs : List k[X]) (hf : ∀ f ∈ fs, Irreducible f)
    {c : k} (hc : c ≠ 0) (he : p.map ν = C c * fs.prod) :
    ModDegreePattern p (fs.map natDegree) := by
  intro a b hab
  have hh : ν a.leadingCoeff * ν b.leadingCoeff ≠ 0 := by
    simpa [hab,leadingCoeff_mul,map_mul] using hl
  have ha : ν a.leadingCoeff ≠ 0 := fun h => hh (by rw [h,zero_mul])
  have hb : ν b.leadingCoeff ≠ 0 := fun h => hh (by rw [h,mul_zero])
  have ham : a.map ν ≠ 0 := leadingCoeff_ne_zero.mp
    (by simpa [leadingCoeff_map_of_leadingCoeff_ne_zero ν ha] using ha)
  have hbm : b.map ν ≠ 0 := leadingCoeff_ne_zero.mp
    (by simpa [leadingCoeff_map_of_leadingCoeff_ne_zero ν hb] using hb)
  have hdeg := degree_mem_of_product fs hf hc ham hbm (by simpa [hab,map_mul] using he)
  simpa only [natDegree_map_of_leadingCoeff_ne_zero ν ha] using hdeg

theorem frobenius_step {k : Type*} [Field k] (p : ℕ) {f A B : k[X]} {n : ℕ}
    (hA : f ∣ X^(p^n)-A) (hB : f ∣ A^p-B) : f ∣ X^(p^(n+1))-B := by
  have h := dvd_trans hA (sub_dvd_pow_sub_pow (X^(p^n) : k[X]) A p)
  rw [pow_succ p, pow_mul]
  convert dvd_add h hB using 1
  abel

theorem coprime_frobenius {k : Type*} [Field k] {f A : k[X]} {p n : ℕ}
    (hA : f ∣ X^(p^n)-A) (h : IsCoprime f (A-X)) :
    IsCoprime f (X^(p^n)-X) := by
  obtain ⟨q,hq⟩ := hA
  obtain ⟨a,b,he⟩ := h
  refine ⟨a-b*q,b,?_⟩
  linear_combination he + b*hq

theorem integer_primitive_of_coeffs {p : ℤ[X]} {i j : ℕ} {a b : ℤ}
    (h : a*p.coeff i+b*p.coeff j = 1) : p.IsPrimitive := by
  rw [isPrimitive_iff_isUnit_of_C_dvd]
  intro c hc
  have hh := (C_dvd_iff_dvd_coeff _ _).mp hc
  apply isUnit_iff_dvd_one.mpr
  rw [← h]
  exact dvd_add (dvd_mul_of_dvd_right (hh i) _) (dvd_mul_of_dvd_right (hh j) _)

theorem positive_degree_of_nonunit_factor {p f : ℤ[X]} (hp : p.IsPrimitive) (hf : f ∣ p)
    (hn : ¬ IsUnit f) : 0 < f.natDegree := by
  by_contra! h
  have he := eq_C_of_natDegree_eq_zero (Nat.le_zero.mp h)
  exact hn (he.symm ▸ (Polynomial.isUnit_C.mpr
    ((isPrimitive_iff_isUnit_of_C_dvd.mp hp) _ (he ▸ hf))))

theorem irreducible_of_no_small_factor {p : ℤ[X]} (hp : p.IsPrimitive) (hd : 0 < p.natDegree)
    (h : ∀ a b : ℤ[X], p = a*b → 0 < a.natDegree → 2*a.natDegree ≤ p.natDegree → False) :
    Irreducible (p.map (algebraMap ℤ ℚ)) := by
  apply hp.irreducible_iff_irreducible_map_fraction_map.mp
  apply irreducible_iff.mpr
  refine ⟨fun hu => (Nat.ne_of_gt hd) (natDegree_eq_zero_of_isUnit hu), ?_⟩
  intro a b he
  by_contra! hn
  have ha := positive_degree_of_nonunit_factor hp ⟨b,he⟩ hn.1
  have hb := positive_degree_of_nonunit_factor hp ⟨a,he.trans (mul_comm a b)⟩ hn.2
  have han : a ≠ 0 := ne_zero_of_natDegree_gt ha
  have hbn : b ≠ 0 := ne_zero_of_natDegree_gt hb
  have hsum : p.natDegree = a.natDegree+b.natDegree := by rw [he,natDegree_mul han hbn]
  rcases le_total a.natDegree b.natDegree with hh | hh
  · exact h a b he ha (by omega)
  · exact h b a (he.trans (mul_comm a b)) hb (by omega)

end BoydClean.BelowCert
