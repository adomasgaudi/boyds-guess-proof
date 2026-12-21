import AnalyticTools.MahlerMeasure.Roots

namespace BoydClean

open AnalyticTools Polynomial

def BoydIneq (θ : ℝ) (P : ℤ[X]) : Prop :=
  ∃ β ∈ rts P, θ ^ ((3 : ℝ) / 2) ≤ ‖β‖ ^ P.natDegree

theorem boydIneq_iff_house {θ : ℝ} {P : ℤ[X]} (hP : Admissible P) :
    BoydIneq θ P ↔ θ ^ ((3 : ℝ) / 2) ≤ house P ^ P.natDegree :=
  exists_root_pow_ge_iff hP

end BoydClean
