import Mathlib.Analysis.Complex.CauchyIntegral

namespace BoydClean.Reciprocal

noncomputable section

def contourMoment (F : ℂ → ℂ) (r R : ℝ) (f : ℂ → ℂ) : ℂ :=
  ((∮ z in C(0, R), F z * f z / z) - (∮ z in C(0, r), F z * f z / z)) /
    (2 * Real.pi * Complex.I)

end

end BoydClean.Reciprocal