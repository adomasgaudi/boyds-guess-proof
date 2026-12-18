import GodelMonodromy.BoydClean.Reciprocal.Haliste
import GodelMonodromy.BoydClean.Reciprocal.HalisteEnergy

namespace BoydClean.Reciprocal
open Polynomial
open scoped ComplexConjugate
noncomputable section

variable {n : ℕ}

def endpointPoly (t : Fin n → ℝ) : ℂ[X] :=
  ∏ i, (X - C (Complex.exp (t i * Complex.I)))

def endpointRatio (t l : Fin n → ℝ) (z : ℂ) : ℂ :=
  Complex.exp (((∑ i, l i) / 2 : ℝ) * Complex.I) * (endpointPoly t).eval z /
    (endpointPoly (t + l)).eval z

end
end BoydClean.Reciprocal
