import Boyd.Ineq
import Boyd.Reciprocal.Boundary
import AnalyticTools.MahlerMeasure.Plastic
import Boyd.Reciprocal.Charts

open AnalyticTools

namespace BoydClean.Reciprocal
open Polynomial Set Filter
open scoped Topology
noncomputable section

theorem exists_boundary_data {P : ℤ[X]} (hP : Admissible P) (hr : Reciprocal P)
    {f : ℂ → ℂ} (m : PolarMap (slitDomain (slitTips P)) f) : Nonempty (BoundaryData f hP hr) := by
  obtain ⟨A, hm, ha⟩ := m.analytic_labels
  obtain ⟨b, hmass, ⟨hi, hfirst⟩, hsecond⟩ := A.charts hP hr hm
  have hg {c : Bool} {x : ℂ} (hx : x ∈ cutSet P c) : 1 ≤ ‖x‖ ∨ x ∈ radialCuts (slitTips P) :=
    Or.elim hx Or.inr fun h => Or.inl (ArcPair.side_norm hP h).ge
  exact ⟨⟨b, hmass, hi, fun x hx V ho hV => ha x (hg hx) (turnArg x) (onRay_arg x) V ho
      fun u hu => hV (hfirst _ x hx (onRay_arg x) u hu), fun hs => (hsecond hs).1,
    fun hs x hx V ho hV => ha x (hg hx) (turnArg x) (onRay_arg x) V ho
      fun u hu => hV ((hsecond hs).2 _ x hx (onRay_arg x) u hu)⟩⟩

/-- **Reciprocal house bound.** A monic irreducible non-cyclotomic reciprocal integer polynomial
`P` with `P(0) ≠ 0` satisfies `0.423 < deg P · log (house P)`. -/
theorem reciprocal_house_bound :
    ∀ P : ℤ[X], Admissible P → Reciprocal P → 0.423 < (P.natDegree : ℝ) * Real.log (house P) :=
  reciprocal_of_boundary_data (@exists_boundary_data)

/-- Boyd's inequality for reciprocal polynomials: `log θ^(3/2) < 0.423`. -/
theorem reciprocal (P : ℤ[X]) (hP : Admissible P) (hr : AnalyticTools.Reciprocal P) :
    BoydIneq plastic P := by
  rw [boydIneq_iff_house hP]
  have h := reciprocal_house_bound P hP hr
  have hp := one_le_house hP
  rw [← Real.log_le_log_iff (Real.rpow_pos_of_pos plastic_pos _) (pow_pos (by linarith) _),
    Real.log_pow, Real.log_rpow plastic_pos]
  linarith [log_plastic_lt]

end
end BoydClean.Reciprocal
