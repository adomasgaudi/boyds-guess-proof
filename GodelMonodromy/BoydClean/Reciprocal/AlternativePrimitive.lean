import GodelMonodromy.BoydClean.Reciprocal.AlternativeSextic
import Mathlib.Algebra.GCDMonoid.Finset

namespace BoydClean.Reciprocal
open Polynomial
noncomputable section

private theorem contract_gcd {P : ℤ[X]} (hP : Admissible P) :
    ∃ (m : ℕ) (Q : ℤ[X]), 0 < m ∧ P = expand ℤ m Q ∧ Q.support.gcd id = 1 := by
  let m := P.support.gcd id
  have hm : 0 < m := Nat.pos_of_ne_zero (Finset.gcd_ne_zero_iff.mpr
    ⟨P.natDegree, natDegree_mem_support_of_ne_zero hP.monic.ne_zero, hP.natDegree_pos.ne'⟩)
  let Q := contract m P
  have he : P = expand ℤ m Q := by
    ext n
    rw [coeff_expand hm, coeff_contract hm.ne']
    split_ifs with h
    · rw [Nat.div_mul_cancel h]
    · by_contra hn
      exact h (Finset.gcd_dvd (f := id) (mem_support_iff.mpr hn))
  refine ⟨m, Q, hm, he, ?_⟩
  have hd : m * Q.support.gcd id ∣ m := by
    change m * Q.support.gcd id ∣ P.support.gcd id
    apply Finset.dvd_gcd
    intro n hn
    have hm' : m ∣ n := Finset.gcd_dvd (f := id) hn
    have hn' : n/m ∈ Q.support := by
      rw [mem_support_iff, coeff_contract hm.ne', Nat.div_mul_cancel hm']
      exact mem_support_iff.mp hn
    have ht : m * Q.support.gcd id ∣ m * (n/m) :=
      mul_dvd_mul_left m (Finset.gcd_dvd (f := id) hn')
    rw [Nat.mul_div_cancel' hm'] at ht
    exact ht
  exact Nat.eq_one_of_dvd_one (Nat.dvd_of_mul_dvd_mul_left hm (by simpa using hd))

private theorem contract_admissible {P Q : ℤ[X]} {m : ℕ} (hm : 0 < m)
    (hP : Admissible P) (hPQ : P = expand ℤ m Q) : Admissible Q where
  monic := (monic_expand_iff hm).mp (hPQ ▸ hP.monic)
  irred := of_irreducible_expand hm.ne' (hPQ ▸ hP.irred)
  coeff0 := by
    have h := hP.coeff0
    rw [hPQ, coeff_expand hm] at h
    simpa using h
  noncyc := by
    intro n hn
    obtain ⟨z, hz, _⟩ := exists_root_norm_eq_house hP
    have hr := (mem_rts_iff hP.monic).mp hz
    rw [hPQ, expand_aeval, hn] at hr
    rcases Nat.eq_zero_or_pos n with rfl | h
    · simp at hr
    have hu : IsPrimitiveRoot (z ^ m) n := by
      rw [← eval_map_algebraMap, map_cyclotomic] at hr
      exact (isRoot_cyclotomic_iff_charZero h).mp hr
    exact hP.root_pow_ne_one ((mem_rts_iff hP.monic).mp hz) (Nat.mul_pos hm h)
      (by rw [pow_mul, hu.pow_eq_one])

theorem power_primitive_reduction {P : ℤ[X]} (hP : Admissible P) (hr : Reciprocal P) :
    ∃ (m : ℕ) (Q : ℤ[X]), 0 < m ∧ P = expand ℤ m Q ∧ Admissible Q ∧ Reciprocal Q ∧
      Q.support.gcd id = 1 ∧ (BoydIneq plastic P ↔ BoydIneq plastic Q) := by
  obtain ⟨m, Q, hm, he, hg⟩ := contract_gcd hP
  have hQ := contract_admissible hm hP he
  have hR : Reciprocal Q := by
    have h := (palindromic_even hP hr).1
    rw [he, reverse_expand hm] at h
    exact Or.inl (expand_injective hm h)
  refine ⟨m, Q, hm, he, hQ, hR, hg, ?_⟩
  constructor
  · rintro ⟨z, hz, h⟩
    rw [mem_rts_iff hP.monic, he, expand_aeval] at hz
    rw [he, natDegree_expand, Nat.mul_comm, pow_mul, ← norm_pow] at h
    exact ⟨z^m, (mem_rts_iff hQ.monic).mpr hz, h⟩
  · intro h
    rw [he]
    exact boyd_expand hQ.monic h hm

theorem no_power_factor {P : ℤ[X]} (hg : P.support.gcd id = 1) {m : ℕ} (hm : 1 < m)
    (Q : ℤ[X]) : P ≠ expand ℤ m Q := by
  intro he
  have hd : m ∣ P.support.gcd id := by
    apply Finset.dvd_gcd
    intro n hn
    by_contra h
    have hx := mem_support_iff.mp hn
    rw [he, coeff_expand (by omega : 0 < m), ite_eq_right (show ¬m ∣ n from h)] at hx
    exact hx rfl
  rw [hg] at hd
  exact hm.ne (Nat.eq_one_of_dvd_one hd).symm

structure ReducedCase (P : ℤ[X]) : Prop where
  admissible : Admissible P
  reciprocal : Reciprocal P
  primitive : P.support.gcd id = 1
  degree : 8 ≤ P.natDegree
  noReal : P.natDegree ≤ 12 → ∀ z ∈ rts P, z.im ≠ 0
  spread : ∀ m : ℕ, 0 < m → m ≤ P.natDegree →
    ∃ z ∈ rts P, (z ^ m).re < (61 / 80 : ℝ) * ‖z ^ m‖
  small : (P.natDegree : ℝ) * Real.log (house P) ≤ 0.423

theorem ReducedCase.not_even {P : ℤ[X]} (h : ReducedCase P) : P.comp (-X) ≠ P := by
  intro he
  obtain ⟨Q, hQ⟩ := exists_expand_of_comp_neg_X_eq he
  exact no_power_factor h.primitive (by decide : 1 < 2) Q hQ

theorem exists_reduced_counterexample {P : ℤ[X]} (hP : Admissible P) (hr : Reciprocal P)
    (hb : ¬BoydIneq plastic P) : ∃ Q : ℤ[X], ReducedCase Q ∧ ¬BoydIneq plastic Q := by
  obtain ⟨m, Q, hm, he, hQ, hR, hg, hi⟩ := power_primitive_reduction hP hr
  have hf := mt hi.mpr hb
  refine ⟨Q, ⟨hQ, hR, hg, ?_, ?_, ?_, ?_⟩, hf⟩
  · by_contra hn
    exact hf (boyd_reciprocal_le_seven hQ hR (by omega))
  · intro hd z hz h
    exact hf (boyd_real_root_le_twelve hQ hR hd hz h)
  · intro k hk hd
    by_contra! h
    exact hf (boyd_of_power_sector hQ hk hd h)
  · rw [boydIneq_iff_house hQ, not_le] at hf
    have h := Real.log_lt_log (pow_pos (house_pos hQ) _) hf
    rw [Real.log_pow, Real.log_rpow plastic_pos] at h
    linarith [log_plastic_lt]

end
end BoydClean.Reciprocal

#check BoydClean.Reciprocal.exists_reduced_counterexample
#print axioms BoydClean.Reciprocal.power_primitive_reduction
#print axioms BoydClean.Reciprocal.exists_reduced_counterexample
#print axioms BoydClean.Reciprocal.ReducedCase.not_even