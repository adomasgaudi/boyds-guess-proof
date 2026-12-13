import GodelMonodromy.BoydClean.Schur.Affine

namespace BoydClean

open PowerSeries Finset

noncomputable section

structure Quad where
  a : ℝ⟦X⟧
  b : ℝ⟦X⟧
  c : ℝ⟦X⟧
  d : ℝ⟦X⟧

def Quad.one : Quad := ⟨1, 0, 0, 1⟩

def Quad.mul (p q : Quad) : Quad :=
  ⟨p.a * q.a + p.b * q.c, p.a * q.b + p.b * q.d, p.c * q.a + p.d * q.c, p.c * q.b + p.d * q.d⟩

def Quad.det (q : Quad) : ℝ⟦X⟧ := q.a * q.d - q.b * q.c

def Quad.act (q : Quad) (f : ℝ⟦X⟧) : ℝ⟦X⟧ := (q.a * f + q.b) * (q.c * f + q.d)⁻¹

def paramQuad (γ : ℝ) : Quad := ⟨X, C γ, C γ * X, 1⟩

def transfer (γ : ℕ → ℝ) : ℕ → Quad
  | 0 => Quad.one
  | n + 1 => (transfer γ n).mul (paramQuad (γ n))

theorem Quad.det_mul (p q : Quad) : (p.mul q).det = p.det * q.det := by
  simp only [Quad.det, Quad.mul]; ring

theorem Quad.act_mul (p q : Quad) (f : ℝ⟦X⟧) (hq : constantCoeff (q.c * f + q.d) ≠ 0) :
    (p.mul q).act f = p.act (q.act f) := by
  set D := q.c * f + q.d
  have hD : D * D⁻¹ = 1 := PowerSeries.mul_inv_cancel _ hq
  have hden : (p.mul q).c * f + (p.mul q).d = (p.c * q.act f + p.d) * D := by
    simp only [Quad.mul, Quad.act, D]
    linear_combination (-(p.c * q.b) - p.c * q.a * f) * hD
  have hnum : (p.mul q).a * f + (p.mul q).b = (p.a * q.act f + p.b) * D := by
    simp only [Quad.mul, Quad.act, D]
    linear_combination (-(p.a * q.b) - p.a * q.a * f) * hD
  show ((p.mul q).a * f + (p.mul q).b) * ((p.mul q).c * f + (p.mul q).d)⁻¹ = p.act (q.act f)
  rw [hden, hnum, PowerSeries.mul_inv_rev]
  calc _ = (p.a * q.act f + p.b) * (D * D⁻¹) * (p.c * q.act f + p.d)⁻¹ := by ring
    _ = p.act (q.act f) := by rw [hD, mul_one]; rfl

theorem Quad.act_sub_act_zero (q : Quad) (f : ℝ⟦X⟧) (hd : constantCoeff q.d ≠ 0)
    (hcd : constantCoeff (q.c * f + q.d) ≠ 0) :
    q.act f - q.act 0 = q.det * f * (q.d * (q.c * f + q.d))⁻¹ := by
  have h1 : q.d * q.d⁻¹ = 1 := PowerSeries.mul_inv_cancel _ hd
  have h2 : (q.c * f + q.d) * (q.c * f + q.d)⁻¹ = 1 := PowerSeries.mul_inv_cancel _ hcd
  simp only [Quad.act, Quad.det, mul_zero, zero_add, PowerSeries.mul_inv_rev]
  linear_combination (-(q.a * f + q.b) * (q.c * f + q.d)⁻¹) * h1 + (q.b * q.d⁻¹) * h2

theorem act_paramQuad (γ : ℝ) (f : ℝ⟦X⟧) : (paramQuad γ).act f = inverseSchurStep γ f := by
  simp only [Quad.act, paramQuad, inverseSchurStep]
  ring_nf

theorem det_paramQuad (γ : ℝ) : (paramQuad γ).det = X * C (1 - γ ^ 2) := by
  simp only [Quad.det, paramQuad, map_sub, map_one, map_pow]; ring

theorem det_transfer (γ : ℕ → ℝ) (m : ℕ) : (transfer γ m).det = X ^ m * C (schurRadius γ m) := by
  induction m with
  | zero => simp [transfer, Quad.one, Quad.det, schurRadius]
  | succ m ih =>
    simp only [schurRadius] at ih ⊢
    rw [transfer, Quad.det_mul, ih, det_paramQuad, prod_range_succ, map_mul, pow_succ]
    ring

theorem constantCoeff_transfer_c_d (γ : ℕ → ℝ) : ∀ m : ℕ,
    constantCoeff (transfer γ m).c = 0 ∧ constantCoeff (transfer γ m).d = 1
  | 0 => by simp [transfer, Quad.one]
  | m + 1 => by
    obtain ⟨hc, hd⟩ := constantCoeff_transfer_c_d γ m
    simp [transfer, Quad.mul, paramQuad, hc, hd]

theorem transfer_act (γ : ℕ → ℝ) : ∀ (m : ℕ) (t : ℝ⟦X⟧),
    (transfer γ m).act t = schurOfParams γ m t
  | 0, t => by simp [transfer, Quad.act, Quad.one, schurOfParams]
  | m + 1, t => by
    rw [transfer, Quad.act_mul _ _ _ (by simp [paramQuad]), act_paramQuad, transfer_act γ m,
      schurOfParams_succ_snoc]

def detQuotient (γ : ℕ → ℝ) (m : ℕ) (t : ℝ⟦X⟧) : ℝ⟦X⟧ :=
  C (schurRadius γ m) * t * ((transfer γ m).d * ((transfer γ m).c * t + (transfer γ m).d))⁻¹

theorem schurOfParams_sub_centreSeries_eq_det (γ : ℕ → ℝ) (m : ℕ) (t : ℝ⟦X⟧) :
    schurOfParams γ m t - centreSeries γ m =
      X ^ m * detQuotient γ m t := by
  obtain ⟨hc, hd⟩ := constantCoeff_transfer_c_d γ m
  rw [← transfer_act, centreSeries, ← transfer_act,
    Quad.act_sub_act_zero _ _ (by rw [hd]; exact one_ne_zero) (by simp [hc, hd]), det_transfer,
    detQuotient]
  ring

theorem constantCoeff_detQuotient (γ : ℕ → ℝ) (m : ℕ) (t : ℝ⟦X⟧) :
    constantCoeff (detQuotient γ m t) = schurRadius γ m * constantCoeff t := by
  obtain ⟨hc, hd⟩ := constantCoeff_transfer_c_d γ m
  simp [detQuotient, hc, hd]

theorem coeff_eq_coeff_centreSeries_of_lt_by_det {g : ℝ⟦X⟧} {m n : ℕ}
    (hγ : ∀ j < m, schurParam g j ^ 2 ≠ 1) (hn : n < m) :
    coeff n g = coeff n (centreSeries (schurParam g) m) := by
  have h := schurOfParams_sub_centreSeries_eq_det (schurParam g) m (schurSeq g m)
  rw [schurOfParams_schurParam m g hγ, sub_eq_iff_eq_add'] at h
  rw [congrArg (coeff n) h, map_add, coeff_X_pow_mul']
  simp only [show ¬ m ≤ n by omega, ↓reduceIte, add_zero]

theorem coeff_eq_centre_add_schurRadius_mul_by_det {g : ℝ⟦X⟧} {m : ℕ}
    (hγ : ∀ j < m, schurParam g j ^ 2 ≠ 1) :
    coeff m g = coeff m (centreSeries (schurParam g) m) +
      schurRadius (schurParam g) m * schurParam g m := by
  have h := schurOfParams_sub_centreSeries_eq_det (schurParam g) m (schurSeq g m)
  rw [schurOfParams_schurParam m g hγ, sub_eq_iff_eq_add'] at h
  rw [congrArg (coeff m) h, map_add, coeff_X_pow_mul']
  simp only [le_refl, ↓reduceIte, Nat.sub_self, coeff_zero_eq_constantCoeff_apply,
    constantCoeff_detQuotient, schurParam]

end

end BoydClean
