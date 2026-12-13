import GodelMonodromy.BoydClean.CrossCheck.ConfinementTest

namespace BoydClean.CrossCheck.R3

open Polynomial BoydClean

noncomputable section

theorem roots_in_annulus_of_scOK {p : ℝ[X]} (h0 : p.coeff 0 ≠ 0) {ρo σ : ℝ} (hρ : 0 < ρo)
    (hσ : 0 < σ) (hdo : dilate ρo p ≠ 0) (hdi : dilate σ p.reverse ≠ 0)
    (hout : BoydTeam.T4.scOK (dilate ρo p).natDegree (dilate ρo p))
    (hin : BoydTeam.T4.scOK (dilate σ p.reverse).natDegree (dilate σ p.reverse)) {z : ℂ}
    (hz : aeval z p = 0) : 1 / σ < ‖z‖ ∧ ‖z‖ < ρo :=
  norm_mem_Ioo_of_passesSchurCohnTest h0 hρ hσ (passesSchurCohnTest_of_scOK _ _ hdo rfl hout)
    (passesSchurCohnTest_of_scOK _ _ hdi rfl hin) hz

end

end BoydClean.CrossCheck.R3
