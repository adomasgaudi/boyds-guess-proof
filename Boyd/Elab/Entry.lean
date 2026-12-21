import Boyd.Cert.Irr

open AnalyticTools CertCheck

namespace BoydClean.BC29k

open BoydClean.Below BoydClean.BelowCert BoydClean.Nine Polynomial AnalyticTools CertCheck

theorem factor_entry {r : Row} {p : List ℤ} (w : ℕ) (hi : IrrFacts p)
    (h : (decide (0 < leadAt p) && BelowCert29c.excludeOK r p) = true) : FactorEntry r (p, w) := by
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  exact ⟨hi.1, by rw [leadAt_poly h.1.ne']; exact h.1, hi.2, BelowCert29c.excludeOK_sound h.2⟩

theorem factors_of_entries (r : Row) (ws : Weights) (hw : r.auxiliary = auxData ws)
    (h : ∀ pw ∈ ws, FactorEntry r pw) : FactorCertificates r :=
  singleton_cover r ws hw h

end BoydClean.BC29k
