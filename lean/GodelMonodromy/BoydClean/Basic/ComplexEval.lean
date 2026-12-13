import GodelMonodromy.BoydClean.Basic.Reverse
import Mathlib.Analysis.Complex.Polynomial.Basic

namespace BoydClean

open Polynomial

theorem aeval_reverse_eq_pow_mul_aeval_inv {R : Type*} [CommRing R] [Algebra R ℂ] (P : R[X])
    {z : ℂ} (hz : z ≠ 0) : aeval z P.reverse = z ^ P.natDegree * aeval z⁻¹ P := by
  let _ : Invertible z⁻¹ := invertibleOfNonzero (inv_ne_zero hz)
  have key := eval₂_reverse_mul_pow (algebraMap R ℂ) z⁻¹ P
  rw [invOf_eq_inv, inv_inv] at key
  rw [aeval_def, aeval_def, ← key, mul_left_comm, ← mul_pow, mul_inv_cancel₀ hz, one_pow, mul_one]

theorem aeval_conj {R : Type*} [CommRing R] [Algebra R ℂ] (P : R[X]) (z : ℂ)
    (hreal : ∀ r : R, (starRingEnd ℂ) (algebraMap R ℂ r) = algebraMap R ℂ r := by intro r; simp) :
    aeval ((starRingEnd ℂ) z) P = (starRingEnd ℂ) (aeval z P) := by
  rw [aeval_def, aeval_def, hom_eval₂]
  congr 1
  ext r
  exact (hreal r).symm

theorem aeval_reverse_of_norm_eq_one {R : Type*} [CommRing R] [Algebra R ℂ] (P : R[X]) {z : ℂ}
    (hz : ‖z‖ = 1)
    (hreal : ∀ r : R, (starRingEnd ℂ) (algebraMap R ℂ r) = algebraMap R ℂ r := by intro r; simp) :
    aeval z P.reverse = z ^ P.natDegree * (starRingEnd ℂ) (aeval z P) := by
  have hz0 : z ≠ 0 := by intro h; rw [h, norm_zero] at hz; exact zero_ne_one hz
  have hinv : (starRingEnd ℂ) z = z⁻¹ := by
    rw [Complex.inv_def, Complex.normSq_eq_norm_sq, hz]; simp
  rw [aeval_reverse_eq_pow_mul_aeval_inv P hz0, ← aeval_conj P z hreal, hinv]

theorem aeval_eq_lead_mul_prod (u : ℝ[X]) (z : ℂ) :
    aeval z u =
      (u.leadingCoeff : ℂ) * ((u.map (algebraMap ℝ ℂ)).roots.map (fun a => z - a)).prod := by
  set U := u.map (algebraMap ℝ ℂ) with hU
  have hfac :=
    C_leadingCoeff_mul_prod_multiset_X_sub_C (p := U) IsAlgClosed.card_roots_eq_natDegree
  have hz : aeval z u = U.eval z := by rw [hU, eval_map, aeval_def]
  rw [hz]
  conv_lhs => rw [← hfac]
  rw [eval_mul, eval_C, eval_multiset_prod, Multiset.map_map]
  rw [hU, leadingCoeff_map_of_injective (algebraMap ℝ ℂ).injective]
  congr 2
  apply Multiset.map_congr rfl
  intro a _
  simp

theorem card_roots_map_complex (u : ℝ[X]) :
    Multiset.card (u.map (algebraMap ℝ ℂ)).roots = u.natDegree := by
  rw [IsAlgClosed.card_roots_eq_natDegree,
    natDegree_map_eq_of_injective (algebraMap ℝ ℂ).injective]

end BoydClean
