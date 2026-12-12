-- Vendored from github.com/mlgraham/lean-eval-dimitrov-submission, commit 661e66a9 (2026-08-27),
-- file dimitrov/Submission/PotCont.lean. Apache License 2.0 (see LICENSE in this folder).
-- Changes: import paths Submission.* -> Vendor.MlgrahamDimitrov.*; port fixes for Lean 4.36 are marked PORT.
import Vendor.MlgrahamDimitrov.KLPotential

/-!
# Continuity of the potential

The potential is continuous jointly in the positions and the evaluation point, away from the
degenerate configurations where the evaluation point sits on top of one of the positions. That is
all the regularity the compactness argument needs: on a region where every chord is bounded below,
`pot` is continuous, so it attains a maximum.
-/

open Real Topology

namespace LeanEval.LogPotential

/-- **The potential is jointly continuous away from collisions.** -/
theorem continuousAt_pot {n : ℕ} (p : Fin n → ℝ) (x : Fin n → ℝ) (t : ℝ)
    (h : ∀ j, Real.sin ((t - x j) / 2) ≠ 0) :
    ContinuousAt (fun z : (Fin n → ℝ) × ℝ => pot p z.1 z.2) (x, t) := by
  have hterm : ∀ j : Fin n, ContinuousAt
      (fun z : (Fin n → ℝ) × ℝ => p j * Real.log (2 * Real.sin ((z.2 - z.1 j) / 2))) (x, t) := by
    intro j
    refine ContinuousAt.mul continuousAt_const ?_
    have hinner : ContinuousAt
        (fun z : (Fin n → ℝ) × ℝ => 2 * Real.sin ((z.2 - z.1 j) / 2)) (x, t) := by
      refine ContinuousAt.mul continuousAt_const (Real.continuous_sin.continuousAt.comp ?_)
      refine ContinuousAt.div_const ?_ 2
      exact ContinuousAt.sub continuousAt_snd
        ((continuous_apply j).continuousAt.comp continuousAt_fst)
    refine Real.continuousAt_log ?_ |>.comp hinner
    simpa using h j
  simp only [pot]
  exact tendsto_finsetSum _ fun j _ => hterm j

/-- The potential is continuous in the evaluation point alone. -/
theorem continuousAt_pot_right {n : ℕ} (p : Fin n → ℝ) (x : Fin n → ℝ) (t : ℝ)
    (h : ∀ j, Real.sin ((t - x j) / 2) ≠ 0) :
    ContinuousAt (fun s : ℝ => pot p x s) t := by
  have hmap : ContinuousAt (fun s : ℝ => ((x, s) : (Fin n → ℝ) × ℝ)) t :=
    continuousAt_const.prodMk continuousAt_id
  exact (continuousAt_pot p x t h).comp hmap

end LeanEval.LogPotential
