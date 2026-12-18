import GodelMonodromy.BoydClean.Reciprocal.HalisteBoundary
import GodelMonodromy.BoydClean.Reciprocal.HalisteRotation
import GodelMonodromy.BoydClean.Reciprocal.HalisteDegenerate
import GodelMonodromy.BoydClean.Reciprocal.HalisteInterior

/-!
Haliste's upper bound from the endpoint quotient. The map sends the union
to one rotated arc with the original total length. The energy comparison
for its degree gives the exponent, with no regularity or separation
condition on the angular locations beyond pairwise disjointness.
-/
namespace BoydClean.Reciprocal
open Real
noncomputable section

theorem haliste_of_endpoints
    (h : ∀ {n : ℕ}, 1 ≤ n → ∀ t l : Fin n → ℝ, (∀ i, 0 < l i) → ∑ i, l i < 2 * π →
      Pairwise (fun i j => Disjoint (arc (t i) (l i)) (arc (t j) (l j))) →
      ∃ (Q : DiskQuotient n) (u : ℂ), ‖u‖ = 1 ∧ ∀ z ∈ ⋃ i, arc (t i) (l i),
        Q.D.eval z ≠ 0 ∧ ‖Q.map z‖ = 1 ∧ Real.cos ((∑ i, l i) / 2) ≤ (u * Q.map z).re) :
    HalisteStatement := by
  apply haliste_of_positive
  intro n hn t l hl hs hd
  obtain ⟨Q, u, hu, hQ⟩ := h hn t l hl hs hd
  let K := ⋃ i, arc (t i) (l i)
  let L := ∑ i, l i
  let S := {z : ℂ | ‖z‖ = 1 ∧ Real.cos (L / 2) ≤ (u * z).re}
  have hk : IsCompact K := by
    apply isCompact_iUnion
    intro i
    have e : arc (t i) (l i) =
        (fun a : ℝ => Complex.exp (a * Complex.I)) '' Set.Icc (t i) (t i + l i) := by
      ext z
      simp only [arc, Set.mem_ofPred_eq, Set.mem_image, eq_comm]
    rw [e]
    exact isCompact_Icc.image (by fun_prop)
  have hc : ∀ z ∈ K, ‖z‖ = 1 := by
    intro z hz
    obtain ⟨i, hi⟩ := Set.mem_iUnion.mp hz
    exact arc_norm hi
  have hL : 0 ≤ L := Finset.sum_nonneg fun i _ => (hl i).le
  have ha : 0 ≤ Real.sin (L / 4) :=
    Real.sin_nonneg_of_nonneg_of_le_pi (by positivity)
      (by change L < 2 * π at hs; linarith [Real.pi_pos])
  have hr := Real.rpow_nonneg ha ((1 : ℝ) / n)
  apply tdCap_le_of_capacityLE hr hc
  apply Q.capacityLE (L := S) hk (fun x => hc _ x.property) (fun x => x.property.1)
    (fun z hz => (hQ z hz).1) (fun z hz => (hQ z hz).2) hr
  have hn' : (n : ℝ) ≠ 0 := by exact_mod_cast (show n ≠ 0 by omega)
  rw [← Real.rpow_mul_natCast ha, div_mul_cancel₀ _ hn', Real.rpow_one]
  exact tdCap_rotated_arc hu hL hs.le

#check haliste_of_endpoints
#print axioms haliste_of_endpoints
#print axioms endpointRatio_interior
#print axioms endpointRatio_boundary
end
end BoydClean.Reciprocal
