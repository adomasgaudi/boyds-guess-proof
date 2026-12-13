import GodelMonodromy.BoydClean.Schur.RootCount
import GodelMonodromy.BoydClean.Schur.SchurCohnRecursion

namespace BoydClean

open Polynomial

noncomputable section

theorem aeval_ne_zero_of_natDegree_eq_zero {u : ℝ[X]} (hu : u ≠ 0) (hn : u.natDegree = 0)
    (z : ℂ) : aeval z u ≠ 0 := by
  intro hz
  rw [eq_C_of_natDegree_eq_zero hn, aeval_C] at hz
  exact absurd (by simpa using hz) (fun h : u.coeff 0 = 0 => hu (by
    rw [eq_C_of_natDegree_eq_zero hn, h, C_0]))

theorem noRootOnCircle_of_abs_schurCohnParam_lt : ∀ (n : ℕ) (u : ℝ[X]), u ≠ 0 →
    u.natDegree = n → (∀ j < n, |schurCohnParam (schurCohnSeq u j)| < 1) → NoRootOnCircle u
  | 0, u, hu, hn, _ => fun z hz => absurd hz (aeval_ne_zero_of_natDegree_eq_zero hu hn z)
  | n + 1, u, hu, hn, hγ => by
    have hγ0 : |schurCohnParam u| < 1 := hγ 0 (by omega)
    have hdeg := natDegree_schurCohnStep_of_abs_lt hu hγ0
    have hs := noRootOnCircle_of_abs_schurCohnParam_lt n (schurCohnStep u)
      (schurCohnStep_ne_zero hu hγ0 (by omega)) (by rw [hdeg, hn]; rfl)
      (fun j hj => by rw [schurCohnSeq_schurCohnStep]; exact hγ (j + 1) (by omega))
    intro z hz hz1
    have hz0 : z ≠ 0 := by
      rintro rfl
      simp at hz1
    have hX : z * aeval z (schurCohnStep u) = 0 := by
      have h := congrArg (aeval z) (X_mul_schurCohnStep u hu)
      rw [map_mul, aeval_X, map_sub, map_mul, aeval_C, aeval_reverse_of_norm_eq_one u hz1,
        hz] at h
      simpa using h
    exact hs z ((mul_eq_zero.mp hX).resolve_left hz0) hz1

theorem rootsInDisc_of_natDegree_eq_of_abs_lt : ∀ (n : ℕ) (u : ℝ[X]), u ≠ 0 →
    u.natDegree = n →
    (∀ j < n, |schurCohnParam (schurCohnSeq u j)| < 1) → RootsInDisc u
  | 0, u, hu, hn, _ => fun z hz => absurd hz (aeval_ne_zero_of_natDegree_eq_zero hu hn z)
  | n + 1, u, hu, hn, hγ => by
    have hγ0 : |schurCohnParam u| < 1 := hγ 0 (by omega)
    have hn1 : 1 ≤ u.natDegree := by omega
    have hdeg := natDegree_schurCohnStep_of_abs_lt hu hγ0
    have hs0 : schurCohnStep u ≠ 0 := by
      intro h
      have hrel := mul_one_sub_sq_schurCohnParam hu hγ0 hn1
      rw [h, mul_zero, reverse_zero, mul_zero, add_zero] at hrel
      have hc : (1 - schurCohnParam u ^ 2) ≠ 0 := by
        have : schurCohnParam u ^ 2 < 1 := by
          rw [← sq_abs]; nlinarith [abs_nonneg (schurCohnParam u)]
        linarith
      exact hu ((mul_eq_zero.mp hrel).resolve_left (fun h => hc (C_eq_zero.mp h)))
    have hs : RootsInDisc (schurCohnStep u) :=
      rootsInDisc_of_natDegree_eq_of_abs_lt n (schurCohnStep u) hs0 (by rw [hdeg, hn]; rfl)
        (fun j hj => by rw [schurCohnSeq_schurCohnStep]; exact hγ (j + 1) (by omega))
    intro z hz
    by_contra hge
    push Not at hge
    have hrel := congrArg (aeval z) (mul_one_sub_sq_schurCohnParam hu hγ0 hn1)
    rw [map_mul, hz, mul_zero, map_add, map_mul, map_mul, aeval_X, aeval_C] at hrel
    have hle := norm_reverse_le hs z hge
    have hzs : ‖z‖ * ‖aeval z (schurCohnStep u)‖ ≤
        |schurCohnParam u| * ‖aeval z (schurCohnStep u)‖ := by
      have e : z * aeval z (schurCohnStep u) =
          -(algebraMap ℝ ℂ (schurCohnParam u) * aeval z (schurCohnStep u).reverse) := by
        linear_combination -hrel
      calc ‖z‖ * ‖aeval z (schurCohnStep u)‖ = ‖z * aeval z (schurCohnStep u)‖ :=
            (norm_mul _ _).symm
        _ = |schurCohnParam u| * ‖aeval z (schurCohnStep u).reverse‖ := by
          rw [e, norm_neg, norm_mul]; simp
        _ ≤ |schurCohnParam u| * ‖aeval z (schurCohnStep u)‖ :=
          mul_le_mul_of_nonneg_left hle (abs_nonneg _)
    have h0 : ‖aeval z (schurCohnStep u)‖ = 0 := by
      nlinarith [norm_nonneg (aeval z (schurCohnStep u))]
    have := hs z (norm_eq_zero.mp h0)
    linarith

theorem rootsInDisc_of_abs_schurCohnParam_lt_by_induction {u : ℝ[X]} (hu : u ≠ 0)
    (h : ∀ j < u.natDegree, |schurCohnParam (schurCohnSeq u j)| < 1) : RootsInDisc u :=
  rootsInDisc_of_natDegree_eq_of_abs_lt _ u hu rfl h

end

end BoydClean
