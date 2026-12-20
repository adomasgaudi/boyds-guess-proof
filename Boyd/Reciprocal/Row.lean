import Boyd.Reciprocal.Boundary
import Boyd.Reciprocal.Charts

namespace BoydClean.Reciprocal
open Polynomial Set Filter
open scoped Topology
noncomputable section

theorem exists_boundary_data {P : ℤ[X]} (hP : Admissible P) (hr : Reciprocal P)
    {f : ℂ → ℂ} (m : PolarMap (slitDomain P) f) : Nonempty (BoundaryData f hP hr) := by
  obtain ⟨A, hm, ha⟩ := m.analytic_labels
  obtain ⟨b, hmass, ⟨hi, hfirst⟩, hsecond⟩ := A.charts hP hr hm
  have hg {c : Bool} {x : ℂ} (hx : x ∈ cutSet P c) : 1 ≤ ‖x‖ ∨ x ∈ radialCuts P :=
    Or.elim hx Or.inr fun h => Or.inl (ArcPair.side_norm hP h).ge
  exact ⟨⟨b, hmass, hi, fun x hx V ho hV => ha x (hg hx) (turnArg x) (onRay_arg x) V ho
      fun u hu => hV (hfirst _ x hx (onRay_arg x) u hu), fun hs => (hsecond hs).1,
    fun hs x hx V ho hV => ha x (hg hx) (turnArg x) (onRay_arg x) V ho
      fun u hu => hV ((hsecond hs).2 _ x hx (onRay_arg x) u hu)⟩⟩

theorem reciprocal : ∀ P : ℤ[X], Admissible P → Reciprocal P → BoydIneq plastic P :=
  reciprocal_of_boundary_data (@exists_boundary_data)

end
end BoydClean.Reciprocal
