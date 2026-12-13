import GodelMonodromy.BoydClean.Schur
import GodelMonodromy.BoydClean.Basic.ComplexEval
import GodelMonodromy.BoydClean.Schur.Complex.RealPart
import GodelMonodromy.BoydTeam.T8.DPSchur
import GodelMonodromy.BoydTeam.T8.SmythBlaschke
import GodelMonodromy.BoydTeam.T3.Blaschke2
import GodelMonodromy.BoydTeam.T1.SchurChain
import GodelMonodromy.BoydTeam.T2.SchurInterface
import GodelMonodromy.BoydEngine.Toeplitz
import GodelMonodromy.BoydTeam.T9.PisotK1
import GodelMonodromy.BoydTeam.T1.CircleRoots

namespace BoydClean.CrossCheck.R1

open PowerSeries Finset BoydClean

noncomputable section

theorem isSchur_iff_contrR (g : ℝ⟦X⟧) : IsSchur g ↔ BoydTeam.T8.ContrR g := Iff.rfl

theorem isSchurC_iff_contrC (f : ℂ⟦X⟧) : IsSchurC f ↔ BoydTeam.T8.ContrC f := Iff.rfl

theorem schurStep_eq_sstep (g : ℝ⟦X⟧) : schurStep g = BoydTeam.T8.sstep g := rfl

theorem schurSeq_eq_T8 (g : ℝ⟦X⟧) (j : ℕ) : schurSeq g j = BoydTeam.T8.schurSeq g j := by
  induction j with
  | zero => rfl
  | succ j ih => rw [BoydClean.schurSeq, BoydTeam.T8.schurSeq, ih]; rfl

theorem schurParam_eq_T8 (g : ℝ⟦X⟧) (j : ℕ) : schurParam g j = BoydTeam.T8.schurPar g j := by
  rw [schurParam, BoydTeam.T8.schurPar, schurSeq_eq_T8]

theorem first_order_from_clean {g : ℝ⟦X⟧} (hg : BoydTeam.T8.ContrR g) {n : ℕ} (hn : 1 ≤ n) :
    (coeff 0 g) ^ 2 ≤ 1 ∧ |coeff n g| ≤ 1 - (coeff 0 g) ^ 2 :=
  ⟨IsSchur.sq_coeff_zero_le_one hg, IsSchur.abs_coeff_le_one_sub_sq hg hn⟩

theorem rigid_from_clean {g : ℝ⟦X⟧} (hg : BoydTeam.T8.ContrR g) (h : (coeff 0 g) ^ 2 = 1) :
    g = C (coeff 0 g) :=
  IsSchur.eq_C_of_sq_coeff_zero_eq_one hg h

theorem contr_sstep_from_clean {g : ℝ⟦X⟧} (hg : BoydTeam.T8.ContrR g) :
    BoydTeam.T8.ContrR (BoydTeam.T8.sstep g) :=
  IsSchur.schurStep hg

theorem T1_step_eq_schurStep (c : ℝ⟦X⟧) : BoydTeam.T1.step c = schurStep c := by
  unfold BoydTeam.T1.step
  have hg : BoydTeam.T1.g0 c = coeff 0 c := by
    rw [BoydTeam.T1.g0, coeff_zero_eq_constantCoeff_apply]
  rw [hg]
  split_ifs with h
  · have hinv : (1 - C (coeff 0 c) * c)⁻¹ = 0 := by
      rw [PowerSeries.inv_eq_zero, map_sub, map_one, map_mul, constantCoeff_C,
        ← coeff_zero_eq_constantCoeff_apply, ← sq, h, sub_self]
    rw [schurStep, BoydClean.mobius, hinv, mul_zero]
    ext n; simp [BoydClean.shift]
  · have hx := BoydTeam.T1.X_mul_shift (g := c - C (coeff 0 c)) (by simp)
    rw [schurStep, BoydClean.mobius]
    conv_rhs => rw [← hx, mul_assoc, BoydClean.shift_X_mul]

theorem T1_gam_eq_schurParam (c : ℝ⟦X⟧) (j : ℕ) : BoydTeam.T1.gam c j = schurParam c j := by
  have hiter : ∀ j, BoydTeam.T1.iter c j = schurSeq c j := by
    intro j
    induction j with
    | zero => rfl
    | succ j ih => rw [BoydTeam.T1.iter_succ, ih, T1_step_eq_schurStep]; rfl
  rw [BoydTeam.T1.gam, hiter, BoydTeam.T1.g0, schurParam, coeff_zero_eq_constantCoeff_apply]

theorem T1_gam_eq_of_dvd_from_clean {c c' : ℝ⟦X⟧} {N : ℕ} (hd : (X : ℝ⟦X⟧) ^ N ∣ c - c') {j : ℕ}
    (hj : j < N) : BoydTeam.T1.gam c j = BoydTeam.T1.gam c' j := by
  rw [T1_gam_eq_schurParam, T1_gam_eq_schurParam]
  exact schurParam_eq_of_dvd hd hj

theorem logDerivCoeff_eq_T1_Ico (c : ℝ⟦X⟧) (n : ℕ) : logDerivCoeff c n = BoydTeam.T1.Ico c n := rfl

theorem rootsInDisc_iff_T3 (u : Polynomial ℝ) : RootsInDisc u ↔ BoydTeam.T3.Blaschke.RootsIn u :=
  Iff.rfl

theorem schurCohnStep_eq_T3 (u : Polynomial ℝ) : schurCohnStep u = BoydTeam.T3.Blaschke.step u :=
  rfl

theorem schurCohnSeq_eq_T3 (u : Polynomial ℝ) (j : ℕ) :
    schurCohnSeq u j = BoydTeam.T3.Blaschke.chain u j := by
  induction j with
  | zero => rfl
  | succ j ih => rw [schurCohnSeq, BoydTeam.T3.Blaschke.chain, ih]; rfl

theorem schurParam_blaschke_eq_T3 {u : Polynomial ℝ} (hu : BoydTeam.T3.Blaschke.RootsIn u) {j : ℕ}
    (hj : j ≤ u.natDegree) :
    schurParam (blaschke u) j = BoydTeam.T3.Blaschke.gam (BoydTeam.T3.Blaschke.chain u j) := by
  rw [schurParam_blaschke hu hj, schurCohnSeq_eq_T3]
  rfl

theorem norm_reflect_le_from_clean {u : Polynomial ℝ} (hu : BoydTeam.T3.Blaschke.RootsIn u) (z : ℂ)
    (hz : 1 ≤ ‖z‖) :
    ‖Polynomial.aeval z (Polynomial.reflect u.natDegree u)‖ ≤ ‖Polynomial.aeval z u‖ :=
  norm_reverse_le hu z hz

theorem irreducible_reverse_from_clean {P : Polynomial ℤ} (hirr : Irreducible P) (hm : P.Monic)
    (h0 : P.coeff 0 ≠ 0) : Irreducible P.reverse :=
  BoydClean.irreducible_reverse hirr (by rw [hm.leadingCoeff]; exact isUnit_one) h0

theorem aeval_reverse_circle_from_clean (P : Polynomial ℤ) {z : ℂ} (hz : ‖z‖ = 1) :
    Polynomial.aeval z P.reverse = z ^ P.natDegree * (starRingEnd ℂ) (Polynomial.aeval z P) :=
  aeval_reverse_of_norm_eq_one P hz

theorem toeplitzForm_eq_TF : @toeplitzForm = @BoydEngine.Toeplitz.TF := rfl

theorem toeplitz_psd_from_clean {ι : Type*} (s : Finset ι) (z : ι → ℂ) (ρ : ℝ)
    (hz : ∀ r ∈ s, ‖(ρ : ℂ) * z r‖ ≤ 1) {M : ℕ} (x : Fin M → ℝ) :
    0 ≤ BoydEngine.Toeplitz.TF (fun k => (∑ r ∈ s, ((ρ : ℂ) * z r) ^ k).re) x x :=
  toeplitz_psd s (fun r => (ρ : ℂ) * z r) hz x

theorem hankelForm_eq_TF_xv_yv (c : ℕ → ℝ) {m : ℕ} (U : Fin m → ℝ) :
    hankelForm c U =
      BoydEngine.Toeplitz.TF c (BoydEngine.Toeplitz.xv U) (BoydEngine.Toeplitz.yv U) :=
  (BoydEngine.Toeplitz.TF_xy c U).symm

theorem leaf_test_from_clean {ι : Type*} (s : Finset ι) (z : ι → ℂ) (ρ : ℝ)
    (hz : ∀ r ∈ s, ‖(ρ : ℂ) * z r‖ ≤ 1) {m : ℕ} (U : Fin m → ℝ) :
    |BoydEngine.Toeplitz.TF (fun k => (∑ r ∈ s, ((ρ : ℂ) * z r) ^ k).re)
        (BoydEngine.Toeplitz.xv U) (BoydEngine.Toeplitz.yv U)|
      ≤ BoydEngine.Toeplitz.TF (fun k => (∑ r ∈ s, ((ρ : ℂ) * z r) ^ k).re) U U := by
  rw [← hankelForm_eq_TF_xv_yv]
  exact abs_hankelForm_le_toeplitzForm s (fun r => (ρ : ℂ) * z r) hz U

end

end BoydClean.CrossCheck.R1
