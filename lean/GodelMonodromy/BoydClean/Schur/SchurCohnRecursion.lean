import GodelMonodromy.BoydClean.Schur.SchurCohn

namespace BoydClean

open Polynomial Complex

theorem schurCohnSeq_schurCohnStep (u : ℝ[X]) (j : ℕ) :
    schurCohnSeq (schurCohnStep u) j = schurCohnSeq u (j + 1) := by
  induction j with
  | zero => rfl
  | succ j ih => rw [schurCohnSeq, ih]; rfl

theorem mul_one_sub_sq_schurCohnParam {u : ℝ[X]} (hu : u ≠ 0) (hγ : |schurCohnParam u| < 1)
    (hn : 1 ≤ u.natDegree) :
    C (1 - schurCohnParam u ^ 2) * u =
      X * schurCohnStep u + C (schurCohnParam u) * (schurCohnStep u).reverse := by
  rw [reverse_schurCohnStep_of_abs_lt hu hγ hn, X_mul_schurCohnStep u hu, map_sub, map_one, map_pow]
  ring

theorem schurCohnStep_ne_zero {u : ℝ[X]} (hu : u ≠ 0) (hγ : |schurCohnParam u| < 1)
    (hn : 1 ≤ u.natDegree) : schurCohnStep u ≠ 0 := by
  intro h
  have hrel := mul_one_sub_sq_schurCohnParam hu hγ hn
  rw [h, mul_zero, reverse_zero, mul_zero, add_zero] at hrel
  have hc : (1 - schurCohnParam u ^ 2) ≠ 0 := by
    have : schurCohnParam u ^ 2 < 1 := by
      rw [← sq_abs]
      nlinarith [abs_nonneg (schurCohnParam u)]
    linarith
  exact hu ((mul_eq_zero.mp hrel).resolve_left (fun h => hc (C_eq_zero.mp h)))

end BoydClean
