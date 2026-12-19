import GodelMonodromy.BoydClean.Schur.Algorithm

namespace BoydClean

open PowerSeries Finset

noncomputable section

theorem IsSchur.eq_C_of_sq_coeff_zero_eq_one {g : ℝ⟦X⟧} (hg : IsSchur g) (h : (coeff 0 g) ^ 2 = 1) :
    g = C (coeff 0 g) := by
  ext n
  rcases n with _ | n
  · simp
  · have := hg.abs_coeff_le_one_sub_sq (n := n + 1) (by omega)
    rw [h, sub_self] at this
    rw [coeff_C]
    simp only [show n + 1 ≠ 0 by omega, ↓reduceIte]
    exact abs_nonpos_iff.mp this

theorem IsSchur.eq_of_schurParam_eq_of_le {g g' : ℝ⟦X⟧} (hg : IsSchur g)
    (hg' : IsSchur g') {n : ℕ} (hunimod : (schurParam g n) ^ 2 = 1)
    (h : ∀ j ≤ n, schurParam g j = schurParam g' j) :
    g = g' := by
  induction n generalizing g g' with
  | zero =>
    have h0 : coeff 0 g = coeff 0 g' := h 0 le_rfl
    rw [hg.eq_C_of_sq_coeff_zero_eq_one hunimod,
      hg'.eq_C_of_sq_coeff_zero_eq_one (by rw [← h0]; exact hunimod), h0]
  | succ n ih =>
    have h0 : coeff 0 g = coeff 0 g' := h 0 (Nat.zero_le _)
    by_cases heq : (coeff 0 g) ^ 2 = 1
    · rw [hg.eq_C_of_sq_coeff_zero_eq_one heq,
        hg'.eq_C_of_sq_coeff_zero_eq_one (by rw [← h0]; exact heq), h0]
    · have hs : BoydClean.schurStep g = BoydClean.schurStep g' :=
        ih hg.schurStep hg'.schurStep (by rw [schurParam_schurStep]; exact hunimod)
          (fun j hj => by
            rw [schurParam_schurStep, schurParam_schurStep]; exact h (j + 1) (by omega))
      calc g = BoydClean.inverseSchurStep (coeff 0 g) (BoydClean.schurStep g) :=
            (inverseSchurStep_schurStep heq).symm
        _ = BoydClean.inverseSchurStep (coeff 0 g') (BoydClean.schurStep g') := by rw [hs, h0]
        _ = g' := inverseSchurStep_schurStep (h0 ▸ heq)

end

end BoydClean
