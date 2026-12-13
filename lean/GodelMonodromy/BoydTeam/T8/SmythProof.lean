import GodelMonodromy.BoydTeam.T8.Row
import GodelMonodromy.BoydTeam.T8.SmythBlaschke

/-!
# T8: Smyth's theorem `M(P) ≥ θ` for non-reciprocal monic integer `P` with `P(0) = ±1`, and the row
`k ≥ d/3` (Theorem A) with no hypothesis

AI-only (Lean team member T8, 12 Dec 2026), unrefereed.  New file, edits nothing.

Proof (Smyth 1971, in the form of Skoruppa's notes *Heights* §1.9):
* `F = P(0) P / P* ∈ ℤ[[z]]`, `F(0) = 1`, `F ≠ 1` because `P` is not reciprocal;
* over `ℂ`, `P = Π (z - α)`, `P* = Π (1 - ᾱ z)` (the roots are closed under conjugation because `P` has
  integer coefficients);
* `G = Π_{|α|>1} (1 - ᾱ z)/(z - α)`, `H = P(0) Π_{|α|≤1} (z - α)/(1 - ᾱ z)`; then `F G = H`, both are
  truncation contractions (`SmythBlaschke.lean`), and `|G(0)| = Π_{|α|>1} |α|⁻¹ = 1/M(P)`;
* after a rotation, the real parts `g, h` satisfy the hypotheses of `smyth_core`, so `c = 1/M` has
  `c³ + c² ≤ 1`, i.e. `M³ ≥ M + 1`, i.e. `M ≥ θ`.
-/

namespace BoydTeam.T8

open Polynomial BoydAssembly ComplexConjugate

noncomputable section

/-! ## 1. Polynomial identities -/

theorem reverse_map_of_injective {R S : Type*} [Semiring R] [Semiring S] (f : R →+* S)
    (hf : Function.Injective f) (p : R[X]) : (p.map f).reverse = p.reverse.map f := by
  ext n
  simp [coeff_reverse, coeff_map, natDegree_map_eq_of_injective hf]

theorem reverse_X_sub_C' (a : ℂ) : (X - C a : ℂ[X]).reverse = 1 - C a * X := by
  ext n
  rw [coeff_reverse, natDegree_X_sub_C]
  rcases n with _ | _ | n
  · rw [revAt_le (by norm_num)]; simp [coeff_X, coeff_C, coeff_one]
  · rw [revAt_le (by norm_num)]; simp [coeff_X, coeff_C, coeff_one]
  · rw [revAt_eq_self_of_lt (by omega)]
    simp [coeff_X, coeff_C, coeff_one]

theorem reverse_prod_X_sub_C (s : Multiset ℂ) :
    ((s.map fun a => (X - C a : ℂ[X])).prod).reverse = (s.map fun a => (1 - C a * X : ℂ[X])).prod := by
  induction s using Multiset.induction_on with
  | empty => simpa using reverse_C (1 : ℂ)
  | cons a s ih =>
    rw [Multiset.map_cons, Multiset.prod_cons, reverse_mul_of_domain, ih, reverse_X_sub_C',
      Multiset.map_cons, Multiset.prod_cons]

theorem toC_eq_prod {P : ℤ[X]} (hm : P.Monic) :
    toC P = ((rts P).map fun a => (X - C a : ℂ[X])).prod := by
  have hs : (toC P).Splits := IsAlgClosed.splits _
  rw [rts, aroots_def]
  exact hs.eq_prod_roots_of_monic (hm.map _)

theorem toC_map_conj (P : ℤ[X]) : (toC P).map (starRingEnd ℂ) = toC P := by
  rw [toC, Polynomial.map_map]
  congr 1

theorem toC_reverse_eq_prod {P : ℤ[X]} (hm : P.Monic) :
    (P.reverse).map (algebraMap ℤ ℂ) =
      ((rts P).map fun a => (1 - C (conj a) * X : ℂ[X])).prod := by
  rw [← reverse_map_of_injective _ (RingHom.injective_int _)]
  have h1 : P.map (algebraMap ℤ ℂ) = ((rts P).map fun a => (X - C (conj a) : ℂ[X])).prod := by
    calc P.map (algebraMap ℤ ℂ) = (toC P).map (starRingEnd ℂ) := (toC_map_conj P).symm
      _ = _ := by
        rw [toC_eq_prod hm, Polynomial.map_multiset_prod, Multiset.map_map]
        congr 1
        apply Multiset.map_congr rfl
        intro a _
        simp
  rw [h1]
  have := reverse_prod_X_sub_C ((rts P).map (starRingEnd ℂ))
  rw [Multiset.map_map, Multiset.map_map] at this
  exact this

/-! ## 2. The integer series `F = P(0) P / P*` -/

/-- `F = P(0) · P / P*` as an integer power series (`P*(0) = 1` for monic `P`). -/
def smythF (P : ℤ[X]) : PowerSeries ℤ :=
  PowerSeries.C (P.coeff 0) * (P : PowerSeries ℤ) * PowerSeries.invOfUnit ((P.reverse : ℤ[X]) : PowerSeries ℤ) 1

theorem smythF_mul {P : ℤ[X]} (hm : P.Monic) :
    smythF P * ((P.reverse : ℤ[X]) : PowerSeries ℤ) = PowerSeries.C (P.coeff 0) * (P : PowerSeries ℤ) := by
  have h1 : ((P.reverse : ℤ[X]) : PowerSeries ℤ) * PowerSeries.invOfUnit ((P.reverse : ℤ[X]) : PowerSeries ℤ) 1 = 1 := by
    apply PowerSeries.mul_invOfUnit
    rw [Polynomial.constantCoeff_coe, coeff_zero_reverse, hm.leadingCoeff]
    simp
  rw [smythF]
  linear_combination (PowerSeries.C (P.coeff 0) * (P : PowerSeries ℤ)) * h1

theorem unit_sq {P : ℤ[X]} (hu : IsUnit (P.coeff 0)) : P.coeff 0 * P.coeff 0 = 1 := by
  rcases Int.isUnit_iff.mp hu with h | h <;> rw [h] <;> norm_num

theorem smythF_coeff0 {P : ℤ[X]} (hu : IsUnit (P.coeff 0)) : PowerSeries.coeff 0 (smythF P) = 1 := by
  rw [PowerSeries.coeff_zero_eq_constantCoeff_apply, smythF, map_mul, map_mul,
    PowerSeries.constantCoeff_invOfUnit, PowerSeries.constantCoeff_C, Polynomial.constantCoeff_coe]
  simp [unit_sq hu]

theorem smythF_nontrivial {P : ℤ[X]} (hm : P.Monic) (hu : IsUnit (P.coeff 0))
    (hnr : ¬ Reciprocal P) : ∃ n, 1 ≤ n ∧ PowerSeries.coeff n (smythF P) ≠ 0 := by
  by_contra hcon
  push_neg at hcon
  have hF : smythF P = 1 := by
    ext n
    rcases Nat.eq_zero_or_pos n with h | h
    · subst h; rw [smythF_coeff0 hu]; simp
    · rw [hcon n h]; simp [PowerSeries.coeff_one, h.ne']
  have e := smythF_mul hm
  rw [hF, one_mul, ← Polynomial.coe_C, ← Polynomial.coe_mul, Polynomial.coe_inj] at e
  apply hnr
  rcases Int.isUnit_iff.mp hu with h | h
  · left; rw [e, h]; simp
  · right; rw [e, h]; simp

/-! ## 3. The complex factorisation `F G = H` -/

/-- Roots inside or on the circle. -/
def rIn (P : ℤ[X]) : Multiset ℂ := (rts P).filter fun a => ‖a‖ ≤ 1
/-- Roots outside the circle. -/
def rOut (P : ℤ[X]) : Multiset ℂ := (rts P).filter fun a => ¬ ‖a‖ ≤ 1

/-- `G = Π_{|α|>1} (1 - ᾱ z)/(z - α)`. -/
def smythG (P : ℤ[X]) : PowerSeries ℂ := ((rOut P).map bOut).prod
/-- `H = P(0) Π_{|α|≤1} (z - α)/(1 - ᾱ z)`. -/
def smythH (P : ℤ[X]) : PowerSeries ℂ := PowerSeries.C ((P.coeff 0 : ℤ) : ℂ) * ((rIn P).map bIn).prod

theorem contrC_smythG (P : ℤ[X]) : ContrC (smythG P) := by
  apply contrC_prod
  intro f hf
  obtain ⟨a, ha, rfl⟩ := Multiset.mem_map.mp hf
  have : ¬ ‖a‖ ≤ 1 := (Multiset.mem_filter.mp ha).2
  exact contrC_bOut (by linarith [not_le.mp this])

theorem contrC_smythH {P : ℤ[X]} (hu : IsUnit (P.coeff 0)) : ContrC (smythH P) := by
  apply contrC_mul
  · apply contrC_C
    rcases Int.isUnit_iff.mp hu with h | h <;> rw [h] <;> simp
  · apply contrC_prod
    intro f hf
    obtain ⟨a, ha, rfl⟩ := Multiset.mem_map.mp hf
    exact contrC_bIn (Multiset.mem_filter.mp ha).2

/-- Coercion `ℂ[X] → PowerSeries ℂ` of a product of linear factors. -/
theorem coe_prod_map (s : Multiset ℂ) (f : ℂ → ℂ[X]) :
    (((s.map f).prod : ℂ[X]) : PowerSeries ℂ) = (s.map fun a => ((f a : ℂ[X]) : PowerSeries ℂ)).prod := by
  have := map_multiset_prod (Polynomial.coeToPowerSeries.ringHom (R := ℂ)) (s.map f)
  rw [Multiset.map_map] at this
  exact this

theorem prod_mul_inv_one (s : Multiset ℂ) (f : ℂ → PowerSeries ℂ) (hf : ∀ a ∈ s, PowerSeries.constantCoeff (f a) ≠ 0) :
    (s.map f).prod * (s.map fun a => (f a)⁻¹).prod = 1 := by
  rw [← Multiset.prod_map_mul]
  rw [Multiset.map_congr rfl (fun a ha => PowerSeries.mul_inv_cancel (f a) (hf a ha))]
  simp

theorem smyth_alg {R : Type*} [CommRing R] {F G H Ai Ao Bi Bo Ai' Bo' c : R}
    (e : F * (Ai * Ao) = c * (Bi * Bo)) (e1 : Bo * Bo' = 1) (e2 : Ai * Ai' = 1)
    (hG : G = Ao * Bo') (hH : H = c * (Bi * Ai')) : F * G = H := by
  subst hG hH
  linear_combination (-(F * Ao * Bo')) * e2 + (Ai' * Bo') * e + (c * Bi * Ai') * e1

theorem smythFG {P : ℤ[X]} (hm : P.Monic) :
    PowerSeries.map (Int.castRingHom ℂ) (smythF P) * smythG P = smythH P := by
  -- the identity `F · P* = P(0) P`, over `ℂ`
  have e := congrArg (PowerSeries.map (Int.castRingHom ℂ)) (smythF_mul hm)
  rw [map_mul, map_mul, PowerSeries.map_C, ← Polynomial.polynomial_map_coe,
    ← Polynomial.polynomial_map_coe] at e
  rw [← algebraMap_int_eq, toC_reverse_eq_prod hm] at e
  rw [show P.map (algebraMap ℤ ℂ) = toC P from rfl, toC_eq_prod hm] at e
  rw [coe_prod_map, coe_prod_map] at e
  -- split the roots
  have hsplit : rts P = rIn P + rOut P := (Multiset.filter_add_not _ _).symm
  rw [hsplit, Multiset.map_add, Multiset.prod_add, Multiset.map_add, Multiset.prod_add] at e
  rw [algebraMap_int_eq, eq_intCast] at e
  apply smyth_alg e
  · apply prod_mul_inv_one
    intro a ha
    have : ¬ ‖a‖ ≤ 1 := (Multiset.mem_filter.mp ha).2
    have ha0 : a ≠ 0 := by intro h; rw [h, norm_zero] at this; exact this zero_le_one
    simp [ha0]
  · apply prod_mul_inv_one
    intro a _
    simp
  · rw [smythG, ← Multiset.prod_map_mul]
    congr 1
    apply Multiset.map_congr rfl
    intro a _
    simp [bOut]
  · rw [smythH]
    apply congrArg (PowerSeries.C ((P.coeff 0 : ℤ) : ℂ) * ·)
    rw [← Multiset.prod_map_mul]
    apply congrArg Multiset.prod
    apply Multiset.map_congr rfl
    intro a _
    simp [bIn]

/-! ## 4. `|G(0)| = 1 / M(P)` -/

theorem constantCoeff_bOut {a : ℂ} (ha : a ≠ 0) : PowerSeries.constantCoeff (bOut a) = (-a)⁻¹ := by
  simp [bOut, PowerSeries.constantCoeff_inv]

theorem norm_G0_mul (t : Multiset ℂ) :
    ‖((t.filter fun a => ¬ ‖a‖ ≤ 1).map fun a => (-a)⁻¹).prod‖ * (t.map fun a => max 1 ‖a‖).prod = 1 := by
  induction t using Multiset.induction_on with
  | empty => simp
  | cons a t ih =>
    by_cases ha : ‖a‖ ≤ 1
    · rw [Multiset.filter_cons_of_neg (p := fun a : ℂ => ¬ ‖a‖ ≤ 1) t (by simpa using ha), Multiset.map_cons, Multiset.prod_cons,
        max_eq_left ha, one_mul, ih]
    · rw [Multiset.filter_cons_of_pos (p := fun a : ℂ => ¬ ‖a‖ ≤ 1) t ha, Multiset.map_cons, Multiset.prod_cons, Multiset.map_cons,
        Multiset.prod_cons, max_eq_right (le_of_lt (not_le.mp ha)), norm_mul]
      have ha0 : ‖a‖ ≠ 0 := by intro h; rw [h] at ha; exact ha zero_le_one
      rw [norm_inv, norm_neg]
      calc ‖a‖⁻¹ * ‖((t.filter fun a => ¬ ‖a‖ ≤ 1).map fun a => (-a)⁻¹).prod‖ *
            (‖a‖ * (t.map fun a => max 1 ‖a‖).prod)
          = (‖a‖⁻¹ * ‖a‖) * (‖((t.filter fun a => ¬ ‖a‖ ≤ 1).map fun a => (-a)⁻¹).prod‖ *
            (t.map fun a => max 1 ‖a‖).prod) := by ring
        _ = 1 := by rw [ih, inv_mul_cancel₀ ha0, one_mul]

theorem smythG_const (P : ℤ[X]) :
    PowerSeries.constantCoeff (smythG P) = ((rOut P).map fun a => (-a)⁻¹).prod := by
  rw [smythG, map_multiset_prod, Multiset.map_map]
  congr 1
  apply Multiset.map_congr rfl
  intro a ha
  have : ¬ ‖a‖ ≤ 1 := (Multiset.mem_filter.mp ha).2
  have ha0 : a ≠ 0 := by intro h; rw [h, norm_zero] at this; exact this zero_le_one
  exact constantCoeff_bOut ha0

theorem mahler_monic {P : ℤ[X]} (hm : P.Monic) :
    (toC P).mahlerMeasure = ((rts P).map fun a => max 1 ‖a‖).prod := by
  rw [mahlerMeasure_eq_leadingCoeff_mul_prod_roots, (hm.map (algebraMap ℤ ℂ)).leadingCoeff, norm_one,
    one_mul, rts, aroots_def]

theorem normG0_mul_mahler {P : ℤ[X]} (hm : P.Monic) :
    ‖PowerSeries.constantCoeff (smythG P)‖ * (toC P).mahlerMeasure = 1 := by
  rw [smythG_const, mahler_monic hm, rOut]
  exact norm_G0_mul _

/-! ## 5. Smyth's theorem -/

/-- **Smyth's theorem** (unit case): a monic non-reciprocal `P ∈ ℤ[X]` with `P(0) = ±1` has
`M(P)³ ≥ M(P) + 1`, i.e. `M(P) ≥ θ`.  Here `M` is Mathlib's Mahler measure. -/
theorem smyth_cubic {P : ℤ[X]} (hm : P.Monic) (hu : IsUnit (P.coeff 0)) (hnr : ¬ Reciprocal P) :
    (toC P).mahlerMeasure + 1 ≤ (toC P).mahlerMeasure ^ 3 := by
  have hGM := normG0_mul_mahler hm
  obtain ⟨M, hM⟩ : ∃ M, M = (toC P).mahlerMeasure := ⟨_, rfl⟩
  rw [← hM] at hGM ⊢
  obtain ⟨G0, hG0def⟩ : ∃ G0, G0 = PowerSeries.constantCoeff (smythG P) := ⟨_, rfl⟩
  rw [← hG0def] at hGM
  obtain ⟨c, hcdef⟩ : ∃ c, c = ‖G0‖ := ⟨_, rfl⟩
  rw [← hcdef] at hGM
  have hM0' : 0 ≤ M := by rw [hM]; exact mahlerMeasure_nonneg _
  have hc0' : 0 ≤ c := by rw [hcdef]; exact norm_nonneg _
  have hc0 : 0 < c := by
    rcases hc0'.lt_or_eq with h | h
    · exact h
    · rw [← h, zero_mul] at hGM; exact absurd hGM zero_ne_one
  have hM0 : 0 < M := by
    rcases hM0'.lt_or_eq with h | h
    · exact h
    · rw [← h, mul_zero] at hGM; exact absurd hGM zero_ne_one
  -- rotation
  obtain ⟨u, hu_def⟩ : ∃ u : ℂ, u = conj G0 / (c : ℂ) := ⟨_, rfl⟩
  have hcC : (c : ℂ) ≠ 0 := by exact_mod_cast hc0.ne'
  have hun : ‖u‖ = 1 := by
    rw [hu_def, norm_div, Complex.norm_conj, Complex.norm_real, Real.norm_eq_abs, abs_of_pos hc0,
      ← hcdef, div_self hc0.ne']
  have huG : u * G0 = (c : ℂ) := by
    rw [hu_def, div_mul_eq_mul_div, Complex.conj_mul', ← hcdef]
    field_simp
  have hg : ContrR (rePart (PowerSeries.C u * smythG P)) :=
    contrR_re (contrC_mul (contrC_C hun.le) (contrC_smythG P))
  have hh : ContrR (rePart (PowerSeries.C u * smythH P)) :=
    contrR_re (contrC_mul (contrC_C hun.le) (contrC_smythH hu))
  have hrel : rePart (PowerSeries.C u * smythH P) =
      toR (smythF P) * rePart (PowerSeries.C u * smythG P) := by
    have : PowerSeries.C u * smythH P =
        PowerSeries.map (Int.castRingHom ℂ) (smythF P) * (PowerSeries.C u * smythG P) := by
      rw [← smythFG hm]; ring
    rw [this, rePart_intMul]
  have hgc : PowerSeries.coeff 0 (rePart (PowerSeries.C u * smythG P)) = c := by
    rw [coeff_rePart, PowerSeries.coeff_zero_eq_constantCoeff_apply, map_mul,
      PowerSeries.constantCoeff_C, ← hG0def, huG, Complex.ofReal_re]
  have hcore := smyth_core (smythF P) (smythF_coeff0 hu) (smythF_nontrivial hm hu hnr) _ _ hg hh
    hrel hgc hc0
  -- `c = 1/M`
  have hcM : c = M⁻¹ := by field_simp; linarith
  rw [hcM] at hcore
  have h3 : M⁻¹ ^ 3 * M ^ 3 = 1 := by field_simp
  have h2 : M⁻¹ ^ 2 * M ^ 3 = M := by field_simp
  nlinarith [mul_le_mul_of_nonneg_right hcore (le_of_lt (pow_pos hM0 3))]

/-- `M³ ≥ M + 1` and `θ³ = θ + 1` give `θ ≤ M` (for `M ≥ 0`). -/
theorem theta_le_of_cubic {θ M : ℝ} (hθ : θ ^ 3 = θ + 1) (hM0 : 0 ≤ M) (h : M + 1 ≤ M ^ 3) : θ ≤ M := by
  have hθ1 := theta_gt_one hθ
  by_contra hlt
  push_neg at hlt
  have hM1 : 1 ≤ M := by
    by_contra h1
    have h1' : 0 ≤ 1 - M := by linarith [not_le.mp h1]
    nlinarith [mul_nonneg hM0 h1', mul_nonneg (mul_nonneg hM0 hM0) h1']
  nlinarith [mul_pos (sub_pos.mpr hlt) (show 0 < θ ^ 2 + θ * M + M ^ 2 - 1 by nlinarith)]

/-- **Smyth's theorem**, in the form of the hypothesis `SmythHyp θ` of `Row.lean`. -/
theorem smythHyp_proved {θ : ℝ} (hθ : θ ^ 3 = θ + 1) : SmythHyp θ := by
  intro P hP hnr hu
  exact theta_le_of_cubic hθ (mahlerMeasure_nonneg _) (smyth_cubic hP.monic hu hnr)

/-- **Row `k ≥ d/3` (Theorem A), fully proved.**  Exactly the type of `BoydAssembly.RowInputs.thmA`:
for admissible, non-reciprocal `P` with `P(0) = ±1` and at least `d/3` roots inside the unit circle,
`house(P)^d ≥ θ^{3/2}`. -/
theorem thmA_proved {θ : ℝ} (hθ : θ ^ 3 = θ + 1) :
    ∀ P : ℤ[X], Admissible P → ¬ Reciprocal P → IsUnit (P.coeff 0) → P.natDegree ≤ 3 * kIn P →
      BoydIneq θ P :=
  thmA_of_smyth hθ (smythHyp_proved hθ)

end

end BoydTeam.T8

#print axioms BoydTeam.T8.smyth_cubic
#print axioms BoydTeam.T8.smythHyp_proved
#print axioms BoydTeam.T8.thmA_proved
