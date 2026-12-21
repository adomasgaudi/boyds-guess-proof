import Boyd.Cert.Shared.AuxData
import Boyd.Check.Bridge
import AnalyticTools.CertifiedArithmetic.ScaledSchurCohn

open AnalyticTools CertCheck CertCheck.CircleGrid

namespace BoydClean.BelowCert

open BoydClean.Below BoydClean.Nine Polynomial AnalyticTools CertCheck.CircleGrid

theorem exclude_degree (r : Row) {p : List ℤ} (hp : leadAt p ≠ 0)
    (h : ((p.length - 1 : ℕ) : ℚ) * r.upper < 1) : FactorExclusion r (Schur.poly p) :=
  .inl (.inl (by rwa [Schur.degree_poly hp]))

theorem exclude_open_degree (r : Row) {p : List ℤ} (hp : leadAt p ≠ 0)
    (hr : r.openUpper = true) (h : ((p.length - 1 : ℕ) : ℚ) * r.upper ≤ 1) :
    FactorExclusion r (Schur.poly p) :=
  .inl (.inr ⟨hr, by rwa [Schur.degree_poly hp]⟩)

theorem exclude_nonmonic (r : Row) {p : List ℤ} (hp : leadAt p ≠ 0)
    (h : leadAt p ≠ 1) : FactorExclusion r (Schur.poly p) :=
  .inr (.inl (.inl (by rwa [Monic, leadAt_poly hp])))

theorem exclude_nonunit (r : Row) {p : List ℤ} (h : ¬ IsUnit (coeffAt p 0)) :
    FactorExclusion r (Schur.poly p) :=
  .inr (.inl (.inr (by rw [Schur.coeff_poly]; exact h)))

theorem exclude_trace (r : Row) {p : List ℤ} (hp : leadAt p ≠ 0)
    (h : coeffAt p (p.length - 1 - 1) * coeffAt p 0 = coeffAt p 1) :
    FactorExclusion r (Schur.poly p) :=
  .inr (.inr (.inl (by rw [Schur.degree_poly hp, Schur.coeff_poly, Schur.coeff_poly, Schur.coeff_poly]; exact h)))

theorem exclude_house (r : Row) {p : List ℤ} {a b : ℤ} {rs : List TransformRow}
    (ha : 0 < a) (hb : 0 < b) (hR : Real.exp (C * r.upper) ≤ (a:ℝ) / b)
    (h : rejectsWith (scaleCoeffs a b p) rs = true) : FactorExclusion r (Schur.poly p) := by
  obtain ⟨z, hz, hr⟩ := outside_of_scaled_rejects ha hb (rejectsWith_sound h)
  exact .inr (.inr (.inr (.inl ⟨z, by simpa only [← polyValue_eq, polyValue] using hz, hR.trans_lt hr⟩)))

theorem singleton_cover (r : Row) (ws : Weights) (hw : r.auxiliary = auxData ws)
    (h : ∀ p ∈ ws, (Schur.poly p.1).IsPrimitive ∧ 0 < (Schur.poly p.1).leadingCoeff ∧
      Irreducible ((Schur.poly p.1).map (algebraMap ℤ ℚ)) ∧ FactorExclusion r (Schur.poly p.1)) :
    FactorCertificates r := by
  constructor
  intro q hq z hz
  rw [hw, auxData, List.mem_map] at hq
  obtain ⟨p, hp, rfl⟩ := hq
  obtain ⟨hprim, hl, hi, he⟩ := h p hp
  exact ⟨_, hprim, hl, hi, hz, he⟩

end BoydClean.BelowCert
