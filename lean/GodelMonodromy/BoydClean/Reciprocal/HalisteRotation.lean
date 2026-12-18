import GodelMonodromy.BoydClean.Reciprocal.CapacityDiameter

namespace BoydClean.Reciprocal
open Real
noncomputable section

theorem tdCap_rotated_arc {u : ℂ} (hu : ‖u‖ = 1) {L : ℝ} (hl : 0 ≤ L) (hh : L ≤ 2 * π) :
    tdCap {z : ℂ | ‖z‖ = 1 ∧ Real.cos (L / 2) ≤ (u * z).re} ≤ Real.sin (L / 4) := by
  let a := Real.sin (L / 4)
  have ha : 0 ≤ a := Real.sin_nonneg_of_nonneg_of_le_pi (by linarith) (by linarith [Real.pi_pos])
  let K := {z : ℂ | ‖z‖ = 1 ∧ Real.cos (L / 2) ≤ (u * z).re}
  let S := {z : ℂ | ‖z‖ = 1 ∧ 1 - 2 * a ^ 2 ≤ z.re}
  have hS : tdCap S = a := tdCap_arc ha (Real.sin_le_one _)
  have he : Real.cos (L / 2) = 1 - 2 * a ^ 2 := by
    rw [show L / 2 = 2 * (L / 4) by ring, Real.cos_two_mul_eq_one_sub]
  let f : K → S := fun z => ⟨u * (z : ℂ),
    by rw [norm_mul, hu, z.property.1, one_mul], by rw [← he]; exact z.property.2⟩
  have hn : K.Nonempty := by
    refine ⟨u⁻¹, by simp [hu], ?_⟩
    rw [mul_inv_cancel₀ (norm_ne_zero_iff.mp (by rw [hu]; norm_num)), Complex.one_re]
    exact Real.cos_le_one _
  let : Nonempty K := hn.to_subtype
  let : Nonempty {k : ℕ // 2 ≤ k} := ⟨⟨2, le_rfl⟩⟩
  change tdCap K ≤ a
  rw [← hS]
  apply le_ciInf
  rintro ⟨k, hk⟩
  have hnn : BddBelow (Set.range fun j : {k : ℕ // 2 ≤ k} => tdN K j.val) := by
    refine ⟨0, ?_⟩
    rintro _ ⟨j, rfl⟩
    exact (Real.rpow_nonneg (pairProduct_nonneg (fun _ : Fin j.val => hn.to_subtype.some)) _).trans
      (tdN_lower (D := 2) (by norm_num) (fun x y : K =>
        (norm_sub_le _ _).trans (by rw [x.property.1, y.property.1]; norm_num)) j.property _)
  refine (ciInf_le hnn (⟨k, hk⟩ : {k : ℕ // 2 ≤ k})).trans ?_
  unfold tdN
  apply ciSup_le
  intro x
  have ep : pairProduct (f ∘ x) = pairProduct x := by
    simp [pairProduct, f, ← mul_sub, hu]
  rw [← ep]
  exact tdN_lower (D := 2) (by norm_num) (fun x y : S =>
    (norm_sub_le _ _).trans (by rw [x.property.1, y.property.1]; norm_num)) hk _

#print axioms tdCap_rotated_arc
end
end BoydClean.Reciprocal
