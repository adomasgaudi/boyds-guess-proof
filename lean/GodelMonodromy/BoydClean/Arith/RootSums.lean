import GodelMonodromy.BoydClean.Schur.Blaschke
import GodelMonodromy.BoydClean.Arith.EulerDerivFactors
import GodelMonodromy.BoydClean.Schur.LogDerivCoeff
import GodelMonodromy.BoydClean.Basic.Reverse

namespace BoydClean

open PowerSeries

noncomputable section

def skewPowerSum (s : Multiset ℂ) (n : ℕ) : ℂ := (s.map fun ρ => ρ ^ n - ρ⁻¹ ^ n).sum

theorem skewPowerSum_inv (s : Multiset ℂ) (n : ℕ) :
    skewPowerSum (s.map (·⁻¹)) n = -skewPowerSum s n := by
  rw [skewPowerSum, skewPowerSum, Multiset.map_map, ← Multiset.sum_map_neg]
  congr 1
  apply Multiset.map_congr rfl
  intro ρ _
  simp only [Function.comp, inv_inv]
  ring

theorem coe_multiset_prod_map {ι : Type*} (s : Multiset ι) (f : ι → Polynomial ℂ) :
    (((s.map f).prod : Polynomial ℂ) : ℂ⟦X⟧) = (s.map fun i => ((f i : Polynomial ℂ) : ℂ⟦X⟧)).prod
        := by
  rw [← Polynomial.coeToPowerSeries.ringHom_apply, map_multiset_prod, Multiset.map_map]
  rfl

theorem monic_of_map_eq_prod_X_sub_C {u : Polynomial ℝ} {s : Multiset ℂ}
    (hu : u.map (algebraMap ℝ ℂ) = (s.map fun ρ =>
        (Polynomial.X - Polynomial.C ρ : Polynomial ℂ)).prod) :
    u.Monic := by
  have h : (u.map (algebraMap ℝ ℂ)).Monic := hu ▸ Polynomial.monic_multiset_prod_of_monic _ _
    (fun ρ _ => Polynomial.monic_X_sub_C ρ)
  rw [Polynomial.Monic, Polynomial.leadingCoeff_map_of_injective (algebraMap ℝ ℂ).injective] at h
  exact (algebraMap ℝ ℂ).injective (h.trans (map_one _).symm)

theorem coeff_zero_ne_zero_of_map_eq_prod {u : Polynomial ℝ} {s : Multiset ℂ}
    (hu : u.map (algebraMap ℝ ℂ) = (s.map fun ρ =>
        (Polynomial.X - Polynomial.C ρ : Polynomial ℂ)).prod)
    (hs : ∀ ρ ∈ s, ρ ≠ 0) : u.coeff 0 ≠ 0 := by
  intro h0
  have h := congrArg (fun p => p.coeff 0) hu
  simp only [Polynomial.coeff_map, h0, map_zero] at h
  rw [Polynomial.coeff_zero_eq_eval_zero, Polynomial.eval_multiset_prod, Multiset.map_map] at h
  obtain ⟨ρ, hρ, hρ0⟩ := Multiset.prod_eq_zero_iff.mp h.symm |> Multiset.mem_map.mp
  exact hs ρ hρ (by simpa using hρ0)

theorem eulerDeriv_of_mul_eq {c A B LA LB : ℂ⟦X⟧} (hcB : c * B = A) (hdA : eulerDeriv A = LA * A)
    (hdB : eulerDeriv B = LB * B) (hB0 : B ≠ 0) : eulerDeriv c = (LA - LB) * c := by
  have e := congrArg eulerDeriv hcB
  rw [eulerDeriv_mul, hdB, hdA] at e
  have key : (eulerDeriv c - (LA - LB) * c) * B = 0 := by linear_combination e - LA * hcB
  exact sub_eq_zero.mp ((mul_eq_zero.mp key).resolve_right hB0)

theorem map_logDeriv_eq {c : ℝ⟦X⟧} {L : ℂ⟦X⟧} (hc0 : constantCoeff c ≠ 0)
    (hd : eulerDeriv (map (algebraMap ℝ ℂ) c) = L * map (algebraMap ℝ ℂ) c) :
    map (algebraMap ℝ ℂ) (eulerDeriv c * c⁻¹) = L := by
  set ι : ℝ⟦X⟧ →+* ℂ⟦X⟧ := map (algebraMap ℝ ℂ)
  have e1 : eulerDeriv c = (eulerDeriv c * c⁻¹) * c := by
    rw [mul_assoc, PowerSeries.inv_mul_cancel _ hc0, mul_one]
  have e2 : eulerDeriv (ι c) = ι (eulerDeriv c * c⁻¹) * ι c := by
    rw [eulerDeriv_map, ← map_mul, ← e1]
  have hιc : ι c ≠ 0 := by
    intro h
    have := congrArg constantCoeff h
    rw [← coeff_zero_eq_constantCoeff_apply, coeff_map, coeff_zero_eq_constantCoeff_apply] at this
    exact hc0 (by simpa using this)
  have key : (ι (eulerDeriv c * c⁻¹) - L) * ι c = 0 := by linear_combination e2.symm.trans hd
  exact sub_eq_zero.mp ((mul_eq_zero.mp key).resolve_right hιc)

theorem coe_map_eq_prod {u : Polynomial ℝ} {s : Multiset ℂ}
    (hu : u.map (algebraMap ℝ ℂ) = (s.map fun ρ =>
        (Polynomial.X - Polynomial.C ρ : Polynomial ℂ)).prod) :
    map (algebraMap ℝ ℂ) (u : ℝ⟦X⟧) = (s.map fun ρ => (X - C ρ : ℂ⟦X⟧)).prod := by
  simp only [← Polynomial.polynomial_map_coe, hu, coe_multiset_prod_map]
  simp

theorem coe_reverse_map_eq_prod {u : Polynomial ℝ} {s : Multiset ℂ}
    (hu : u.map (algebraMap ℝ ℂ) = (s.map fun ρ =>
        (Polynomial.X - Polynomial.C ρ : Polynomial ℂ)).prod) :
    map (algebraMap ℝ ℂ) ((u.reverse : Polynomial ℝ) : ℝ⟦X⟧) = (s.map fun ρ => (1 - C ρ
        * X : ℂ⟦X⟧)).prod := by
  simp only [← Polynomial.polynomial_map_coe, ← reverse_map_of_injective _
      (algebraMap ℝ ℂ).injective, hu,
    reverse_prod_X_sub_C, coe_multiset_prod_map]
  simp

theorem logDerivCoeff_blaschke {u : Polynomial ℝ} {s : Multiset ℂ}
    (hu : u.map (algebraMap ℝ ℂ) = (s.map fun ρ =>
        (Polynomial.X - Polynomial.C ρ : Polynomial ℂ)).prod)
    (hs : ∀ ρ ∈ s, ρ ≠ 0) {n : ℕ} (hn : 1 ≤ n) :
    (logDerivCoeff (blaschke u) n : ℂ) = skewPowerSum s n := by
  have hmon := monic_of_map_eq_prod_X_sub_C hu
  have hc0 : constantCoeff (blaschke u) ≠ 0 := by
    rw [← coeff_zero_eq_constantCoeff_apply, coeff_zero_blaschke, schurCohnParam, hmon.leadingCoeff,
      div_one]
    exact coeff_zero_ne_zero_of_map_eq_prod hu hs
  have hB0 : map (algebraMap ℝ ℂ) ((u.reverse : Polynomial ℝ) : ℝ⟦X⟧) ≠ 0 := by
    intro h
    have := congrArg (coeff 0) h
    rw [coeff_map, coeff_zero_eq_constantCoeff_apply, constantCoeff_reverse_coe,
        hmon.leadingCoeff] at this
    simp at this
  have hcB := congrArg (map (algebraMap ℝ ℂ)) (blaschke_mul_reverse hmon.ne_zero)
  rw [map_mul] at hcB
  have hd := eulerDeriv_of_mul_eq hcB
    (by rw [coe_map_eq_prod hu]
        exact eulerDeriv_multiset_prod s _ _ (fun ρ hρ => eulerDeriv_X_sub_C ρ (hs ρ hρ)))
    (by rw [coe_reverse_map_eq_prod hu]
        exact eulerDeriv_multiset_prod s _ _ (fun ρ _ => eulerDeriv_one_sub_C_mul_X ρ)) hB0
  have h := congrArg (coeff n) (map_logDeriv_eq hc0 hd)
  rw [coeff_map] at h
  rw [logDerivCoeff, show ((coeff n (eulerDeriv (blaschke u) * (blaschke u)⁻¹) : ℝ) : ℂ) =
      algebraMap ℝ ℂ (coeff n (eulerDeriv (blaschke u) * (blaschke u)⁻¹)) from rfl, h, map_sub,
    map_multiset_sum, map_multiset_sum, Multiset.map_map, Multiset.map_map, skewPowerSum,
    ← Multiset.sum_map_sub]
  congr 1
  apply Multiset.map_congr rfl
  intro ρ _
  simp only [Function.comp, map_neg, coeff_geomTail _ hn, inv_pow]
  ring

end

end BoydClean
