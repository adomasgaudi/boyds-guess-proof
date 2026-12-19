import GodelMonodromy.BoydClean.Reduction.SchurParams
import GodelMonodromy.BoydClean.Basic.UnitCircle
import GodelMonodromy.BoydClean.Schur.Rigidity

namespace BoydClean

open scoped Polynomial
open PowerSeries

noncomputable section

theorem shared_schurParams_le_depth {g g' : ℝ⟦X⟧} (hg : IsSchur g) (hg' : IsSchur g') {a b m : ℕ}
    (ha : ∀ j < a, |schurParam g j| < 1) (ha' : |schurParam g a| = 1)
    (hb : ∀ j < b, |schurParam g' j| < 1) (hb' : |schurParam g' b| = 1)
    (hshare : ∀ j < m, schurParam g j = schurParam g' j) (hne : g ≠ g') : m ≤ a := by
  by_contra hma
  push Not at hma
  rcases lt_trichotomy a b with hab | rfl | hab
  · have := hb a hab
    rw [← hshare a hma, ha'] at this
    exact lt_irrefl _ this
  · refine hne (hg.eq_of_schurParam_eq_of_le hg' (n := a) ?_ fun j hj => hshare j (by omega))
    rw [← sq_abs, ha', one_pow]
  · have := ha b hab
    rw [hshare b (by omega), hb'] at this
    exact lt_irrefl _ this

theorem shared_schurParams_le {g g' : ℝ⟦X⟧} (hg : IsSchur g) (hg' : IsSchur g') {a b m : ℕ}
    (ha : ∀ j < a, |schurParam g j| < 1) (ha' : |schurParam g a| = 1)
    (hb : ∀ j < b, |schurParam g' j| < 1) (hb' : |schurParam g' b| = 1)
    (hshare : ∀ j < m, schurParam g j = schurParam g' j) (hne : g ≠ g') : m ≤ a ∧ m ≤ b :=
  ⟨shared_schurParams_le_depth hg hg' ha ha' hb hb' hshare hne,
    shared_schurParams_le_depth hg' hg hb hb' ha ha' (fun j hj => (hshare j hj).symm) (Ne.symm hne)⟩

theorem blaschkeIn_ne_blaschkeOut {P : ℤ[X]}
    (hP : NonReciprocalUnit P) : blaschkeIn P ≠ blaschkeOut P := by
  have hC := hP.toCircleFreeUnit
  intro h
  have hout : blaschkeOut P ≠ 0 := by
    intro h0
    have := coeff_zero_blaschkeOut P
    rw [h0, map_zero] at this
    exact (Real.exp_pos _).ne' this.symm
  rw [blaschkeIn_eq_recipRatio_mul hC] at h
  have h1 : recipRatioReal P = 1 := mul_right_cancel₀ hout (h.trans (one_mul _).symm)
  have h2 : recipRatio P = 1 := by
    apply PowerSeries.map_injective (algebraMap ℤ ℝ) (RingHom.injective_int _)
    rw [map_one]; exact h1
  exact hP.notReciprocal ((recipRatio_eq_one_iff hC.monic hC.unit).mp h2)

theorem index_bound {P : ℤ[X]} (hP : NonReciprocalUnit P) :
    firstIndex P ≤ kIn P ∧ firstIndex P ≤ P.natDegree - kIn P := by
  have hC := hP.toCircleFreeUnit
  exact shared_schurParams_le (isSchur_blaschkeIn hC) (isSchur_blaschkeOut P)
    (fun j hj => abs_schurParamIn_lt hC hj) (abs_schurParamIn_depth hC)
    (fun j hj => abs_schurParamOut_lt hC hj) (abs_schurParamOut_depth hC)
    (fun j hj => schurParams_shared hC hj) (blaschkeIn_ne_blaschkeOut hP)

end

end BoydClean
