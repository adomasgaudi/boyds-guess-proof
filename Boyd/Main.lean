import Boyd.Statement
import Boyd.Proof

namespace BoydClean

open Polynomial

theorem boyd_guess {P : ℤ[X]} (hm : P.Monic) (hi : Irreducible P) (hX : P ≠ X)
    (hc : ∀ n, P ≠ cyclotomic n ℤ) : plastic ^ (3 / 2 : ℝ) ≤ house P ^ P.natDegree := by
  -- `plastic` and `house` unfold to the definitions used in the proof
  change AnalyticTools.plastic ^ (3 / 2 : ℝ) ≤ AnalyticTools.house P ^ P.natDegree
  exact house_pow_ge hm hi hX hc

end BoydClean
