import GodelMonodromy.BoydClean.Rows.Search.Radii
import GodelMonodromy.BoydClean.Reduction.CrudeRemainder
import GodelMonodromy.BoydTeam.T5.Rho
import GodelMonodromy.BoydTeam.T3.Crude

namespace BoydClean

noncomputable section

theorem rhoTab_eq_working (d : ℕ) : rhoTab d = BoydTeam.T5.rhoTab d := by
  have : pTab d = BoydTeam.T5.pTab d := rfl
  simp only [rhoTab, BoydTeam.T5.rhoTab, this]

theorem expMajorant_eq_eplus (B : ℕ → ℝ) : ∀ n, expMajorant B n = BoydTeam.T3.eplus B n := by
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    rcases n with _ | n
    · simp [expMajorant, BoydTeam.T3.eplus]
    · rw [expMajorant, BoydTeam.T3.eplus]
      congr 1
      exact Finset.sum_congr rfl fun i _ => by rw [ih _ (by omega)]

theorem crudeRemainder_eq_qrem (B : ℕ → ℝ) (m : ℕ) :
    crudeRemainder B m = BoydTeam.T3.qrem B m := by
  simp only [crudeRemainder, BoydTeam.T3.qrem, expMajorant_eq_eplus]

end

end BoydClean
