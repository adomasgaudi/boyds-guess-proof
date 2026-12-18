import GodelMonodromy.BoydClean.Reciprocal.Boundary
import GodelMonodromy.BoydClean.Reciprocal.NeedleLanding
import GodelMonodromy.BoydClean.Reciprocal.AlternativeCharts

namespace BoydClean.Reciprocal
open Polynomial Set Filter
open scoped Topology
noncomputable section

theorem exists_boundary_data {P : ℤ[X]} (hP : Admissible P) (hr : Reciprocal P)
    {f : ℂ → ℂ} (m : PolarMap (slitDomain P) f) : Nonempty (BoundaryData f hP hr) := by
  obtain ⟨A, hm, ha⟩ := m.analytic_labels
  obtain ⟨b, hmass, ⟨hi, hfirst⟩, hsecond⟩ := A.charts hP hr hm
  refine ⟨⟨b, hmass, hi, ?_, fun hs => (hsecond hs).1, ?_⟩⟩
  · intro x hx V ho hV
    have hg : 1 ≤ ‖x‖ ∨ x ∈ radialCuts P :=
      Or.elim hx Or.inr fun hx' => Or.inl (ArcPair.inner_norm hP hx').ge
    exact ha x hg (turnArg x) (onRay_arg x) V ho fun u hu =>
      hV (hfirst _ x hx (onRay_arg x) u hu)
  · intro hs x hx V ho hV
    have hg : 1 ≤ ‖x‖ ∨ x ∈ radialCuts P :=
      Or.elim hx Or.inr fun hx' => Or.inl (ArcPair.outer_norm hP hx').ge
    exact ha x hg (turnArg x) (onRay_arg x) V ho fun u hu =>
      hV ((hsecond hs).2 _ x hx (onRay_arg x) u hu)

/-- Boyd's reciprocal row, with the original quantifiers and plastic exponent. -/
theorem reciprocal : ∀ P : ℤ[X], Admissible P → Reciprocal P → BoydIneq plastic P :=
  reciprocal_of_boundary_data (@exists_boundary_data)

end
end BoydClean.Reciprocal
