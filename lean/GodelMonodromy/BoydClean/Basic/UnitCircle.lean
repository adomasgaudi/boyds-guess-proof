import GodelMonodromy.BoydClean.Basic.Roots
import GodelMonodromy.BoydClean.Basic.ComplexEval
import Mathlib.RingTheory.Polynomial.GaussLemma

namespace BoydClean

open Polynomial

noncomputable section

theorem reciprocal_of_common_root {P : ℤ[X]} (hA : Admissible P) {β : ℂ} (hP : aeval β P = 0)
    (hQ : aeval β P.reverse = 0) : Reciprocal P := by
  have hm := hA.monic
  have hirr := hA.irred
  have h0 := hA.coeff0
  set Q := P.reverse with hQdef
  have hirrQ : Irreducible (P.map (algebraMap ℤ ℚ)) :=
    (hm.irreducible_iff_irreducible_map_fraction_map).mp hirr
  have hQdeg : Q.natDegree = P.natDegree := natDegree_reverse_of_coeff_zero_ne_zero h0
  have hnc : ¬ IsCoprime (P.map (algebraMap ℤ ℚ)) (Q.map (algebraMap ℤ ℚ)) := by
    rintro ⟨a, b, hab⟩
    have h := congrArg (aeval β) hab
    rw [map_add, map_mul, map_mul, aeval_map_algebraMap, aeval_map_algebraMap, hP, hQ, map_one] at h
    simp at h
  have hdvd : P.map (algebraMap ℤ ℚ) ∣ Q.map (algebraMap ℤ ℚ) := by
    by_contra h
    exact hnc ((hirrQ.coprime_iff_not_dvd).mpr h)
  have hq := eq_leadingCoeff_mul_of_monic_of_dvd_of_natDegree_le (hm.map _) hdvd
    (by rw [hm.natDegree_map, natDegree_map_eq_of_injective (algebraMap ℤ ℚ).injective_int, hQdeg])
  have hZ : Q = C Q.leadingCoeff * P := by
    apply map_injective (algebraMap ℤ ℚ) (algebraMap ℤ ℚ).injective_int
    rw [Polynomial.map_mul, map_C, ← leadingCoeff_map_of_injective (algebraMap ℤ ℚ).injective_int]
    exact hq
  have hc : Q.leadingCoeff = P.coeff 0 := by
    rw [hQdef, reverse_leadingCoeff, trailingCoeff, natTrailingDegree_eq_zero.mpr (Or.inr h0)]
  rw [hc] at hZ
  have hcoef := congrArg (fun p => p.coeff 0) hZ
  simp only [coeff_C_mul] at hcoef
  rw [hQdef, coeff_zero_reverse, hm.leadingCoeff] at hcoef
  rcases Int.eq_one_or_neg_one_of_mul_eq_one' hcoef.symm with ⟨h1, _⟩ | ⟨h1, _⟩
  · exact Or.inl (by rw [← hQdef, hZ, h1, C_1, one_mul])
  · exact Or.inr (by rw [← hQdef, hZ, h1, C_neg, C_1, neg_one_mul])

theorem noCircleRoot_of_not_reciprocal {P : ℤ[X]} (hP : Admissible P) (hr : ¬ Reciprocal P) :
    NoCircleRoot P := by
  intro β hβ h1
  have hroot : aeval β P = 0 := (mem_aroots.mp hβ).2
  refine hr (reciprocal_of_common_root hP hroot ?_)
  rw [aeval_reverse_of_norm_eq_one P h1, hroot, map_zero, mul_zero]

theorem NonReciprocalUnit.monic {P : ℤ[X]} (hP : NonReciprocalUnit P) : P.Monic
    := hP.admissible.monic

theorem NonReciprocalUnit.toCircleFreeUnit {P : ℤ[X]} (hP : NonReciprocalUnit P) :
    CircleFreeUnit P :=
  ⟨hP.monic, hP.unit, noCircleRoot_of_not_reciprocal hP.admissible hP.notReciprocal⟩

end

end BoydClean
