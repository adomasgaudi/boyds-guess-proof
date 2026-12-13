import GodelMonodromy.BoydClean.Basic.Roots
import Mathlib.Algebra.Polynomial.Eval.Irreducible

namespace BoydClean

open Polynomial

noncomputable section

structure Normal (P T : ℤ[X]) (d : ℕ) : Prop where
  monic : T.Monic
  deg : T.natDegree = d
  subleadNonneg : 0 ≤ T.coeff (d - 1)
  constUnit : T.coeff 0 = 1 ∨ T.coeff 0 = -1
  irred : Irreducible T
  roots : ∀ β ∈ rts T, ∃ γ ∈ rts P, ‖γ‖ = ‖β‖
  cyc : ∀ N, 0 < N → T ∣ X ^ N - 1 → ∃ M, 0 < M ∧ P ∣ X ^ M - 1

theorem coeff_comp_negX (P : ℤ[X]) (n : ℕ) : (P.comp (-X)).coeff n = (-1) ^ n * P.coeff n := by
  rw [show (-X : ℤ[X]) = C (-1) * X by simp, comp_C_mul_X_coeff]; ring

theorem neg_one_pow_sq (n : ℕ) : ((-1 : ℤ) ^ n) * (-1) ^ n = 1 := by
  rw [← mul_pow]; norm_num

theorem normal_self {P : ℤ[X]} (hP : Admissible P) (hu : IsUnit (P.coeff 0))
    (ha : 0 ≤ P.coeff (P.natDegree - 1)) : Normal P P P.natDegree where
  monic := hP.monic
  deg := rfl
  subleadNonneg := ha
  constUnit := Int.isUnit_iff.mp hu
  irred := hP.irred
  roots := fun β hβ => ⟨β, hβ, rfl⟩
  cyc := fun N hN h => ⟨N, hN, h⟩

theorem normal_flip {P : ℤ[X]} (hP : Admissible P) (hu : IsUnit (P.coeff 0))
    (ha : P.coeff (P.natDegree - 1) < 0) :
    Normal P (C ((-1) ^ P.natDegree) * P.comp (-X)) P.natDegree := by
  set d := P.natDegree with hd
  have hd1 : 0 < d := hP.natDegree_pos
  set T := C ((-1 : ℤ) ^ d) * P.comp (-X) with hT
  have hcoeff : ∀ n, T.coeff n = (-1) ^ d * ((-1) ^ n * P.coeff n) := by
    intro n; rw [hT, coeff_C_mul, coeff_comp_negX]
  have hdegc : (P.comp (-X)).natDegree = d := by
    rw [natDegree_comp]; simp [hd]
  have hdeg : T.natDegree = d := by
    rw [hT, natDegree_C_mul (pow_ne_zero _ (by norm_num)), hdegc]
  have hne : ∀ β : ℂ, aeval β T = (-1) ^ d * aeval (-β) P := by
    intro β; simp [hT, aeval_comp]
  refine ⟨?_, hdeg, ?_, ?_, ?_, ?_, ?_⟩
  · have hc1 : P.coeff d = 1 := hP.monic.coeff_natDegree
    rw [Monic, leadingCoeff, hdeg, hcoeff, hc1, mul_one, neg_one_pow_sq]
  · rw [hcoeff]
    have : (-1 : ℤ) ^ d * (-1) ^ (d - 1) = -1 := by
      obtain ⟨e, he⟩ : ∃ e, d = e + 1 := ⟨d - 1, by omega⟩
      rw [he, Nat.add_sub_cancel, pow_succ]
      linear_combination (-1 : ℤ) * neg_one_pow_sq e
    rw [← mul_assoc, this]; linarith
  · rw [hcoeff, pow_zero, one_mul]
    rcases Int.isUnit_iff.mp hu with h | h <;> rw [h] <;>
      rcases neg_one_pow_eq_or ℤ d with h' | h' <;> rw [h'] <;> norm_num
  · rw [hT]
    refine (irreducible_isUnit_mul (isUnit_C.mpr ((isUnit_one.neg).pow d))).mpr ?_
    have e : P.comp (-X) = (algEquivAevalNegX : ℤ[X] ≃ₐ[ℤ] ℤ[X]) P := by
      simp [algEquivAevalNegX, comp_eq_aeval]
    rw [e]
    exact (MulEquiv.irreducible_iff _).mpr hP.irred
  · intro β hβ
    refine ⟨-β, ?_, norm_neg β⟩
    rw [mem_aroots] at hβ ⊢
    refine ⟨hP.monic.ne_zero, ?_⟩
    have h := hβ.2
    rw [hne] at h
    have hp : ((-1 : ℂ) ^ d) ≠ 0 := pow_ne_zero _ (by norm_num)
    exact (mul_eq_zero.mp h).resolve_left hp
  · intro N hN hdvd
    refine ⟨2 * N, by omega, ?_⟩
    obtain ⟨q, hq⟩ := hdvd
    have h2 := congrArg (fun p : ℤ[X] => p.comp (-X)) hq
    simp only [hT, mul_comp, C_comp, comp_neg_X_comp_neg_X, sub_comp, X_pow_comp, one_comp] at h2
    have hfac : (X : ℤ[X]) ^ (2 * N) - 1 = ((-X) ^ N - 1) * ((-X) ^ N + 1) := by
      have : ((-X : ℤ[X]) ^ N) * (-X) ^ N = X ^ (2 * N) := by
        rw [← mul_pow, neg_mul_neg, pow_mul, sq]
      linear_combination -this
    rw [hfac]
    refine Dvd.dvd.mul_right ?_ _
    exact ⟨C ((-1) ^ d) * q.comp (-X), by rw [h2]; ring⟩

theorem exists_normal {P : ℤ[X]} (hP : Admissible P) (hu : IsUnit (P.coeff 0)) :
    ∃ T, Normal P T P.natDegree := by
  by_cases ha : 0 ≤ P.coeff (P.natDegree - 1)
  · exact ⟨P, normal_self hP hu ha⟩
  · exact ⟨_, normal_flip hP hu (by omega)⟩

end

end BoydClean
