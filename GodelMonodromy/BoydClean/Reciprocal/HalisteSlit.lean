import GodelMonodromy.BoydClean.Reciprocal.NeedlePairs
import GodelMonodromy.BoydClean.Reciprocal.NeedleBounds
import Mathlib.Analysis.Complex.AbsMax

namespace BoydClean.Reciprocal
open Polynomial Filter Metric
open scoped Topology
noncomputable section

def singleDomain (w : ℂ) : Set ℂ := ball 0 1 \ radial w

theorem isOpen_singleDomain (w : ℂ) : IsOpen (singleDomain w) := by
  have hc : IsCompact (radial w) := isCompact_Icc.image (by fun_prop)
  exact isOpen_ball.sdiff hc.isClosed

structure SingleBarrier (w : ℂ) where
  f : ℂ → ℂ
  diff : DifferentiableOn ℂ f (singleDomain w)
  scale : ‖f 0‖ = (singleCapacity w)⁻¹
  bound : ∀ z ∈ singleDomain w, ‖f z‖ ≤ 1
  boundary : ∀ x ∈ frontier (singleDomain w), ∀ b : ℝ, ‖x‖ < b →
    ∀ᶠ z in 𝓝[singleDomain w] x, ‖f z‖ < b

def slitDomain (P : ℤ[X]) : Set ℂ := ball 0 1 \ radialCuts P

theorem isOpen_slitDomain (P : ℤ[X]) : IsOpen (slitDomain P) :=
  isOpen_ball.sdiff (radialCuts_compact P).isClosed

theorem zero_mem_slitDomain (P : ℤ[X]) : 0 ∈ slitDomain P :=
  ⟨mem_ball_self zero_lt_one, radialCuts_zero P⟩

theorem slitDomain_subset_singleDomain {P : ℤ[X]} {w : ℂ} (hw : w ∈ needleTips P) :
    slitDomain P ⊆ singleDomain w :=
  fun _ hz => ⟨hz.1, fun h => hz.2 (Set.mem_iUnion₂.mpr ⟨w, hw, h⟩)⟩

end
end BoydClean.Reciprocal
