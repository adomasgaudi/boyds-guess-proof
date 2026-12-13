import GodelMonodromy.BoydClean.Reduction
import GodelMonodromy.BoydClean.CrossCheck.WorkingIdentities
import GodelMonodromy.BoydClean.Basic.Theta
import GodelMonodromy.BoydAssembly
import GodelMonodromy.BoydTeam.T4.SchurOfP
import GodelMonodromy.BoydTeam.T1.NoUnimodular
import GodelMonodromy.BoydTeam.T10.Chains

namespace BoydClean.CrossCheck.R2

open scoped Polynomial
open BoydClean

noncomputable section

theorem boydIneq_eq : BoydClean.BoydIneq = BoydAssembly.BoydIneq := rfl

theorem reciprocal_eq : BoydClean.Reciprocal = BoydAssembly.Reciprocal := rfl

theorem kIn_eq : BoydClean.kIn = BoydAssembly.kIn := rfl

theorem logMahler_eq : BoydClean.logMahler = BoydAssembly.xOut := rfl

theorem provedRow_eq : BoydClean.ProvedRow = BoydAssembly.ProvedRow := rfl

theorem admissible_iff (P : ℤ[X]) : BoydClean.Admissible P ↔ BoydAssembly.Admissible P :=
  admissible_iff_working P

theorem theta_from_clean {θ : ℝ} (hθ : θ ^ 3 = θ + 1) : θ ^ ((3 : ℝ) / 2) < 2 :=
  eq_plastic hθ ▸ plastic_rpow_three_halves_lt_two

theorem noUnimodularRoot_from_clean {P : ℤ[X]} (hP : BoydAssembly.Admissible P)
    (hr : ¬ BoydAssembly.Reciprocal P) : BoydAssembly.NoUnimodularRoot P :=
  noCircleRoot_of_not_reciprocal ((admissible_iff P).mpr hP) hr

theorem xOut_le_from_clean {P : ℤ[X]} (hP : BoydAssembly.Admissible P) {β₀ : ℂ}
    (hmax : ∀ β ∈ BoydAssembly.rts P, ‖β‖ ≤ ‖β₀‖) (h1 : 1 ≤ ‖β₀‖) :
    BoydAssembly.xOut P ≤ ((P.natDegree : ℝ) - BoydAssembly.kIn P) * Real.log ‖β₀‖ := by
  have hP' := (admissible_iff P).mpr hP
  have hk : (kIn P : ℝ) ≤ P.natDegree := by exact_mod_cast kIn_le hP'.monic
  refine (logMahler_le_mul_log_house hP').trans (mul_le_mul_of_nonneg_left ?_ (by linarith))
  exact Real.log_le_log (by linarith [one_le_house hP']) (house_le (by linarith) hmax)

theorem insideTrace_eq_Iin (P : ℤ[X]) (n : ℕ) : insideTrace P n = BoydTeam.T4.Iin P n := rfl

theorem outsideTrace_eq_Oout (P : ℤ[X]) (n : ℕ) : outsideTrace P n = BoydTeam.T4.Oout P n := rfl

theorem skewTrace_eq_Scoef {P : ℤ[X]} (hm : P.Monic) (hu : IsUnit (P.coeff 0)) (n : ℕ) :
    skewTrace P n = (BoydTeam.T4.Scoef P n : ℝ) :=
  skewTrace_eq_working hm hu n

theorem firstIndex_eq_mIdx {P : ℤ[X]} (hm : P.Monic) (hu : IsUnit (P.coeff 0))
    (hr : ¬ Reciprocal P) :
    firstIndex P = BoydTeam.T4.mIdx P hm hu hr :=
  firstIndex_eq_working hm hu hr

theorem index_bound_from_clean {P : ℤ[X]} (hP : BoydAssembly.Admissible P) (hu : IsUnit (P.coeff 0))
    (hr : ¬ BoydAssembly.Reciprocal P) :
    BoydTeam.T4.mIdx P hP.monic hu hr ≤ BoydAssembly.kIn P ∧
      BoydTeam.T4.mIdx P hP.monic hu hr ≤ P.natDegree - BoydAssembly.kIn P := by
  rw [← firstIndex_eq_mIdx hP.monic hu hr]
  exact index_bound ⟨(admissible_iff P).mpr hP, hu, hr⟩

theorem abs_Sm_ge_from_clean {P : ℤ[X]} (hm : P.Monic) (hu : IsUnit (P.coeff 0))
    (hr : ¬ (P.reverse = P ∨ P.reverse = -P)) :
    (BoydTeam.T4.mIdx P hm hu hr : ℤ) ≤ |BoydTeam.T4.Scoef P (BoydTeam.T4.mIdx P hm hu hr)| := by
  have h := firstIndex_le_abs_skewTrace hm hu hr
  rw [skewTrace_eq_Scoef hm hu, firstIndex_eq_mIdx hm hu hr] at h
  exact_mod_cast h

def schurHyp_from_clean {P : ℤ[X]} (hP : BoydAssembly.Admissible P) (hu : IsUnit (P.coeff 0))
    (hr : ¬ BoydAssembly.Reciprocal P) : BoydTeam.T4.SchurHyp P (BoydTeam.T4.mIdx P hP.monic hu hr)
        :=
  have hN : NonReciprocalUnit P := ⟨(admissible_iff P).mpr hP, hu, hr⟩
  have he := firstIndex_eq_mIdx hP.monic hu hr
  { C := logDerivCentre (schurParamIn P) (firstIndex P)
    Im' := -outsideTrace P (firstIndex P)
    γ := schurParamIn P
    γm := schurParamIn P (firstIndex P)
    γm' := schurParamOut P (firstIndex P)
    hγ := abs_schurParamIn_le hN.toCircleFreeUnit
    hγm := abs_schurParamIn_le hN.toCircleFreeUnit _
    hγm' := abs_schurParamOut_le P _
    hI := by rw [← he]; exact insideTrace_firstIndex_eq_affine hN
    hI' := by rw [← he]; exact neg_outsideTrace_firstIndex_eq_affine hN
    hO := by rw [← he, neg_neg]; rfl }

theorem lemma_S0_working_shape {P : ℤ[X]} (hP : BoydAssembly.Admissible P) (hu : IsUnit (P.coeff 0))
    (hr : ¬ BoydAssembly.Reciprocal P) :
    |(BoydTeam.T4.Scoef P (BoydTeam.T4.mIdx P hP.monic hu hr) : ℝ)| ≤
      4 * (BoydTeam.T4.mIdx P hP.monic hu hr : ℝ) * Real.sinh (BoydAssembly.xOut P) := by
  rw [← skewTrace_eq_Scoef hP.monic hu, ← firstIndex_eq_mIdx hP.monic hu hr]
  exact abs_skewTrace_firstIndex_le ⟨(admissible_iff P).mpr hP, hu, hr⟩

theorem datum_I_eq {k : ℕ} (hk : k ≤ 5) (P : ℤ[X]) hP hu hr hkP (n : ℕ) :
    (BoydTeam.T10.datum k hk P hP hu hr hkP).I n = insideTrace P n :=
  BoydTeam.T10.datum_I hk P hP hu hr hkP n

theorem datum_O_eq {k : ℕ} (hk : k ≤ 5) (P : ℤ[X]) hP hu hr hkP (n : ℕ) :
    (BoydTeam.T10.datum k hk P hP hu hr hkP).O n = outsideTrace P n :=
  BoydTeam.T10.datum_O hk P hP hu hr hkP n

theorem datum_m_eq {k : ℕ} (hk : k ≤ 5) (P : ℤ[X]) (hP : BoydAssembly.Admissible P) hu hr hkP :
    (BoydTeam.T10.datum k hk P hP hu hr hkP).m = firstIndex P :=
  datum_firstIndex hk P hP hu hr hkP

theorem datum_S_eq {k : ℕ} (hk : k ≤ 5) (P : ℤ[X]) (hP : BoydAssembly.Admissible P) hu hr hkP
    (n : ℕ) :
    (((BoydTeam.T10.datum k hk P hP hu hr hkP).S n : ℚ) : ℝ) = skewTrace P n :=
  datum_skewTrace hk P hP hu hr hkP n

end

end BoydClean.CrossCheck.R2
