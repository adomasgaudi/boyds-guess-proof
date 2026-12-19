import BelowCertAuxData
import BelowCertSchur

namespace BoydClean.BelowCert

open BoydClean.Below BoydClean.Nine Nine.CircleGrid Polynomial

theorem leadAt_poly {p : List ℤ} (h : leadAt p ≠ 0) :
    (Schur.poly p).leadingCoeff = leadAt p := by
  rw [← coeff_natDegree, Schur.degree_poly h, Schur.coeff_poly]
  rfl

theorem exclude_degree (r : Row) {p : List ℤ} (hp : leadAt p ≠ 0)
    (h : ((p.length-1 : ℕ) : ℚ)*r.upper < 1) : FactorExclusion r (Schur.poly p) := by
  exact Or.inl (Or.inl (by rwa [Schur.degree_poly hp]))

theorem exclude_open_degree (r : Row) {p : List ℤ} (hp : leadAt p ≠ 0)
    (hr : r.openUpper = true) (h : ((p.length-1 : ℕ) : ℚ)*r.upper ≤ 1) :
    FactorExclusion r (Schur.poly p) := by
  exact Or.inl (Or.inr ⟨hr,by rwa [Schur.degree_poly hp]⟩)

theorem exclude_nonmonic (r : Row) {p : List ℤ} (hp : leadAt p ≠ 0)
    (h : leadAt p ≠ 1) : FactorExclusion r (Schur.poly p) := by
  refine Or.inr (Or.inl (Or.inl ?_))
  rwa [Monic, leadAt_poly hp]

theorem exclude_nonunit (r : Row) {p : List ℤ} (h : ¬ IsUnit (coeffAt p 0)) :
    FactorExclusion r (Schur.poly p) := by
  refine Or.inr (Or.inl (Or.inr ?_))
  rw [Schur.coeff_poly]
  exact h

theorem exclude_trace (r : Row) {p : List ℤ} (hp : leadAt p ≠ 0)
    (h : coeffAt p (p.length-1-1) * coeffAt p 0 = coeffAt p 1) :
    FactorExclusion r (Schur.poly p) := by
  refine Or.inr (Or.inr (Or.inl ?_))
  rw [Schur.degree_poly hp,Schur.coeff_poly,Schur.coeff_poly,Schur.coeff_poly]
  exact h

theorem exclude_house (r : Row) {p : List ℤ} {a b : ℤ} {rs : List TransformRow}
    (ha : 0 < a) (hb : 0 < b) (hR : Real.exp (C*r.upper) ≤ (a:ℝ)/b)
    (h : rejectsWith (scaleCoeffs a b p) rs = true) : FactorExclusion r (Schur.poly p) := by
  obtain ⟨z,hz,hr⟩ := outside_of_scaled_rejects ha hb (rejectsWith_sound h)
  refine Or.inr (Or.inr (Or.inr (Or.inl ⟨z, ?_, hR.trans_lt hr⟩)))
  simpa only [← polyValue_eq, polyValue] using hz

/-- All frozen auxiliaries have singleton integer factorizations. This theorem
turns the supplied irreducibility and exclusion tables into the L4 interface. -/
theorem singleton_cover (r : Row) (ws : Weights) (hw : r.auxiliary = auxData ws)
    (h : ∀ p ∈ ws, (Schur.poly p.1).IsPrimitive ∧ 0 < (Schur.poly p.1).leadingCoeff ∧
      Irreducible ((Schur.poly p.1).map (algebraMap ℤ ℚ)) ∧ FactorExclusion r (Schur.poly p.1)) :
    FactorCertificates r := by
  constructor
  intro q hq z hz
  rw [hw,auxData,List.mem_map] at hq
  obtain ⟨p,hp,rfl⟩ := hq
  obtain ⟨hprim,hl,hi,he⟩ := h p hp
  exact ⟨_,hprim,hl,hi,hz,he⟩

end BoydClean.BelowCert
