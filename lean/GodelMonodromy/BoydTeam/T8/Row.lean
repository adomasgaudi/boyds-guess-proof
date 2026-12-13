import GodelMonodromy.BoydAssembly

/-!
# T8: the row `k ≥ d/3` (Theorem A) from Smyth's inequality

AI-only (Lean team member T8, 12 Dec 2026), unrefereed.  New file, edits nothing.

**Statement discharged.**  The field `BoydAssembly.RowInputs.thmA` has the type
`∀ P, Admissible P → ¬ Reciprocal P → IsUnit (P.coeff 0) → P.natDegree ≤ 3 * kIn P → BoydIneq θ P`.
`thmA_of_smyth` proves exactly this type from ONE explicit hypothesis, `SmythHyp θ`
(Smyth 1971: `M(P) ≥ θ` for non-reciprocal `P`), stated with **Mathlib's** Mahler measure
`Polynomial.mahlerMeasure` (defined by the circle average of `log |P|`), so that the bridge
"Mahler measure = product of the roots outside the circle" (Jensen's formula, Mathlib's
`logMahlerMeasure_eq_log_leadingCoeff_add_sum_log_roots`) is proved here, not assumed.

Proof of the row: `log M = xOut P ≤ (d - k) log house` (`BoydAssembly.xOut_le`), `3 (d - k) ≤ 2 d`,
so `d log house ≥ (3/2) log M ≥ (3/2) log θ`.
-/

namespace BoydTeam.T8

open Polynomial BoydAssembly

noncomputable section

/-- The complex image of an integer polynomial. -/
abbrev toC (P : ℤ[X]) : ℂ[X] := P.map (algebraMap ℤ ℂ)

/-- **HYPOTHESIS `SmythHyp θ`** (Smyth, Bull. LMS 3 (1971); restated by Bazylewicz 1976, Rhin–Wu 2007,
Dixon–Dubickas 2004): every admissible non-reciprocal unit `P` has Mahler measure `≥ θ`.
(Smyth's theorem needs neither irreducibility nor non-cyclotomy; the premises here are only those the
row needs, which makes the hypothesis as weak as possible.) -/
def SmythHyp (θ : ℝ) : Prop :=
  ∀ P : ℤ[X], Admissible P → ¬ Reciprocal P → IsUnit (P.coeff 0) → θ ≤ (toC P).mahlerMeasure

/-- The general (Bazylewicz) form of Smyth's theorem: monic, `P(0) ≠ 0`, non-reciprocal. -/
def SmythGeneral (θ : ℝ) : Prop :=
  ∀ P : ℤ[X], P.Monic → P.coeff 0 ≠ 0 → ¬ Reciprocal P → θ ≤ (toC P).mahlerMeasure

theorem smythHyp_of_general {θ : ℝ} (h : SmythGeneral θ) : SmythHyp θ :=
  fun P hP hnr _ => h P hP.monic hP.coeff0 hnr

/-! ## Jensen bridge: `log M(P) = xOut P` for monic `P` -/

theorem sum_posLog_eq_xOut (s : Multiset ℂ) :
    (s.map (fun a => Real.posLog ‖a‖)).sum =
      ((s.filter (fun β => 1 < ‖β‖)).map (fun β => Real.log ‖β‖)).sum := by
  induction s using Multiset.induction_on with
  | empty => simp
  | cons a s ih =>
    rw [Multiset.map_cons, Multiset.sum_cons, ih]
    by_cases ha : 1 < ‖a‖
    · rw [Multiset.filter_cons_of_pos (p := fun β : ℂ => 1 < ‖β‖) s ha, Multiset.map_cons, Multiset.sum_cons,
        Real.posLog_eq_log (by rw [abs_of_nonneg (norm_nonneg _)]; exact ha.le)]
    · rw [Multiset.filter_cons_of_neg (p := fun β : ℂ => 1 < ‖β‖) s ha]
      push Not at ha
      have : Real.posLog ‖a‖ = 0 :=
        (Real.posLog_eq_zero_iff _).mpr (by rw [abs_of_nonneg (norm_nonneg _)]; exact ha)
      rw [this, zero_add]

/-- **Jensen** (via Mathlib): for monic integer `P`, `log M(P) = Σ_{|β| > 1} log |β| = xOut P`. -/
theorem logMahlerMeasure_eq_xOut {P : ℤ[X]} (hm : P.Monic) :
    (toC P).logMahlerMeasure = xOut P := by
  rw [logMahlerMeasure_eq_log_leadingCoeff_add_sum_log_roots]
  have hlc : (toC P).leadingCoeff = 1 := (hm.map (algebraMap ℤ ℂ)).leadingCoeff
  rw [hlc, norm_one, Real.log_one, zero_add, xOut, rts, aroots_def]
  exact sum_posLog_eq_xOut _

theorem mahlerMeasure_eq_exp_xOut {P : ℤ[X]} (hm : P.Monic) :
    (toC P).mahlerMeasure = Real.exp (xOut P) := by
  have hne : toC P ≠ 0 := (hm.map (algebraMap ℤ ℂ)).ne_zero
  rw [← logMahlerMeasure_eq_xOut hm, logMahlerMeasure_eq_log_MahlerMeasure,
    Real.exp_log (mahlerMeasure_pos_of_ne_zero hne)]

/-! ## The row -/

/-- **Row `k ≥ d/3` (Theorem A)**, given Smyth's inequality as the single hypothesis.
Its type is exactly the field `BoydAssembly.RowInputs.thmA`. -/
theorem thmA_of_smyth {θ : ℝ} (hθ : θ ^ 3 = θ + 1) (hS : SmythHyp θ) :
    ∀ P : ℤ[X], Admissible P → ¬ Reciprocal P → IsUnit (P.coeff 0) → P.natDegree ≤ 3 * kIn P →
      BoydIneq θ P := by
  intro P hP hnr hunit hk
  have hθ1 := theta_gt_one hθ
  have hθ0 : 0 < θ := by linarith
  obtain ⟨β0, hβ0, hmax⟩ := exists_max_root hP
  refine ⟨β0, hβ0, ?_⟩
  have h1 : 1 ≤ ‖β0‖ := one_le_max hP hunit hmax
  have hx := xOut_le hP hmax h1
  have hM : θ ≤ Real.exp (xOut P) := mahlerMeasure_eq_exp_xOut hP.monic ▸ hS P hP hnr hunit
  have hlogθ : Real.log θ ≤ xOut P := by
    have := Real.log_le_log hθ0 hM
    rwa [Real.log_exp] at this
  have hlogh : 0 ≤ Real.log ‖β0‖ := Real.log_nonneg h1
  have hkd : (P.natDegree : ℝ) ≤ 3 * (kIn P : ℝ) := by exact_mod_cast hk
  have hkle : (kIn P : ℝ) ≤ P.natDegree := by exact_mod_cast kIn_le hP
  -- `(3/2) log θ ≤ d log house`
  have key : (3 / 2 : ℝ) * Real.log θ ≤ (P.natDegree : ℝ) * Real.log ‖β0‖ := by
    have h3 : 3 * ((P.natDegree : ℝ) - kIn P) ≤ 2 * P.natDegree := by linarith
    nlinarith [mul_le_mul_of_nonneg_right h3 hlogh]
  have hβpos : 0 < ‖β0‖ := by linarith
  rw [Real.rpow_def_of_pos hθ0, ← Real.rpow_natCast, Real.rpow_def_of_pos hβpos]
  apply Real.exp_le_exp.mpr
  linarith

/-- The same, from the general (Bazylewicz) form. -/
theorem thmA_of_smythGeneral {θ : ℝ} (hθ : θ ^ 3 = θ + 1) (hS : SmythGeneral θ) :
    ∀ P : ℤ[X], Admissible P → ¬ Reciprocal P → IsUnit (P.coeff 0) → P.natDegree ≤ 3 * kIn P →
      BoydIneq θ P :=
  thmA_of_smyth hθ (smythHyp_of_general hS)

end

end BoydTeam.T8

#print axioms BoydTeam.T8.logMahlerMeasure_eq_xOut
#print axioms BoydTeam.T8.thmA_of_smyth
