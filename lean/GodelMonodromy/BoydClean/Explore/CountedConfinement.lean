import GodelMonodromy.BoydClean.Schur.CountedConfinement
import GodelMonodromy.BoydClean.Schur.ParamFraction

namespace BoydClean.Explore

open Polynomial

noncomputable section

theorem confinedNumerator_iff_counted (γ : ℕ → ℝ) (s ρIn ρOut : ℝ) :
    ((paramNumerator γ s 4).natDegree = 4 ∧ RootsInAnnulus (paramNumerator γ s 4) ρIn ρOut) ↔
      ((paramNumerator γ s 4).natDegree = 4 ∧
        countInAnnulus (paramNumerator γ s 4) ρIn ρOut = 4) :=
  confined_iff_counted (by norm_num)

end

end BoydClean.Explore
