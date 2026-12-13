import Mathlib
import GodelMonodromy.BoydAssembly

/-!
# T1: no root on the unit circle for non-reciprocal admissible `P`

AI-only (Lean team member T1, 12 Dec 2026), unrefereed.  New file; edits nothing.

Discharges the hypothesis `BoydAssembly.NoUnimodularInput` of `BoydAssembly.lean`:

  `∀ P, Admissible P → ¬ Reciprocal P → NoUnimodularRoot P`.

Proof (the `hZ` pattern of `SchinzelZassenhaus/He.lean`): if `|β| = 1` then `conj β = β⁻¹` is a root (real
coefficients), so `β` is a root of `P* = reverse P`.  Over `ℚ`, `P` is irreducible (Gauss, `P` monic), and
`P`, `P*` share the root `β`, so they are not coprime, hence `P ∣ P*`.  Equal degrees give `P* = c P` with
`c = P(0)`, and comparing constant terms gives `c² = 1`, i.e. `P* = ±P`.
-/

namespace BoydTeam.T1

open Polynomial BoydAssembly

/-- If `P ∈ ℤ[X]` is monic, irreducible, `P(0) ≠ 0`, and `P` and `reverse P` have a common complex root,
then `P` is reciprocal (`P* = ±P`). -/
theorem reciprocal_of_common_root {P : ℤ[X]} (hmon : P.Monic) (hirrZ : Irreducible P)
    (hc0 : P.coeff 0 ≠ 0) {β : ℂ} (hP : aeval β P = 0) (hQ : aeval β P.reverse = 0) :
    Reciprocal P := by
  set Q := P.reverse with hQdef
  set n := P.natDegree with hn
  have hirr : Irreducible (P.map (algebraMap ℤ ℚ)) :=
    (hmon.irreducible_iff_irreducible_map_fraction_map).mp hirrZ
  have hQdeg : Q.natDegree = n := by
    rw [hQdef, reverse_natDegree, natTrailingDegree_eq_zero.mpr (Or.inr hc0), Nat.sub_zero]
  have hd1 : (P.map (algebraMap ℤ ℚ)).natDegree = n := hmon.natDegree_map _
  have hd2 : (Q.map (algebraMap ℤ ℚ)).natDegree = n := by
    rw [natDegree_map_eq_of_injective (algebraMap ℤ ℚ).injective_int, hQdeg]
  have hnc : ¬ IsCoprime (P.map (algebraMap ℤ ℚ)) (Q.map (algebraMap ℤ ℚ)) := by
    rintro ⟨a, b, hab⟩
    have h := congrArg (aeval β) hab
    rw [map_add, map_mul, map_mul, aeval_map_algebraMap, aeval_map_algebraMap, hP, hQ, map_one]
      at h
    simp at h
  have hdvd : P.map (algebraMap ℤ ℚ) ∣ Q.map (algebraMap ℤ ℚ) := by
    by_contra h
    exact hnc ((hirr.coprime_iff_not_dvd).mpr h)
  have hq := eq_leadingCoeff_mul_of_monic_of_dvd_of_natDegree_le (hmon.map _) hdvd
    (by rw [hd1, hd2])
  have hlc : (Q.map (algebraMap ℤ ℚ)).leadingCoeff = algebraMap ℤ ℚ Q.leadingCoeff :=
    leadingCoeff_map_of_injective (algebraMap ℤ ℚ).injective_int _
  have hZ : Q = C Q.leadingCoeff * P := by
    apply map_injective (algebraMap ℤ ℚ) (algebraMap ℤ ℚ).injective_int
    rw [Polynomial.map_mul, map_C, ← hlc]; exact hq
  have hc : Q.leadingCoeff = P.coeff 0 := by
    rw [hQdef, reverse_leadingCoeff, trailingCoeff, natTrailingDegree_eq_zero.mpr (Or.inr hc0)]
  rw [hc] at hZ
  have hcoef := congrArg (fun p => p.coeff 0) hZ
  simp only [coeff_C_mul] at hcoef
  rw [hQdef, coeff_zero_reverse, hmon.leadingCoeff] at hcoef
  rcases Int.eq_one_or_neg_one_of_mul_eq_one' hcoef.symm with ⟨h1, _⟩ | ⟨h1, _⟩
  · exact Or.inl (by rw [← hQdef, hZ, h1, C_1, one_mul])
  · exact Or.inr (by rw [← hQdef, hZ, h1, C_neg, C_1, neg_one_mul])

/-- A complex root of modulus one of an integer polynomial is a root of its reversal. -/
theorem aeval_reverse_eq_zero_of_norm_one {P : ℤ[X]} {β : ℂ} (hP : aeval β P = 0)
    (h1 : ‖β‖ = 1) : aeval β P.reverse = 0 := by
  have hβ0 : β ≠ 0 := by
    intro h; rw [h, norm_zero] at h1; exact zero_ne_one h1
  -- `conj β` is a root
  have hconj : aeval ((starRingEnd ℂ) β) P = 0 := by
    have h := aeval_algHom_apply ((starRingEnd ℂ).toIntAlgHom) β P
    rw [hP, map_zero] at h
    exact h
  -- `conj β = β⁻¹`
  have hinv : (starRingEnd ℂ) β = β⁻¹ := by
    rw [Complex.inv_def, Complex.normSq_eq_norm_sq, h1]
    simp
  rw [hinv] at hconj
  let _ : Invertible β⁻¹ := invertibleOfNonzero (inv_ne_zero hβ0)
  have key := eval₂_reverse_eq_zero_iff (algebraMap ℤ ℂ) β⁻¹ P
  rw [invOf_eq_inv, inv_inv] at key
  rw [aeval_def]
  exact key.mpr hconj

/-- **Discharges `BoydAssembly.NoUnimodularRoot`** for every admissible non-reciprocal `P`. -/
theorem noUnimodularRoot_of_not_reciprocal {P : ℤ[X]} (hP : Admissible P) (hnr : ¬ Reciprocal P) :
    NoUnimodularRoot P := by
  intro β hβ h1
  have hroot : aeval β P = 0 := (mem_aroots.mp hβ).2
  exact hnr (reciprocal_of_common_root hP.monic hP.irred hP.coeff0 hroot
    (aeval_reverse_eq_zero_of_norm_one hroot h1))

/-- **Discharges the hypothesis `BoydAssembly.NoUnimodularInput`** (a field `nounim` of `RowInputs`). -/
theorem noUnimodularInput : NoUnimodularInput :=
  fun _ hP hnr => noUnimodularRoot_of_not_reciprocal hP hnr

end BoydTeam.T1

#print axioms BoydTeam.T1.noUnimodularInput
