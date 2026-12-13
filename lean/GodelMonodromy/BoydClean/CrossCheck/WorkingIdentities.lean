import GodelMonodromy.BoydClean.Appendix.ProgramIdentities
import GodelMonodromy.BoydClean.Reduction
import GodelMonodromy.BoydClean.Rows.Reciprocal.Row
import GodelMonodromy.BoydClean.Rows.Search.Certificate
import GodelMonodromy.BoydClean.Rows.Search.Radii
import GodelMonodromy.BoydTeam.T10.Chains
import GodelMonodromy.BoydTeam.T8.DPSchur
import GodelMonodromy.BoydTeam.T9.RecipT

namespace BoydClean

open scoped Polynomial PowerSeries

noncomputable section

theorem admissible_iff_working (P : ℤ[X]) : Admissible P ↔ BoydAssembly.Admissible P :=
  ⟨fun h => ⟨h.monic, h.irred, h.coeff0, h.noncyc⟩, fun h => ⟨h.monic, h.irred, h.coeff0, h.noncyc⟩⟩

theorem schurSeq_eq_working (g : ℝ⟦X⟧) (j : ℕ) : schurSeq g j = BoydTeam.T8.schurSeq g j := by
  induction j with
  | zero => rfl
  | succ j ih => rw [BoydClean.schurSeq, BoydTeam.T8.schurSeq, ih]; rfl

theorem schurParam_eq_working (g : ℝ⟦X⟧) (j : ℕ) :
    schurParam g j = BoydTeam.T8.schurPar g j := by
  rw [schurParam, BoydTeam.T8.schurPar, schurSeq_eq_working]

theorem skewTrace_eq_working {P : ℤ[X]} (hm : P.Monic) (hu : IsUnit (P.coeff 0)) (n : ℕ) :
    skewTrace P n = (BoydTeam.T4.Scoef P n : ℝ) := by
  rcases Nat.eq_zero_or_pos n with rfl | hn
  · rw [skewTrace, logDerivCoeff_zero, BoydTeam.T4.Scoef_zero, Int.cast_zero]
  · apply Complex.ofReal_injective
    rw [skewTrace_eq_skewPowerSum hm hu hn, show ((BoydTeam.T4.Scoef P n : ℝ) : ℂ) =
      ((BoydTeam.T4.Scoef P n : ℤ) : ℂ) by push_cast; rfl, BoydTeam.T4.Scoef_eq_roots hm hu n]
    rfl

theorem firstIndex_eq_working {P : ℤ[X]} (hm : P.Monic) (hu : IsUnit (P.coeff 0))
    (hr : ¬ Reciprocal P) :
    firstIndex P = BoydTeam.T4.mIdx P hm hu hr := by
  obtain ⟨h1, hne, hz⟩ := BoydTeam.T4.mIdx_spec hm hu hr
  have hm1 := one_le_firstIndex hm hu hr
  have hS : ∀ n, skewTrace P n = (BoydTeam.T4.Scoef P n : ℝ) := skewTrace_eq_working hm hu
  apply le_antisymm
  · by_contra h
    push Not at h
    have := skewTrace_of_lt hm1 h
    rw [hS] at this
    exact hne (by exact_mod_cast this)
  · by_contra h
    push Not at h
    have hq := firstIndex_le_abs_skewTrace hm hu hr
    rw [hS, hz _ hm1 h, Int.cast_zero, abs_zero] at hq
    have : (1 : ℝ) ≤ firstIndex P := by exact_mod_cast hm1
    linarith

theorem datum_insideTrace {k : ℕ} (hk : k ≤ 5) (P : ℤ[X]) hP hu hr hkP (n : ℕ) :
    (BoydTeam.T10.datum k hk P hP hu hr hkP).I n = insideTrace P n :=
  BoydTeam.T10.datum_I hk P hP hu hr hkP n

theorem datum_outsideTrace {k : ℕ} (hk : k ≤ 5) (P : ℤ[X]) hP hu hr hkP (n : ℕ) :
    (BoydTeam.T10.datum k hk P hP hu hr hkP).O n = outsideTrace P n :=
  BoydTeam.T10.datum_O hk P hP hu hr hkP n

theorem datum_firstIndex {k : ℕ} (hk : k ≤ 5) (P : ℤ[X]) (hP : BoydAssembly.Admissible P)
    hu hr hkP : (BoydTeam.T10.datum k hk P hP hu hr hkP).m = firstIndex P := by
  rw [BoydTeam.T10.datum_m, firstIndex_eq_working hP.monic hu hr]

theorem datum_skewTrace {k : ℕ} (hk : k ≤ 5) (P : ℤ[X]) (hP : BoydAssembly.Admissible P)
    hu hr hkP (n : ℕ) :
    (((BoydTeam.T10.datum k hk P hP hu hr hkP).S n : ℚ) : ℝ) = skewTrace P n := by
  rw [BoydTeam.T10.datum_S, skewTrace_eq_working hP.monic hu]
  push_cast
  rfl

theorem citedTheoremT_iff_working : CitedTheoremT ↔ BoydTeam.T9.TheoremT := by
  constructor
  · intro h P hP hr _ β hβ hmax
    have := h P ((admissible_iff_working P).mpr hP) hr
    rwa [house_eq_norm hβ hmax] at this
  · intro h P hP hr
    obtain ⟨β, hβ, heq⟩ := exists_root_norm_eq_house hP
    rw [← heq]
    exact h P ((admissible_iff_working P).mp hP) hr (offCircleShare_pos hP) β hβ
      fun b hb => heq ▸ norm_le_house hb

theorem searchProgramOutput_iff_working (d : ℕ) (ρ : ℝ) (L : List (List ℤ)) :
    SearchProgramOutput d ρ L ↔ BoydTeam.T5.SearchComplete d ρ L := Iff.rfl

theorem searchClass_iff_working (d : ℕ) (ρ : ℝ) :
    SearchClass d ρ ↔ BoydTeam.T5.SearchClass d ρ := Iff.rfl


end

end BoydClean
