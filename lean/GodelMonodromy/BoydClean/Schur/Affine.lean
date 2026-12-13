import GodelMonodromy.BoydClean.Schur.Algorithm
import GodelMonodromy.BoydClean.Schur.LogDerivCoeff
import Mathlib.Analysis.Complex.Trigonometric

namespace BoydClean

open PowerSeries Finset

noncomputable section

def schurOfParams (γ : ℕ → ℝ) : ℕ → ℝ⟦X⟧ → ℝ⟦X⟧
  | 0, tail => tail
  | m + 1, tail => inverseSchurStep (γ 0) (schurOfParams (fun j => γ (j + 1)) m tail)

def centreSeries (γ : ℕ → ℝ) (m : ℕ) : ℝ⟦X⟧ := schurOfParams γ m 0

def logDerivCentre (γ : ℕ → ℝ) (m : ℕ) : ℝ := logDerivCoeff (centreSeries γ m) m

def schurRadius (γ : ℕ → ℝ) (m : ℕ) : ℝ := ∏ j ∈ range m, (1 - γ j ^ 2)

theorem inverseSchurStep_sub (γ : ℝ) (f f' : ℝ⟦X⟧) :
    inverseSchurStep γ f - inverseSchurStep γ f' =
      X * (C (1 - γ ^ 2) * (f - f') * ((1 + C γ * X * f)⁻¹ * (1 + C γ * X * f')⁻¹)) := by
  have hD : (1 + C γ * X * f) * (1 + C γ * X * f)⁻¹ = 1 :=
    PowerSeries.mul_inv_cancel _ (by rw [constantCoeff_inverseSchurStep_den]; exact one_ne_zero)
  have hD' : (1 + C γ * X * f') * (1 + C γ * X * f')⁻¹ = 1 :=
    PowerSeries.mul_inv_cancel _ (by rw [constantCoeff_inverseSchurStep_den]; exact one_ne_zero)
  rw [inverseSchurStep, inverseSchurStep, map_sub, map_one, map_pow]
  linear_combination (-((C γ + X * f) * (1 + C γ * X * f)⁻¹)) * hD'
    + ((C γ + X * f') * (1 + C γ * X * f')⁻¹) * hD

theorem schurOfParams_succ_snoc : ∀ (m : ℕ) (γ : ℕ → ℝ) (t : ℝ⟦X⟧),
    schurOfParams γ (m + 1) t = schurOfParams γ m (inverseSchurStep (γ m) t)
  | 0, γ, t => rfl
  | m + 1, γ, t => by
    rw [schurOfParams, schurOfParams_succ_snoc m (fun j => γ (j + 1)) t]
    rfl

theorem schurOfParams_sub : ∀ (m : ℕ) (γ : ℕ → ℝ) (t t' v : ℝ⟦X⟧) (n : ℕ), t - t' = X ^ n * v →
    ∃ w : ℝ⟦X⟧, schurOfParams γ m t - schurOfParams γ m t' = X ^ (n + m) * w ∧
      constantCoeff w = schurRadius γ m * constantCoeff v
  | 0, γ, t, t', v, n, h => ⟨v, by simpa [schurOfParams] using h, by simp [schurRadius]⟩
  | m + 1, γ, t, t', v, n, h => by
    obtain ⟨w, hw, hw0⟩ := schurOfParams_sub m (fun j => γ (j + 1)) t t' v n h
    set f := schurOfParams (fun j => γ (j + 1)) m t
    set f' := schurOfParams (fun j => γ (j + 1)) m t'
    refine ⟨C (1 - γ 0 ^ 2) * w * ((1 + C (γ 0) * X * f)⁻¹ * (1 + C (γ 0) * X * f')⁻¹), ?_, ?_⟩
    · show inverseSchurStep (γ 0) f - inverseSchurStep (γ 0) f' = _
      rw [inverseSchurStep_sub, hw, pow_succ]
      ring
    · rw [map_mul, map_mul, map_mul, PowerSeries.constantCoeff_inv, PowerSeries.constantCoeff_inv,
        constantCoeff_inverseSchurStep_den, constantCoeff_inverseSchurStep_den, hw0,
          constantCoeff_C]
      simp only [schurRadius]
      rw [prod_range_succ' (fun j => 1 - γ j ^ 2)]
      simp only [inv_one, mul_one]
      ring

theorem schurOfParams_congr : ∀ (m : ℕ) (γ γ' : ℕ → ℝ) (t : ℝ⟦X⟧), (∀ j < m, γ j = γ' j) →
    schurOfParams γ m t = schurOfParams γ' m t
  | 0, _, _, _, _ => rfl
  | m + 1, γ, γ', t, h => by
    simp only [schurOfParams]
    rw [h 0 (by omega), schurOfParams_congr m _ _ t (fun j hj => h (j + 1) (by omega))]

theorem coeff_zero_schurOfParams (γ : ℕ → ℝ) {m : ℕ} (hm : 1 ≤ m) (t : ℝ⟦X⟧) :
    coeff 0 (schurOfParams γ m t) = γ 0 := by
  obtain ⟨k, rfl⟩ : ∃ k, m = k + 1 := ⟨m - 1, by omega⟩
  exact coeff_zero_inverseSchurStep _ _

theorem constantCoeff_centreSeries (γ : ℕ → ℝ) {m : ℕ} (hm : 1 ≤ m) :
    constantCoeff (centreSeries γ m) = γ 0 := by
  rw [← coeff_zero_eq_constantCoeff_apply, centreSeries, coeff_zero_schurOfParams γ hm]

theorem schurOfParams_schurParam : ∀ (m : ℕ) (g : ℝ⟦X⟧), (∀ j < m, schurParam g j ^ 2 ≠ 1) →
    schurOfParams (schurParam g) m (schurSeq g m) = g
  | 0, _, _ => rfl
  | m + 1, g, h => by
    have hstep := schurOfParams_schurParam m (schurStep g)
      (fun j hj => by rw [schurParam_schurStep]; exact h (j + 1) (by omega))
    have hpar : (fun j => schurParam g (j + 1)) = schurParam (schurStep g) := by
      funext j; rw [schurParam_schurStep]
    simp only [schurOfParams]
    rw [hpar, ← schurSeq_schurStep, hstep]
    exact inverseSchurStep_schurStep (h 0 (by omega))

theorem schurOfParams_eq_centreSeries_add (γ : ℕ → ℝ) (m : ℕ) (t : ℝ⟦X⟧) :
    ∃ w : ℝ⟦X⟧, schurOfParams γ m t = centreSeries γ m + X ^ m * w ∧
      constantCoeff w = schurRadius γ m * constantCoeff t := by
  obtain ⟨w, hw, hw0⟩ := schurOfParams_sub m γ t 0 t 0 (by simp)
  refine ⟨w, ?_, hw0⟩
  rw [centreSeries, ← sub_eq_iff_eq_add', hw, zero_add]

theorem eq_centreSeries_add_X_pow_mul {g : ℝ⟦X⟧} {m : ℕ} (hγ : ∀ j < m, schurParam g j ^ 2 ≠ 1) :
    ∃ w : ℝ⟦X⟧, g = centreSeries (schurParam g) m + X ^ m * w ∧
      constantCoeff w = schurRadius (schurParam g) m * schurParam g m := by
  obtain ⟨w, hw, hw0⟩ := schurOfParams_eq_centreSeries_add (schurParam g) m (schurSeq g m)
  rw [schurOfParams_schurParam m g hγ] at hw
  exact ⟨w, hw, by rw [hw0, schurParam, coeff_zero_eq_constantCoeff_apply]⟩

theorem coeff_eq_coeff_centreSeries_of_lt {g : ℝ⟦X⟧} {m n : ℕ}
    (hγ : ∀ j < m, schurParam g j ^ 2 ≠ 1) (hn : n < m) :
    coeff n g = coeff n (centreSeries (schurParam g) m) := by
  obtain ⟨w, hw, -⟩ := eq_centreSeries_add_X_pow_mul hγ
  rw [congrArg (coeff n) hw, map_add, coeff_X_pow_mul']
  simp only [show ¬ m ≤ n by omega, ↓reduceIte, add_zero]

theorem coeff_eq_centre_add_schurRadius_mul {g : ℝ⟦X⟧} {m : ℕ}
    (hγ : ∀ j < m, schurParam g j ^ 2 ≠ 1) :
    coeff m g = coeff m (centreSeries (schurParam g) m) +
      schurRadius (schurParam g) m * schurParam g m := by
  obtain ⟨w, hw, hw0⟩ := eq_centreSeries_add_X_pow_mul hγ
  rw [congrArg (coeff m) hw, map_add, coeff_X_pow_mul']
  simp only [le_refl, ↓reduceIte, Nat.sub_self, coeff_zero_eq_constantCoeff_apply, hw0]

theorem logDerivCoeff_eq_logDerivCoeff_centreSeries_of_lt {g : ℝ⟦X⟧} {m n : ℕ} (hm : 1 ≤ m)
    (hγ : ∀ j < m, schurParam g j ^ 2 ≠ 1) (h0 : schurParam g 0 ≠ 0) (hn : n < m) :
    logDerivCoeff g n = logDerivCoeff (centreSeries (schurParam g) m) n := by
  obtain ⟨w, hw, -⟩ := eq_centreSeries_add_X_pow_mul hγ
  have hc0 := constantCoeff_centreSeries (schurParam g) hm
  rw [congrArg (fun h => logDerivCoeff h n) hw,
    logDerivCoeff_add_X_pow_mul_of_lt hm (by rw [hc0]; exact h0) hn]

theorem logDerivCoeff_eq_logDerivCentre_add_schurRadius_mul {g : ℝ⟦X⟧} {m : ℕ} (hm : 1 ≤ m)
    (hγ : ∀ j < m, schurParam g j ^ 2 ≠ 1) (h0 : schurParam g 0 ≠ 0) :
    logDerivCoeff g m = logDerivCentre (schurParam g) m +
      m * schurRadius (schurParam g) m / schurParam g 0 * schurParam g m := by
  obtain ⟨w, hw, hw0⟩ := eq_centreSeries_add_X_pow_mul hγ
  have hc0 := constantCoeff_centreSeries (schurParam g) hm
  rw [congrArg (fun h => logDerivCoeff h m) hw,
    logDerivCoeff_add_X_pow_mul_self hm (by rw [hc0]; exact h0), hw0, hc0, logDerivCentre]
  ring

theorem logDerivCoeff_schurOfParams {γ : ℕ → ℝ} {m : ℕ} (hm : 1 ≤ m) (h0 : γ 0 ≠ 0) (t : ℝ⟦X⟧) :
    logDerivCoeff (schurOfParams γ m t) m =
      logDerivCentre γ m + m * schurRadius γ m / γ 0 * constantCoeff t := by
  obtain ⟨w, hw, hw0⟩ := schurOfParams_eq_centreSeries_add γ m t
  have hc0 := constantCoeff_centreSeries γ hm
  rw [hw, logDerivCoeff_add_X_pow_mul_self hm (by rw [hc0]; exact h0), hw0, hc0, logDerivCentre]
  ring

theorem logDerivCentre_congr {m : ℕ} {γ γ' : ℕ → ℝ} (h : ∀ j < m, γ j = γ' j) :
    logDerivCentre γ m = logDerivCentre γ' m := by
  rw [logDerivCentre, logDerivCentre, centreSeries, centreSeries, schurOfParams_congr m γ γ' 0 h]

theorem schurRadius_eq_mul_prod_Ico (γ : ℕ → ℝ) {m : ℕ} (hm : 1 ≤ m) :
    schurRadius γ m = (1 - γ 0 ^ 2) * ∏ j ∈ Ico 1 m, (1 - γ j ^ 2) := by
  obtain ⟨k, rfl⟩ : ∃ k, m = k + 1 := ⟨m - 1, by omega⟩
  rw [schurRadius, prod_range_succ', prod_Ico_eq_prod_range, Nat.add_sub_cancel, mul_comm]
  congr 1
  apply prod_congr rfl
  intro j _
  rw [add_comm 1 j]

theorem schurRadius_div_exp_neg (γ : ℕ → ℝ) {m : ℕ} (hm : 1 ≤ m) {x : ℝ}
    (hx : γ 0 = Real.exp (-x)) :
    schurRadius γ m / γ 0 = 2 * Real.sinh x * ∏ j ∈ Ico 1 m, (1 - γ j ^ 2) := by
  rw [schurRadius_eq_mul_prod_Ico γ hm, hx, Real.sinh_eq]
  rw [Real.exp_neg]
  have he : Real.exp x ≠ 0 := (Real.exp_pos _).ne'
  field_simp

theorem logDerivCoeff_eq_logDerivCentre_add_sinh_mul {g : ℝ⟦X⟧} {m : ℕ} (hm : 1 ≤ m)
    (hγ : ∀ j < m, schurParam g j ^ 2 ≠ 1) {x : ℝ} (hx : schurParam g 0 = Real.exp (-x)) :
    logDerivCoeff g m = logDerivCentre (schurParam g) m +
      2 * m * Real.sinh x * (∏ j ∈ Ico 1 m, (1 - schurParam g j ^ 2)) * schurParam g m := by
  have h0 : schurParam g 0 ≠ 0 := by rw [hx]; exact (Real.exp_pos _).ne'
  rw [logDerivCoeff_eq_logDerivCentre_add_schurRadius_mul hm hγ h0, mul_div_assoc,
    schurRadius_div_exp_neg _ hm hx]
  ring

end

end BoydClean
