import GodelMonodromy.BoydClean.Basic.Roots
import Mathlib.Algebra.Polynomial.Expand
import GodelMonodromy.BoydClean.Rows.Reciprocal.Kronecker

namespace BoydClean.Explore

open Polynomial BoydClean

noncomputable section

theorem rts_expand {Q : ℤ[X]} (hm : Q.Monic) {q : ℕ} (hq : 0 < q) :
    rts (expand ℤ q Q) = (rts Q).bind (nthRoots q) := by
  have hprod : expand ℂ q (Q.map (algebraMap ℤ ℂ)) = ((rts Q).map fun α => X ^ q - C α).prod := by
    rw [map_complex_eq_prod hm, map_multiset_prod, Multiset.map_map]
    congr 1
    apply Multiset.map_congr rfl
    intro α _
    simp
  rw [rts, aroots_def, map_expand, hprod, roots_multiset_prod, Multiset.bind_map]
  · rfl
  · intro h
    obtain ⟨α, _, hα⟩ := Multiset.mem_map.mp h
    exact X_pow_sub_C_ne_zero hq α hα

theorem card_nthRoots_complex {q : ℕ} (α : ℂ) : Multiset.card (nthRoots q α) = q := by
  rw [nthRoots, IsAlgClosed.card_roots_eq_natDegree, natDegree_X_pow_sub_C]

theorem filter_bind_nthRoots {q : ℕ} (hq : 0 < q) (p : ℝ → Prop) [DecidablePred p]
    (hp : ∀ r : ℝ, 0 ≤ r → (p (r ^ q) ↔ p r)) (s : Multiset ℂ) :
    (s.bind (nthRoots q)).filter (fun β => p ‖β‖) = (s.filter fun α => p ‖α‖).bind (nthRoots q)
        := by
  induction s using Multiset.induction_on with
  | empty => simp
  | cons α s ih =>
    rw [Multiset.cons_bind, Multiset.filter_add, ih]
    have hroot : ∀ β ∈ nthRoots q α, (p ‖β‖ ↔ p ‖α‖) := by
      intro β hβ
      rw [← (mem_nthRoots hq).mp hβ, norm_pow]
      exact (hp _ (norm_nonneg β)).symm
    by_cases hα : p ‖α‖
    · rw [Multiset.filter_eq_self.mpr fun β hβ => (hroot β hβ).mpr hα,
        Multiset.filter_cons_of_pos (p := fun β : ℂ => p ‖β‖) s hα, Multiset.cons_bind]
    · rw [Multiset.filter_eq_nil.mpr fun β hβ hβ1 => hα ((hroot β hβ).mp hβ1),
        Multiset.filter_cons_of_neg (p := fun β : ℂ => p ‖β‖) s hα, zero_add]

theorem kIn_expand {Q : ℤ[X]} (hm : Q.Monic) {q : ℕ} (hq : 0 < q) :
    kIn (expand ℤ q Q) = q * kIn Q := by
  rw [kIn, kIn, insideRoots, insideRoots, rts_expand hm hq,
    filter_bind_nthRoots hq (· < 1) (fun r hr => pow_lt_one_iff_of_nonneg hr hq.ne'),
    Multiset.card_bind]
  simp [Function.comp_def, card_nthRoots_complex, Multiset.map_const', mul_comm]

theorem logMahler_expand {Q : ℤ[X]} (hm : Q.Monic) {q : ℕ} (hq : 0 < q) :
    logMahler (expand ℤ q Q) = logMahler Q := by
  rw [logMahler, logMahler, outsideRoots, outsideRoots, rts_expand hm hq,
    filter_bind_nthRoots hq (1 < ·) (fun r hr => one_lt_pow_iff_of_nonneg hr hq.ne'),
    Multiset.map_bind, Multiset.sum_bind]
  congr 1
  apply Multiset.map_congr rfl
  intro α _
  have hlog : ∀ β ∈ nthRoots q α, Real.log ‖β‖ = Real.log ‖α‖ / q := by
    intro β hβ
    rw [← (mem_nthRoots hq).mp hβ, norm_pow, Real.log_pow]
    field_simp
  rw [Multiset.map_congr rfl hlog, Multiset.map_const', Multiset.sum_replicate,
      card_nthRoots_complex,
    nsmul_eq_mul]
  field_simp

theorem boydIneq_expand_iff {θ : ℝ} {Q : ℤ[X]} (hm : Q.Monic) {q : ℕ} (hq : 0 < q) :
    BoydIneq θ (expand ℤ q Q) ↔ BoydIneq θ Q := by
  have hdeg : ∀ β : ℂ, ‖β‖ ^ (expand ℤ q Q).natDegree = ‖β ^ q‖ ^ Q.natDegree := by
    intro β
    rw [natDegree_expand, norm_pow, ← pow_mul, mul_comm]
  constructor
  · rintro ⟨β, hβ, hb⟩
    rw [rts_expand hm hq, Multiset.mem_bind] at hβ
    obtain ⟨α, hα, hβα⟩ := hβ
    refine ⟨α, hα, ?_⟩
    rwa [hdeg, (mem_nthRoots hq).mp hβα] at hb
  · rintro ⟨α, hα, ha⟩
    obtain ⟨β, hβ⟩ := IsAlgClosed.exists_pow_nat_eq α hq
    refine ⟨β, ?_, ?_⟩
    · rw [rts_expand hm hq, Multiset.mem_bind]
      exact ⟨α, hα, (mem_nthRoots hq).mpr hβ⟩
    · rwa [hdeg, hβ]

theorem admissible_of_expand {Q : ℤ[X]} {q : ℕ} (hq : 0 < q) (hP : Admissible (expand ℤ q Q)) :
    Admissible Q := by
  have hm : Q.Monic := (monic_expand_iff hq).mp hP.monic
  have h0 : (expand ℤ q Q).coeff 0 = Q.coeff 0 := by simpa using coeff_expand_mul hq Q 0
  refine ⟨hm, of_irreducible_expand hq.ne' hP.irred, h0 ▸ hP.coeff0, ?_⟩
  intro n hn
  obtain ⟨β, hβ, hβ1⟩ := exists_root_off_circle hP
  rw [rts_expand hm hq, Multiset.mem_bind] at hβ
  obtain ⟨α, hα, hβα⟩ := hβ
  have hn0 : n ≠ 0 := by
    rintro rfl
    rw [cyclotomic_zero] at hn
    rw [hn] at hα
    simp at hα
  have hαroot : (cyclotomic n ℂ).IsRoot α := by
    have h := (mem_aroots.mp hα).2
    rw [hn, aeval_def, eval₂_eq_eval_map, map_cyclotomic] at h
    exact h
  have hprim := (isRoot_cyclotomic_iff_charZero (Nat.pos_of_ne_zero hn0)).mp hαroot
  have hα1 : ‖α‖ = 1 := hprim.norm'_eq_one hn0
  apply hβ1
  rw [← (mem_nthRoots hq).mp hβα, norm_pow] at hα1
  exact (pow_eq_one_iff_of_nonneg (norm_nonneg β) hq.ne').mp hα1

end

end BoydClean.Explore
