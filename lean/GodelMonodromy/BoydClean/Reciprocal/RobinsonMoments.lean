import GodelMonodromy.BoydClean.Reciprocal.R4
import GodelMonodromy.BoydClean.Reciprocal.AlternativeExtraction
import GodelMonodromy.BoydClean.Reciprocal.RobinsonHankel
import GodelMonodromy.BoydClean.Reciprocal.RobinsonAlgebra

namespace BoydClean.Reciprocal

open Polynomial
noncomputable section

/-- Two ordinary Pólya arguments suffice. Use the rows z and z² over
the symmetric variable J, then propagate their common annihilator. -/
theorem square_of_contour_data {D : ℤ[X]} {d : ℕ} {g : PowerSeries ℤ} {p : ℂ[X]}
    (hg : g ^ 2 = ↑D) (hp : p.Monic) (hd : 0 < p.natDegree)
    {L : (ℂ → ℂ) →ₗ[ℂ] ℂ} {a : ℤ → ℤ} {e : ℤ} {C ρ : ℝ} {K : Set ℂ}
    (ha : ∀ k : ℤ, L (fun z => z ^ k) = (a k : ℂ)) (he : e = 1 ∨ e = -1)
    (ht : ∀ k : ℕ, 0 < k → a k = e * PowerSeries.coeff (k+d) g)
    (hC : 0 ≤ C) (hρ : 0 < ρ) (hlt : ρ < 1) (hK : IsCompact K) (h0 : (0 : ℂ) ∉ K)
    (hb : ∀ z ∈ K, ‖p.eval (z+z⁻¹)‖ ≤ ρ ^ p.natDegree)
    (hL : ∀ f : ℂ → ℂ, DifferentiableOn ℂ f {(0:ℂ)}ᶜ → ∀ B : ℝ, 0 ≤ B →
      (∀ z ∈ K, ‖f z‖ ≤ B) → ‖L f‖ ≤ C * B) : SqrtIsRational D := by
  have hI : DifferentiableOn ℂ (fun z : ℂ => z) {(0:ℂ)}ᶜ := differentiableOn_id
  have hJ : DifferentiableOn ℂ (fun z : ℂ => z + z⁻¹) {(0:ℂ)}ᶜ := hI.add (hI.inv (fun z hz => hz))
  have row (k : ℕ) : ∃ q : ℤ[X], q ≠ 0 ∧ ∀ n : ℕ,
      L (fun z => z ^ k * (z+z⁻¹) ^ n * aeval (z+z⁻¹) q) = 0 := by
    have H (n : ℕ) : ∃ b : ℤ, L (fun z => z ^ k * (z+z⁻¹) ^ n) = (b : ℂ) := by
      simpa only [zpow_natCast] using integral_joukowski_moment ha h0 hL k n
    choose b h using H
    obtain ⟨r, c, hc⟩ := recurrence_of_chebyshev hp hd (hI.pow k) hJ h hC hρ hlt hK h0 hb hL
    exact recurrence_annihilator (u := fun z => z ^ k) (v := fun z => z + z⁻¹) h hc
  obtain ⟨q, hq, h1⟩ := row 1
  obtain ⟨s, hs, h2⟩ := row 2
  obtain ⟨Q, hQ, h⟩ := poly_shift_annihilator (mul_ne_zero hq hs)
    (annihilator_mul (u := fun z => z ^ 1) (v := fun z => z + z⁻¹) h1 s)
    (by
      rw [mul_comm q s]
      exact annihilator_mul (u := fun z => z ^ 2) (v := fun z => z + z⁻¹) h2 q)
  refine square_of_moment_relation (e := e) (d := d) (by omega) hg ?_ hQ h
  intro k hk
  rw [← ht k hk]
  simpa only [zpow_natCast] using ha k

theorem robinsonCriterion : RobinsonCriterion := by
  intro D d g E F p hrev hdeg hg hg0 hE h0 _ _ hF hsq hp hn hsmall
  obtain ⟨L, a, e, C, ρ, K, ha, he, ht, hC, hρ, hlt, hK, hz, hb, hL⟩ :=
    exists_contour_data hrev hdeg hg hg0 hE h0 hF hsq hn hsmall
  exact square_of_contour_data hg hp hn ha he ht hC hρ hlt hK hz hb hL

#print axioms square_of_contour_data
#print axioms robinsonCriterion
end
end BoydClean.Reciprocal


