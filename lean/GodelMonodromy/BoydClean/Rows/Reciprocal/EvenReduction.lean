import GodelMonodromy.BoydClean.Rows.Reciprocal.RootOfUnity
import GodelMonodromy.BoydClean.Rows.Reciprocal.Row
import GodelMonodromy.BoydClean.Basic.Reverse
import Mathlib.RingTheory.RootsOfUnity.Complex

namespace BoydClean

open Polynomial

noncomputable section

theorem coeff_comp_neg_X (P : ℤ[X]) (n : ℕ) :
    (P.comp (-X)).coeff n = (-1) ^ n * P.coeff n := by
  induction P using Polynomial.induction_on' with
  | add p q hp hq => rw [add_comp, coeff_add, hp, hq, coeff_add, mul_add]
  | monomial k a =>
    have e1 : ((monomial k a).comp (-X) : ℤ[X]) = C (a * (-1) ^ k) * X ^ k := by
      rw [monomial_comp, neg_pow, C_mul, C_pow, C_neg, C_1]; ring
    rw [e1, coeff_C_mul_X_pow, coeff_monomial]
    by_cases h : n = k
    · subst h; simp; ring
    · simp [h]

theorem exists_expand_of_comp_neg_X_eq {P : ℤ[X]} (h : P.comp (-X) = P) :
    ∃ R : ℤ[X], P = expand ℤ 2 R := by
  refine ⟨contract 2 P, ?_⟩
  ext n
  rw [coeff_expand two_pos, coeff_contract two_ne_zero]
  split_ifs with hn
  · rw [Nat.div_mul_cancel hn]
  · have h1 := coeff_comp_neg_X P n
    rw [h, (Nat.odd_iff.mpr (Nat.two_dvd_ne_zero.mp hn)).neg_one_pow] at h1
    linarith

theorem isUnit_of_isUnit_expand {a : ℤ[X]} (h : IsUnit (expand ℤ 2 a)) : IsUnit a := by
  obtain ⟨r, hr, hra⟩ := Polynomial.isUnit_iff.mp h
  rw [(expand_eq_C two_pos).mp hra.symm]
  exact isUnit_C.mpr hr

theorem irreducible_of_irreducible_expand {R : ℤ[X]} (h : Irreducible (expand ℤ 2 R)) :
    Irreducible R := by
  refine ⟨fun hu => h.not_isUnit (hu.map _), fun {a b} hab => ?_⟩
  rcases h.isUnit_or_isUnit (by rw [hab, map_mul]) with ha | hb
  · exact Or.inl (isUnit_of_isUnit_expand ha)
  · exact Or.inr (isUnit_of_isUnit_expand hb)

theorem Admissible.of_expand {P R : ℤ[X]} (hP : Admissible P) (hPR : P = expand ℤ 2 R) :
    Admissible R where
  monic := by
    have h := hP.monic
    rwa [hPR, Monic, leadingCoeff_expand two_pos] at h
  irred := irreducible_of_irreducible_expand (hPR ▸ hP.irred)
  coeff0 := by
    have h := hP.coeff0
    rw [hPR, coeff_expand two_pos] at h
    simpa using h
  noncyc := by
    intro n hn
    rcases Nat.eq_zero_or_pos n with h0 | hpos
    · subst h0
      have h := hP.irred
      rw [hPR, hn, cyclotomic_zero, map_one] at h
      exact not_irreducible_one h
    · have hζ := Complex.isPrimitiveRoot_exp n hpos.ne'
      have hroot : aeval (Complex.exp (2 * Real.pi * Complex.I / n)) R = 0 := by
        rw [hn, ← eval_map_algebraMap, map_cyclotomic]
        exact hζ.isRoot_cyclotomic hpos
      obtain ⟨β, hβ⟩ := IsAlgClosed.exists_pow_nat_eq (Complex.exp (2 * Real.pi * Complex.I / n))
        two_pos
      have hβP : aeval β P = 0 := by rw [hPR, expand_aeval, hβ, hroot]
      exact hP.root_pow_ne_one hβP (by positivity : 0 < 2 * n)
        (by rw [pow_mul, hβ, hζ.pow_eq_one])

theorem Reciprocal.of_expand {P R : ℤ[X]} (h : Reciprocal P) (hPR : P = expand ℤ 2 R) :
    Reciprocal R := by
  unfold Reciprocal at h ⊢
  rw [hPR, reverse_expand two_pos] at h
  rcases h with h | h
  · exact Or.inl (expand_injective two_pos h)
  · exact Or.inr (expand_injective two_pos (by rw [h, map_neg]))

theorem natDegree_lt_of_expand {P R : ℤ[X]} (hP : Admissible P) (hPR : P = expand ℤ 2 R) :
    R.natDegree < P.natDegree := by
  have h := (hP.of_expand hPR).natDegree_pos
  rw [hPR, natDegree_expand]
  omega

theorem house_sq_of_expand {P R : ℤ[X]} (hP : Admissible P) (hPR : P = expand ℤ 2 R) :
    house P ^ 2 = house R := by
  have hR := hP.of_expand hPR
  have hmem : ∀ β : ℂ, β ∈ rts P ↔ β ^ 2 ∈ rts R := fun β => by
    rw [mem_rts_iff hP.monic, mem_rts_iff hR.monic, hPR, expand_aeval]
  obtain ⟨β₀, hβ₀, hβeq⟩ := exists_root_norm_eq_house hP
  obtain ⟨γ₀, hγ₀, hγeq⟩ := exists_root_norm_eq_house hR
  obtain ⟨δ, hδ⟩ := IsAlgClosed.exists_pow_nat_eq γ₀ two_pos
  apply le_antisymm
  · rw [← hβeq, ← norm_pow]
    exact norm_le_house ((hmem β₀).mp hβ₀)
  · rw [← hγeq, ← hδ, norm_pow]
    exact pow_le_pow_left₀ (norm_nonneg _) (norm_le_house ((hmem δ).mpr (by rw [hδ]; exact hγ₀))) 2

theorem natDegree_mul_log_house_of_expand {P R : ℤ[X]} (hP : Admissible P)
    (hPR : P = expand ℤ 2 R) :
    (P.natDegree : ℝ) * Real.log (house P) = R.natDegree * Real.log (house R) := by
  rw [← house_sq_of_expand hP hPR, Real.log_pow, hPR, natDegree_expand]
  push_cast
  ring

theorem expand_X_sub_C {γ s : ℂ} (hs : s ^ 2 = γ) :
    expand ℂ 2 (X - C γ) = (X - C s) * (X - C (-s)) := by
  rw [map_sub, expand_X, expand_C, ← hs, C_pow, C_neg]
  ring

theorem rts_expand {R : ℤ[X]} (hm : R.Monic) {s : ℂ → ℂ} (hs : ∀ γ, s γ ^ 2 = γ) :
    rts (expand ℤ 2 R) = (rts R).bind fun γ => s γ ::ₘ -s γ ::ₘ 0 := by
  have h1 : (expand ℤ 2 R).map (algebraMap ℤ ℂ) = expand ℂ 2 (R.map (algebraMap ℤ ℂ)) :=
    map_expand
  have h2 : expand ℂ 2 (R.map (algebraMap ℤ ℂ)) =
      (((rts R).bind fun γ => s γ ::ₘ -s γ ::ₘ 0).map fun a => X - C a).prod := by
    rw [map_complex_eq_prod hm, map_multiset_prod, Multiset.map_map, Multiset.map_bind,
      Multiset.prod_bind]
    congr 1
    apply Multiset.map_congr rfl
    intro γ _
    simp [expand_X_sub_C (hs γ)]
  rw [rts, aroots_def, h1, h2, roots_multiset_prod_X_sub_C]

theorem countP_offCircle_bind (m : Multiset ℂ) {s : ℂ → ℂ} (hs : ∀ γ, s γ ^ 2 = γ) :
    Multiset.countP (fun β : ℂ => ‖β‖ ≠ 1) (m.bind fun γ => s γ ::ₘ -s γ ::ₘ 0) =
      2 * Multiset.countP (fun β : ℂ => ‖β‖ ≠ 1) m := by
  induction m using Multiset.induction_on with
  | empty => simp
  | cons γ m ih =>
    have hn : ‖s γ‖ = 1 ↔ ‖γ‖ = 1 := by
      have e : ‖γ‖ = ‖s γ‖ ^ 2 := by rw [← norm_pow, hs]
      rw [e, pow_eq_one_iff_of_nonneg (norm_nonneg _) two_ne_zero]
    rw [Multiset.cons_bind, Multiset.countP_add, ih, Multiset.countP_cons, Multiset.countP_cons,
      Multiset.countP_cons, Multiset.countP_zero, norm_neg]
    by_cases h : ‖γ‖ = 1
    · simp [h, hn.mpr h]
    · have h' : ¬ ‖s γ‖ = 1 := fun h'' => h (hn.mp h'')
      simp [h, h']
      ring

theorem offCircleShare_of_expand {P R : ℤ[X]} (hP : Admissible P) (hPR : P = expand ℤ 2 R) :
    offCircleShare P = offCircleShare R := by
  have hR := hP.of_expand hPR
  choose s hs using fun γ : ℂ => IsAlgClosed.exists_pow_nat_eq γ (n := 2) two_pos
  have hd : (R.natDegree : ℝ) ≠ 0 := by exact_mod_cast hR.natDegree_pos.ne'
  unfold offCircleShare
  rw [← Multiset.countP_eq_card_filter, ← Multiset.countP_eq_card_filter, hPR,
    rts_expand hR.monic hs, countP_offCircle_bind _ hs, natDegree_expand]
  push_cast
  field_simp

end

end BoydClean
