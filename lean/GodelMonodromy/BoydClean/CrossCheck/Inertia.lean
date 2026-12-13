import GodelMonodromy.BoydClean.Schur.CountedConfinement
import GodelMonodromy.BoydClean.Basic.Ronkin
import GodelMonodromy.BoydClean.Explore.Inertia
import GodelMonodromy.BoydTeam.T3.Blaschke2

namespace BoydClean.CrossCheck.Inertia

open Polynomial BoydClean

noncomputable section

theorem inertia_proves_explore_statement : Explore.InertiaStatement :=
  fun _ hu hc hγ => inertia hu hc hγ

theorem naive_outside_count_refuted : ¬ Explore.NaiveOutsideCount :=
  Explore.not_naiveOutsideCount

theorem chainParam_eq_T3 (u : ℝ[X]) (j : ℕ) :
    chainParam u j = BoydTeam.T3.Blaschke.gam (BoydTeam.T3.Blaschke.chain u j) := by
  have hs : ∀ i, schurCohnSeq u i = BoydTeam.T3.Blaschke.chain u i := by
    intro i
    induction i with
    | zero => rfl
    | succ i ih => rw [schurCohnSeq, BoydTeam.T3.Blaschke.chain, ih]; rfl
  rw [chainParam, hs]
  rfl

theorem rootsIn_T3_of_chain_params {u : ℝ[X]} (hu : u ≠ 0)
    (h : ∀ j < u.natDegree, |BoydTeam.T3.Blaschke.gam (BoydTeam.T3.Blaschke.chain u j)| < 1) :
    BoydTeam.T3.Blaschke.RootsIn u :=
  rootsInDisc_of_abs_schurCohnParam_lt hu fun j hj => by
    have := h j hj
    rwa [← chainParam_eq_T3] at this

theorem phaseTriangle_by_convexity {P : ℤ[X]} (hP : Admissible P) :
    logMahler P ≤ ((P.natDegree : ℝ) - kIn P) * Real.log (house P) :=
  logMahler_le_mul_log_house_by_convexity hP

theorem phaseTriangle_by_outside_roots {P : ℤ[X]} (hP : Admissible P) :
    logMahler P ≤ ((P.natDegree : ℝ) - kIn P) * Real.log (house P) :=
  logMahler_le_mul_log_house hP

end

end BoydClean.CrossCheck.Inertia
