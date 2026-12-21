import Boyd.Wedge.Interfaces
import AnalyticTools.CertifiedArithmetic.Interval
import AnalyticTools.CertifiedArithmetic.PolyValue
import AnalyticTools.MahlerMeasure.Trace
import AnalyticTools.CertifiedArithmetic.TaylorCompute

open AnalyticTools CertCheck CertCheck.CircleGrid

namespace BoydClean.BelowCert

open BoydClean.Below BoydClean.Nine AnalyticTools CertCheck.CircleGrid

theorem polyValue_eq (p : List ℤ) (z : ℂ) : polyValue p z = AnalyticTools.Trace.evalAux (CertCheck.Schur.poly p) z := by
  simp [polyValue, AnalyticTools.Trace.evalAux, Polynomial.eval_map, Polynomial.aeval_def]

noncomputable def auxEntry (p : List ℤ × ℕ) : Auxiliary :=
  ⟨Schur.poly p.1, (p.2 : ℚ) / 100000000⟩

noncomputable def auxData (ws : Weights) : List Auxiliary :=
  ws.map auxEntry

export CertCheck (Weights)

end BoydClean.BelowCert
