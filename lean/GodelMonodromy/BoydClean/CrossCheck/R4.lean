import GodelMonodromy.BoydClean.CrossCheck.R1
import GodelMonodromy.BoydClean.CrossCheck.R2
import GodelMonodromy.BoydClean.Rows.Smyth.Row
import GodelMonodromy.BoydClean.Appendix.DufresnoyPisotTree
import GodelMonodromy.BoydClean.CrossCheck.WorkingIdentities
import GodelMonodromy.BoydTeam.T8.DPTreeProof
import GodelMonodromy.BoydClean.Rows.Reciprocal.Row
import GodelMonodromy.BoydClean.Rows.Search.Row
import GodelMonodromy.BoydClean.Reduction.Remainder
import GodelMonodromy.BoydTeam.T8.SmythProof
import GodelMonodromy.BoydTeam.T8.DPGlue
import GodelMonodromy.BoydTeam.T9.Kronecker
import GodelMonodromy.BoydTeam.T5.Rho
import GodelMonodromy.BoydTeam.T2.SearchStart
import GodelMonodromy.BoydTeam.T3.Crude
import GodelMonodromy.BoydF345A.Elementary

namespace BoydClean.CrossCheck.R4

open scoped Polynomial
open BoydClean BoydClean.CrossCheck.R2

noncomputable section

theorem row_nonunit_from_clean {θ : ℝ} (hθ : θ ^ 3 = θ + 1) {P : ℤ[X]}
    (hP : BoydAssembly.Admissible P)
    (hu : ¬ IsUnit (P.coeff 0)) : BoydAssembly.BoydIneq θ P :=
  (boydIneq_iff_plastic hθ P).mpr (row_nonunit ((admissible_iff P).mpr hP) hu)

theorem thmA_from_clean {θ : ℝ} (hθ : θ ^ 3 = θ + 1) :
    ∀ P : ℤ[X], BoydAssembly.Admissible P → ¬ BoydAssembly.Reciprocal P → IsUnit (P.coeff 0) →
      P.natDegree ≤ 3 * BoydAssembly.kIn P → BoydAssembly.BoydIneq θ P :=
  fun P hP hr hu hk =>
    (boydIneq_iff_plastic hθ P).mpr (row_many_inside ⟨(admissible_iff P).mpr hP, hu, hr⟩ hk)

theorem k1_from_clean {θ : ℝ} (hθ : θ ^ 3 = θ + 1) {P : ℤ[X]} (hP : BoydAssembly.Admissible P)
    (hu : IsUnit (P.coeff 0)) (hr : ¬ BoydAssembly.Reciprocal P) (hk : BoydAssembly.kIn P = 1)
    (hd : 9 ≤ P.natDegree) : BoydAssembly.BoydIneq θ P :=
  (boydIneq_iff_plastic hθ P).mpr
    (row_one_inside_proved ⟨(admissible_iff P).mpr hP, hu, hr⟩ hk hd)

theorem theoremT_iff : CitedTheoremT ↔ BoydTeam.T9.TheoremT := by
  constructor
  · intro h P hP hr _ β hβ hmax
    have := h P ((admissible_iff P).mpr hP) hr
    rwa [house_eq_norm hβ hmax] at this
  · intro h P hP hr
    obtain ⟨β, hβ, heq⟩ := exists_root_norm_eq_house hP
    rw [← heq]
    exact h P ((admissible_iff P).mp hP) hr (offCircleShare_pos hP) β hβ
      fun b hb => heq ▸ norm_le_house hb

theorem thmT_from_clean {θ : ℝ} (hθ : θ ^ 3 = θ + 1) (HT : BoydTeam.T9.TheoremT) :
    ∀ P : ℤ[X], BoydAssembly.Admissible P → BoydAssembly.Reciprocal P → BoydAssembly.BoydIneq θ P :=
  fun P hP hr => (boydIneq_iff_plastic hθ P).mpr
    (row_reciprocal (theoremT_iff.mpr HT) ((admissible_iff P).mpr hP) hr)

theorem intPrune_iff (ρ : ℝ) (s : ℕ → ℤ) : IntPrune ρ s ↔ BoydTeam.T5.IntPrune ρ s := Iff.rfl

theorem newtonSeq_iff (P : ℤ[X]) (d : ℕ) (s : ℕ → ℤ) :
    NewtonSeq P d s ↔ BoydTeam.T5.NewtonSeq P d s := Iff.rfl

theorem searchClass_iff (d : ℕ) (ρ : ℝ) : SearchClass d ρ ↔ BoydTeam.T5.SearchClass d ρ := Iff.rfl

theorem searchProgramOutput_iff (d : ℕ) (ρ : ℝ) (L : List (List ℤ)) :
    SearchProgramOutput d ρ L ↔ BoydTeam.T5.SearchComplete d ρ L := Iff.rfl

theorem search_from_clean {θ : ℝ} (hθ : θ ^ 3 = θ + 1)
    (H : ∀ d : ℕ, 1 ≤ d → d ≤ 31 → BoydTeam.T5.SearchClass d (BoydTeam.T5.rhoTab d)) {P : ℤ[X]}
    (hP : BoydAssembly.Admissible P) (hd : P.natDegree ≤ 31) : BoydAssembly.BoydIneq θ P :=
  (boydIneq_iff_plastic hθ P).mpr (row_small_degree
    (fun d h1 h31 => (searchClass_iff d _).mpr (H d h1 h31)) ((admissible_iff P).mpr hP) hd)

theorem pTab_eq_T5 : ∀ d, pTab d = BoydTeam.T5.pTab d := fun _ => rfl

set_option exponentiation.threshold 4000 in
theorem pTab_eq_T2 : (List.range 31).all (fun i => pTab (i + 1) == BoydTeam.T2.searchP (i + 1))
    = true := by
  decide

theorem expMajorant_eq_eplus (B : ℕ → ℝ) : ∀ n, expMajorant B n = BoydTeam.T3.eplus B n :=
  BoydClean.expMajorant_eq_eplus B

theorem crudeRemainder_eq_qrem (B : ℕ → ℝ) (m : ℕ) : crudeRemainder B m = BoydTeam.T3.qrem B m :=
  BoydClean.crudeRemainder_eq_qrem B m

theorem tanh_le_self_same : @tanh_le_self = @BoydF345A.Elementary.tanh_le_self := rfl

theorem toReal_eq_toR (A : PowerSeries ℤ) : toReal A = BoydTeam.T8.toR A := by
  rw [toReal, BoydTeam.T8.toR, RingHom.ext_int (algebraMap ℤ ℝ) (Int.castRingHom ℝ)]

theorem dufresnoyPisotDepthBound_iff_T8 : DufresnoyPisotDepthBound ↔ BoydTeam.T8.DPTree := by
  simp only [DufresnoyPisotDepthBound, BoydTeam.T8.DPTree, toReal_eq_toR,
    schurParam_eq_working]
  rfl

end

end BoydClean.CrossCheck.R4
