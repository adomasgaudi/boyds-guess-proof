import GodelMonodromy.BoydClean.Basic.Reverse
import Mathlib.RingTheory.PowerSeries.Expand

namespace BoydClean

open scoped Polynomial

noncomputable section

theorem coe_expand {R : Type*} [CommRing R] {q : ℕ} (hq : 0 < q) (Q : R[X]) :
    ((Polynomial.expand R q Q : R[X]) : PowerSeries R) = PowerSeries.expand q hq.ne'
        (Q : PowerSeries R) := by
  ext n
  rw [Polynomial.coeff_coe, Polynomial.coeff_expand hq, PowerSeries.coeff_expand]
  split_ifs <;> simp [Polynomial.coeff_coe]

end

end BoydClean
