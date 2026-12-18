import GodelMonodromy.BoydClean.Reciprocal.Gaps

namespace BoydClean.Reciprocal
open Polynomial

def OnRay (w : ℂ) (t : ℝ) : Prop :=
  w = (‖w‖ : ℂ) * Complex.exp (((2 * Real.pi * t : ℝ) : ℂ) * Complex.I)

/-- The two limiting arguments in turns. An interval of positive length
between the limits can occur only in a direction that carries a slit. -/
structure AngularLabels (P : ℤ[X]) where
  left : ℝ → ℝ
  right : ℝ → ℝ
  ordered : ∀ t, left t ≤ right t
  mono : ∀ {s t : ℝ}, s < t → right s ≤ left t
  shiftL : ∀ t, left (t+1) = left t+1
  shiftR : ∀ t, right (t+1) = right t+1
  reflect : ∀ t, left (-t) = -right t
  noJump : ∀ t, (∀ w ∈ needleTips P, ¬ OnRay w t) → left t = right t

end BoydClean.Reciprocal
