import GodelMonodromy.BoydTeam.T8.SmythProof
import GodelMonodromy.BoydTeam.T8.DPSchur

/-!
# T8: the k = 1 row (one root inside the unit circle) from the finite Dufresnoy–Pisot tree

AI-only (Lean team member T8, 13 Dec 2026), unrefereed.  New file, edits nothing.

**Row** (degree `d ≥ 9`): an admissible non-reciprocal unit `P` with exactly one root inside the unit circle and
none on it satisfies `house(P)^d ≥ θ^{3/2}`.  (BoydAssembly treats `d ≤ 31` by the search row first, so `d ≥ 9`
suffices for the assembly.)

**The one hypothesis, `DPTree`** (pure power-series statement, no algebraic numbers): let `f ∈ 1 + zℤ[[z]]`,
`40/61 < c < 1`, and `g` a real power series with `g·(1 - cz) = f·(c - z)` (i.e. `g = f·(c - z)/(1 - cz)`) such
that multiplication by `g` is a contraction on every truncation.  Then one of the first eight Schur parameters
of `g` has modulus `≥ 1`.  This is the Dufresnoy–Pisot search tree for Pisot numbers below `61/40`
(Dufresnoy–Pisot 1955), in Schur form.

**Proof of the row from `DPTree`.**  Assume `house^d < θ^{3/2}`.  Then `M(P) < 61/40` and `M(P) ≥ θ` (Smyth), so
`c = 1/M(P) ∈ (40/61, 1)`.  With `F = P(0)P/P*`, `E = 1/F ∈ ℤ[[z]]`, the Smyth factorisation gives
`G = E · H`, `H = P(0)(z - r)/(1 - r z)` (`r` the real inside root), `G` a product of `d - 1` Blaschke factors
(a contraction).  After `z ↦ ±z` and a sign, `g = G` is in the form of `DPTree`; so some Schur parameter is
`±1` (`schurPar_sq_le`), and rigidity (`rational_of_rigid`) makes `G = N/D` with `deg D ≤ 7`.  But every root
`α` of `P` outside the circle is then a root of `D` (since `G · Π(z - α) = Π(1 - ᾱ z)`), and these `d - 1 ≥ 8`
roots are distinct (`P` irreducible): contradiction.
-/

namespace BoydTeam.T8

open PowerSeries Finset BoydAssembly ComplexConjugate

noncomputable section

/-! ## 1. Contractions under sign and `z ↦ -z` -/

theorem contrR_C_mul {g : PowerSeries ℝ} (hg : ContrR g) {u : ℝ} (hu : u ^ 2 = 1) :
    ContrR (C u * g) := by
  intro N p
  have := hg N p
  calc ∑ j ∈ range N, (coeff j (C u * g * p)) ^ 2 = ∑ j ∈ range N, (coeff j (g * p)) ^ 2 := by
        apply sum_congr rfl; intro j _
        rw [mul_assoc, coeff_C_mul, mul_pow, hu, one_mul]
    _ ≤ _ := this

theorem rescale_neg_invol (f : PowerSeries ℝ) : rescale (-1 : ℝ) (rescale (-1 : ℝ) f) = f := by
  rw [rescale_rescale]; norm_num

theorem contrR_rescale {g : PowerSeries ℝ} (hg : ContrR g) : ContrR (rescale (-1 : ℝ) g) := by
  intro N p
  have h := hg N (rescale (-1 : ℝ) p)
  have e : rescale (-1 : ℝ) g * p = rescale (-1 : ℝ) (g * rescale (-1 : ℝ) p) := by
    rw [map_mul, rescale_neg_invol]
  have sq1 : ∀ (q : PowerSeries ℝ) j, (coeff j (rescale (-1 : ℝ) q)) ^ 2 = (coeff j q) ^ 2 := by
    intro q j
    rw [coeff_rescale, mul_pow, ← pow_mul, mul_comm j 2, pow_mul]; norm_num
  rw [e]
  simp only [sq1] at h ⊢
  exact h

/-! ## 2. Real and imaginary parts -/

/-- Imaginary part, coefficientwise. -/
def imPart (f : PowerSeries ℂ) : PowerSeries ℝ := PowerSeries.mk fun n => (coeff n f).im

theorem rePart_mul_real (f : PowerSeries ℂ) (q : PowerSeries ℝ) :
    rePart (f * PowerSeries.map Complex.ofRealHom q) = rePart f * q := by
  ext n
  rw [coeff_rePart, coeff_mul, coeff_mul, Complex.re_sum]
  apply sum_congr rfl
  intro x _
  simp [coeff_rePart, coeff_map, Complex.mul_re]

theorem imPart_mul_real (f : PowerSeries ℂ) (q : PowerSeries ℝ) :
    imPart (f * PowerSeries.map Complex.ofRealHom q) = imPart f * q := by
  ext n
  simp only [imPart, coeff_mk]
  rw [coeff_mul, coeff_mul, Complex.im_sum]
  apply sum_congr rfl
  intro x _
  simp [coeff_mk, coeff_map, Complex.mul_im]

theorem eq_map_rePart {f : PowerSeries ℂ} (h : imPart f = 0) :
    f = PowerSeries.map Complex.ofRealHom (rePart f) := by
  ext n
  have hi : (coeff n f).im = 0 := by
    have := congrArg (coeff n) h; simpa [imPart, coeff_mk] using this
  apply Complex.ext <;> simp [coeff_map, coeff_rePart, hi]

/-! ## 3. Polynomials supported in degree ≤ 7 -/

/-- `φ` has no coefficient beyond degree `7`. -/
def Low7 {R : Type*} [Semiring R] (φ : PowerSeries R) : Prop := ∀ n, 7 < n → coeff n φ = 0

theorem low7_coe {R : Type*} [Semiring R] {p : Polynomial R} (hp : p.natDegree ≤ 7) :
    Low7 (p : PowerSeries R) := by
  intro n hn
  rw [Polynomial.coeff_coe]
  exact Polynomial.coeff_eq_zero_of_natDegree_lt (by omega)

theorem low7_C_mul {R : Type*} [Semiring R] {φ : PowerSeries R} (h : Low7 φ) (a : R) :
    Low7 (C a * φ) := by
  intro n hn; rw [coeff_C_mul, h n hn, mul_zero]

theorem low7_rescale {R : Type*} [CommSemiring R] {φ : PowerSeries R} (h : Low7 φ) (a : R) :
    Low7 (rescale a φ) := by
  intro n hn; rw [coeff_rescale, h n hn, mul_zero]

theorem low7_map {φ : PowerSeries ℝ} (h : Low7 φ) :
    Low7 (PowerSeries.map Complex.ofRealHom φ) := by
  intro n hn; rw [coeff_map, h n hn, map_zero]

theorem low7_eq_trunc {R : Type*} [CommSemiring R] {φ : PowerSeries R} (h : Low7 φ) :
    φ = ((trunc 8 φ : Polynomial R) : PowerSeries R) := by
  ext n
  rw [Polynomial.coeff_coe, coeff_trunc]
  split_ifs with hn
  · rfl
  · exact h n (by omega)

/-! ## 4. The k = 1 set-up -/

theorem rIn_eq_filter_lt {P : Polynomial ℤ} (hnu : NoUnimodularRoot P) :
    rIn P = (rts P).filter fun β => ‖β‖ < 1 := by
  rw [rIn]
  apply Multiset.filter_congr
  intro β hβ
  exact ⟨fun h => lt_of_le_of_ne h (hnu β hβ), le_of_lt⟩

theorem card_rOut {P : Polynomial ℤ} (hP : Admissible P) (hnu : NoUnimodularRoot P) (hk : kIn P = 1) :
    Multiset.card (rOut P) = P.natDegree - 1 := by
  have hsplit := Multiset.filter_add_not (fun β : ℂ => ‖β‖ ≤ 1) (rts P)
  have h := congrArg Multiset.card hsplit
  rw [Multiset.card_add, card_rts hP.monic] at h
  have hin : Multiset.card (rIn P) = 1 := by rw [rIn_eq_filter_lt hnu]; exact hk
  change Multiset.card (rIn P) + Multiset.card (rOut P) = P.natDegree at h
  omega

theorem rts_nodup {P : Polynomial ℤ} (hP : Admissible P) : (rts P).Nodup := by
  have hprim : P.IsPrimitive := hP.monic.isPrimitive
  have hQ : Irreducible (P.map (Int.castRingHom ℚ)) :=
    (Polynomial.IsPrimitive.Int.irreducible_iff_irreducible_map_cast hprim).mp hP.irred
  have hsep : (P.map (Int.castRingHom ℚ)).Separable := PerfectField.separable_of_irreducible hQ
  have hsep2 := hsep.map (f := algebraMap ℚ ℂ)
  rw [Polynomial.map_map] at hsep2
  have e : (algebraMap ℚ ℂ).comp (Int.castRingHom ℚ) = algebraMap ℤ ℂ := RingHom.ext_int _ _
  rw [e] at hsep2
  rw [rts, Polynomial.aroots_def]
  exact Polynomial.nodup_roots hsep2

/-- The unique inside root is real. -/
theorem rIn_real {P : Polynomial ℤ} (hP : Admissible P) (hnu : NoUnimodularRoot P) (hk : kIn P = 1) :
    ∃ ρ : ℝ, rIn P = {(ρ : ℂ)} := by
  have hin : Multiset.card (rIn P) = 1 := by rw [rIn_eq_filter_lt hnu]; exact hk
  obtain ⟨r, hr⟩ := Multiset.card_eq_one.mp hin
  have hrmem : r ∈ rIn P := by rw [hr]; exact Multiset.mem_singleton_self r
  have hrR : r ∈ rts P := Multiset.mem_of_mem_filter hrmem
  have hr1 : ‖r‖ ≤ 1 := (Multiset.mem_filter.mp hrmem).2
  have hP0 : P ≠ 0 := hP.monic.ne_zero
  have hconjmem : conj r ∈ rIn P := by
    apply Multiset.mem_filter.mpr
    refine ⟨?_, by rw [Complex.norm_conj]; exact hr1⟩
    rw [rts, Polynomial.mem_aroots] at hrR ⊢
    refine ⟨hP0, ?_⟩
    have h := Polynomial.aeval_algHom_apply ((starRingEnd ℂ).toIntAlgHom) r P
    rw [hrR.2, map_zero] at h
    exact h
  rw [hr, Multiset.mem_singleton] at hconjmem
  refine ⟨r.re, ?_⟩
  rw [hr]
  congr 1
  exact (Complex.conj_eq_iff_re.mp hconjmem).symm

/-- `G · Π_{|α|>1} (z - α) = Π_{|α|>1} (1 - ᾱ z)`. -/
theorem smythG_mul_Bo (P : Polynomial ℤ) :
    smythG P * ((((rOut P).map fun a => (Polynomial.X - Polynomial.C a : Polynomial ℂ)).prod :
      Polynomial ℂ) : PowerSeries ℂ) =
    ((((rOut P).map fun a => (1 - Polynomial.C (conj a) * Polynomial.X : Polynomial ℂ)).prod :
      Polynomial ℂ) : PowerSeries ℂ) := by
  rw [coe_prod_map, coe_prod_map, smythG, ← Multiset.prod_map_mul]
  congr 1
  apply Multiset.map_congr rfl
  intro a ha
  have : ¬ ‖a‖ ≤ 1 := (Multiset.mem_filter.mp ha).2
  have ha0 : a ≠ 0 := by intro h; rw [h, norm_zero] at this; exact this zero_le_one
  have hD : constantCoeff ((Polynomial.X - Polynomial.C a : Polynomial ℂ) : PowerSeries ℂ) ≠ 0 := by
    simp [ha0]
  have hinv := PowerSeries.inv_mul_cancel _ hD
  simp only [Polynomial.coe_sub, Polynomial.coe_X, Polynomial.coe_C, Polynomial.coe_one,
    Polynomial.coe_mul] at hinv ⊢
  rw [bOut, mul_assoc, hinv, mul_one]

/-! ## 5. The row -/

theorem theta32_lt {θ : ℝ} (hθ : θ ^ 3 = θ + 1) : θ ^ ((3 : ℝ) / 2) < 61 / 40 := by
  have h1 := theta_gt_one hθ
  have hθ2 : θ < 1.3248 := by nlinarith [sq_nonneg (θ - 1.3248)]
  have hsq := rpow32_sq (le_of_lt (lt_trans zero_lt_one h1))
  have hnn : 0 ≤ θ ^ ((3 : ℝ) / 2) := Real.rpow_nonneg (by linarith) _
  nlinarith

/-- From a contraction in `DPTree` form, rigidity: `g · D = N` with `D(0) = 1`, `deg ≤ 7`. -/
theorem rational_of_tree (hT : DPTree) {f : PowerSeries ℤ} {c : ℝ} {g : PowerSeries ℝ}
    (hf : coeff 0 f = 1) (hc : 40 / 61 < c) (hc1 : c < 1) (hrel : g * (1 - C c * X) = toR f * (C c - X))
    (hg : ContrR g) :
    ∃ N D : Polynomial ℝ, D.coeff 0 = 1 ∧ D.natDegree ≤ 7 ∧ N.natDegree ≤ 7 ∧
      g * (D : PowerSeries ℝ) = (N : PowerSeries ℝ) := by
  have hbad := hT f c g hf hc hc1 hrel hg
  push_neg at hbad
  classical
  have hex : ∃ i, i ≤ 7 ∧ 1 ≤ (schurPar g i) ^ 2 := hbad
  obtain ⟨⟨hk7, hk1⟩, hmin⟩ := (Nat.find_eq_iff hex).mp rfl
  set k := Nat.find hex
  have hlow : ∀ i < k, (schurPar g i) ^ 2 < 1 := by
    intro i hi
    by_contra h; push_neg at h
    exact hmin i hi ⟨by omega, h⟩
  have heq : (schurPar g k) ^ 2 = 1 := le_antisymm (schurPar_sq_le hg k hlow) hk1
  obtain ⟨N, D, hD0, hD, hN, hND⟩ := rational_of_rigid hg k hlow heq
  exact ⟨N, D, hD0, by omega, by omega, hND⟩

theorem toR_rescale (E : PowerSeries ℤ) : toR (rescale (-1 : ℤ) E) = rescale (-1 : ℝ) (toR E) := by
  ext n; simp [coeff_toR, coeff_rescale]

theorem rescale_neg_one_C (a : ℝ) : rescale (-1 : ℝ) (C a) = C a := by
  ext n; simp [coeff_rescale, coeff_C]; split_ifs with h <;> simp [h]

/-- **Row k = 1 for `d ≥ 9`, given `DPTree`.** -/
theorem boyd_k1_of_tree {θ : ℝ} (hθ : θ ^ 3 = θ + 1) (hT : DPTree) {P : Polynomial ℤ}
    (hP : Admissible P) (hu : IsUnit (P.coeff 0)) (hnr : ¬ Reciprocal P) (hk : kIn P = 1)
    (hnu : NoUnimodularRoot P) (hd : 9 ≤ P.natDegree) : BoydIneq θ P := by
  by_contra hB
  have hθ1 := theta_gt_one hθ
  obtain ⟨β0, hβ0, hmax⟩ := exists_max_root hP
  have h1 := one_le_max hP hu hmax
  have hlt : ‖β0‖ ^ P.natDegree < θ ^ ((3 : ℝ) / 2) := by
    by_contra h; push_neg at h; exact hB ⟨β0, hβ0, h⟩
  -- the Mahler measure
  have hMx : (toC P).mahlerMeasure = Real.exp (xOut P) := mahlerMeasure_eq_exp_xOut hP.monic
  have hx := xOut_le hP hmax h1
  rw [hk, Nat.cast_one] at hx
  have hMle : (toC P).mahlerMeasure ≤ ‖β0‖ ^ (P.natDegree - 1) := by
    rw [hMx]
    have e : ((P.natDegree : ℝ) - 1) = ((P.natDegree - 1 : ℕ) : ℝ) := by
      rw [Nat.cast_sub (by omega)]; simp
    rw [e] at hx
    calc Real.exp (xOut P) ≤ Real.exp (((P.natDegree - 1 : ℕ) : ℝ) * Real.log ‖β0‖) :=
          Real.exp_le_exp.mpr hx
      _ = ‖β0‖ ^ (P.natDegree - 1) := by
          rw [Real.exp_nat_mul, Real.exp_log (by linarith)]
  have hMlt : (toC P).mahlerMeasure < 61 / 40 := by
    calc (toC P).mahlerMeasure ≤ ‖β0‖ ^ (P.natDegree - 1) := hMle
      _ ≤ ‖β0‖ ^ P.natDegree := pow_le_pow_right₀ h1 (Nat.sub_le _ _)
      _ < θ ^ ((3 : ℝ) / 2) := hlt
      _ < 61 / 40 := theta32_lt hθ
  have hMθ : θ ≤ (toC P).mahlerMeasure := smythHyp_proved hθ P hP hnr hu
  have hGM := normG0_mul_mahler hP.monic
  set M := (toC P).mahlerMeasure with hM
  set G := smythG P with hGdef
  set c := ‖PowerSeries.constantCoeff G‖ with hc
  have hc0 : c = 1 / M := by rw [eq_div_iff (by linarith)]; linarith
  have hcl : 40 / 61 < c := by rw [hc0, lt_div_iff₀ (by linarith)]; linarith
  have hcu : c < 1 := by rw [hc0, div_lt_one (by linarith)]; linarith
  -- the inside root and `H`
  obtain ⟨ρ, hρ⟩ := rIn_real hP hnu hk
  set P0 : ℤ := P.coeff 0
  have hP0sq : (P0 : ℝ) * P0 = 1 := by exact_mod_cast unit_sq hu
  have hC : (C ((P0 : ℤ) : ℝ) : PowerSeries ℝ) * C ((P0 : ℤ) : ℝ) = 1 := by
    rw [← map_mul, hP0sq, map_one]
  have hH : smythH P * (1 - C (ρ : ℂ) * X) = C ((P0 : ℤ) : ℂ) * (X - C (ρ : ℂ)) := by
    have hD : constantCoeff (1 - C (ρ : ℂ) * X) ≠ 0 := by simp
    have hinv := PowerSeries.inv_mul_cancel _ hD
    rw [smythH, hρ, Multiset.map_singleton, Multiset.prod_singleton, bIn, Complex.conj_ofReal]
    rw [mul_assoc, mul_assoc, hinv, mul_one]
  -- `E = 1/F`
  set E := invOfUnit (smythF P) 1 with hE
  have hFE : smythF P * E = 1 := mul_invOfUnit _ 1 (by
    rw [← coeff_zero_eq_constantCoeff_apply, smythF_coeff0 hu]; simp)
  have hE0 : coeff 0 E = 1 := by
    rw [coeff_zero_eq_constantCoeff_apply, hE, constantCoeff_invOfUnit]; simp
  have hGE : G = PowerSeries.map (Int.castRingHom ℂ) E * smythH P := by
    rw [← smythFG hP.monic, ← mul_assoc, ← map_mul, mul_comm E, hFE, map_one, one_mul]
  have hmapE : PowerSeries.map (Int.castRingHom ℂ) E = PowerSeries.map Complex.ofRealHom (toR E) := by
    rw [toR, ← RingHom.comp_apply (PowerSeries.map Complex.ofRealHom), ← PowerSeries.map_comp]
    congr 2
  set q : PowerSeries ℝ := toR E * (C ((P0 : ℤ) : ℝ) * (X - C ρ)) with hq
  have hlin : (1 - C (ρ : ℂ) * X : PowerSeries ℂ) =
      PowerSeries.map Complex.ofRealHom (1 - C ρ * X) := by simp
  have hGrel : G * PowerSeries.map Complex.ofRealHom (1 - C ρ * X) =
      PowerSeries.map Complex.ofRealHom q := by
    rw [← hlin, hGE, mul_assoc, hH, hmapE, hq]
    simp only [map_mul, map_sub, PowerSeries.map_C, PowerSeries.map_X]
    simp
  set gR := rePart G with hgR
  have hgRrel : gR * (1 - C ρ * X) = q := by
    have := congrArg rePart hGrel
    rw [rePart_mul_real] at this
    rw [this]
    ext n; simp [coeff_rePart, coeff_map]
  have hDne : (1 - C ρ * X : PowerSeries ℝ) ≠ 0 := by
    intro h; have := congrArg constantCoeff h; simp at this
  have hIm : imPart G = 0 := by
    have := congrArg imPart hGrel
    rw [imPart_mul_real] at this
    have h0 : imPart (PowerSeries.map Complex.ofRealHom q) = 0 := by
      ext n; simp [imPart, coeff_map]
    rw [h0] at this
    exact (mul_eq_zero.mp this).resolve_right hDne
  have hGreal : G = PowerSeries.map Complex.ofRealHom gR := eq_map_rePart hIm
  have hgRc : ContrR gR := contrR_re (contrC_smythG P)
  -- `c = |ρ|`
  have hg0 : coeff 0 gR = -(P0 : ℝ) * ρ := by
    have hE0R : constantCoeff (toR E) = 1 := by
      rw [← coeff_zero_eq_constantCoeff_apply, coeff_toR, hE0]; simp
    have := congrArg constantCoeff hgRrel
    rw [coeff_zero_eq_constantCoeff_apply]
    simp only [hq, map_mul, map_sub, map_one, constantCoeff_C, constantCoeff_X, mul_zero, sub_zero,
      mul_one, zero_sub, hE0R, one_mul] at this
    linarith
  have hcρ : c = |ρ| := by
    have : PowerSeries.constantCoeff G = ((coeff 0 gR : ℝ) : ℂ) := by
      rw [hGreal, ← coeff_zero_eq_constantCoeff_apply, coeff_map]; rfl
    rw [hc, this, Complex.norm_real, Real.norm_eq_abs, hg0, abs_mul, abs_neg]
    have : |(P0 : ℝ)| = 1 := by
      rcases Int.isUnit_iff.mp hu with h | h <;> simp [P0, h]
    rw [this, one_mul]
  -- normalise and apply the tree
  obtain ⟨D', N', hD'0, hD'7, hN'7, hrat⟩ : ∃ D' N' : PowerSeries ℝ, coeff 0 D' = 1 ∧ Low7 D' ∧ Low7 N' ∧
      gR * D' = N' := by
    rcases lt_or_gt_of_ne (show ρ ≠ 0 by intro h; rw [h, abs_zero] at hcρ; linarith) with hneg | hpos
    · -- ρ = -c
      have hρc : ρ = -c := by rw [hcρ, abs_of_neg hneg]; ring
      set g' := C ((P0 : ℤ) : ℝ) * rescale (-1 : ℝ) gR with hg'
      have hg'c : ContrR g' := contrR_C_mul (contrR_rescale hgRc) (by nlinarith)
      have hrel' : g' * (1 - C c * X) = toR (rescale (-1 : ℤ) E) * (C c - X) := by
        have := congrArg (rescale (-1 : ℝ)) hgRrel
        rw [map_mul, hq, map_mul, map_mul, map_sub, map_sub, map_mul, map_one, rescale_neg_one_C,
          rescale_neg_one_C, rescale_neg_one_X, hρc] at this
        rw [hg', toR_rescale]
        simp only [map_neg, neg_neg] at this
        linear_combination (C ((P0 : ℤ) : ℝ)) * this +
          (rescale (-1 : ℝ) (toR E) * (C c - X)) * hC
      have hf0 : coeff 0 (rescale (-1 : ℤ) E) = 1 := by rw [coeff_rescale, hE0]; simp
      obtain ⟨N, D, hD0, hD, hN, hND⟩ := rational_of_tree hT hf0 hcl hcu hrel' hg'c
      refine ⟨rescale (-1 : ℝ) (D : PowerSeries ℝ), C ((P0 : ℤ) : ℝ) * rescale (-1 : ℝ) (N : PowerSeries ℝ),
        ?_, low7_rescale (low7_coe hD) _, low7_C_mul (low7_rescale (low7_coe hN) _) _, ?_⟩
      · rw [coeff_rescale, Polynomial.coeff_coe, hD0]; simp
      · have e := congrArg (rescale (-1 : ℝ)) hND
        rw [map_mul, hg', map_mul, rescale_neg_one_C, rescale_neg_invol] at e
        linear_combination (C ((P0 : ℤ) : ℝ)) * e +
          (-(gR * rescale (-1 : ℝ) (D : PowerSeries ℝ))) * hC
    · -- ρ = c
      have hρc : ρ = c := by rw [hcρ, abs_of_pos hpos]
      set g' := C (-((P0 : ℤ) : ℝ)) * gR with hg'
      have hg'c : ContrR g' := contrR_C_mul hgRc (by nlinarith)
      have hrel' : g' * (1 - C c * X) = toR E * (C c - X) := by
        rw [hg', mul_assoc, ← hρc, hgRrel, hq]
        simp only [map_neg]
        linear_combination (toR E * (C ρ - X)) * hC
      obtain ⟨N, D, hD0, hD, hN, hND⟩ := rational_of_tree hT hE0 hcl hcu hrel' hg'c
      refine ⟨(D : PowerSeries ℝ), C (-((P0 : ℤ) : ℝ)) * (N : PowerSeries ℝ), ?_, low7_coe hD,
        low7_C_mul (low7_coe hN) _, ?_⟩
      · rw [Polynomial.coeff_coe, hD0]
      · rw [← hND, hg']
        simp only [map_neg]
        linear_combination (-(gR * (D : PowerSeries ℝ))) * hC
  -- back to `ℂ` and polynomials
  set Dc := PowerSeries.map Complex.ofRealHom D'
  set Nc := PowerSeries.map Complex.ofRealHom N'
  have hGDN : G * Dc = Nc := by rw [hGreal, ← map_mul, hrat]
  set Dp := trunc 8 Dc
  set Np := trunc 8 Nc
  have hDp : (Dp : PowerSeries ℂ) = Dc := (low7_eq_trunc (low7_map hD'7)).symm
  have hNp : (Np : PowerSeries ℂ) = Nc := (low7_eq_trunc (low7_map hN'7)).symm
  set Bo := ((rOut P).map fun a => (Polynomial.X - Polynomial.C a : Polynomial ℂ)).prod
  set Ao := ((rOut P).map fun a => (1 - Polynomial.C (conj a) * Polynomial.X : Polynomial ℂ)).prod
  have hpoly : Ao * Dp = Np * Bo := by
    rw [← Polynomial.coe_inj, Polynomial.coe_mul, Polynomial.coe_mul, hDp, hNp, ← smythG_mul_Bo P,
      ← hGDN]
    ring
  have hDp0 : Dp ≠ 0 := by
    intro h
    have := congrArg (fun p : Polynomial ℂ => p.coeff 0) h
    simp only [Dp, coeff_trunc, Dc, coeff_map, hD'0] at this
    simp at this
  have hroots : ∀ α ∈ rOut P, Polynomial.IsRoot Dp α := by
    intro α hα
    have hα1 : 1 < ‖α‖ := not_le.mp (Multiset.mem_filter.mp hα).2
    have e := congrArg (Polynomial.eval α) hpoly
    rw [Polynomial.eval_mul, Polynomial.eval_mul] at e
    have hBo : Polynomial.eval α Bo = 0 := by
      rw [Polynomial.eval_multiset_prod]
      apply Multiset.prod_eq_zero
      exact Multiset.mem_map.mpr ⟨_, Multiset.mem_map.mpr ⟨α, hα, rfl⟩, by simp⟩
    have hAo : Polynomial.eval α Ao ≠ 0 := by
      rw [Polynomial.eval_multiset_prod]
      apply Multiset.prod_ne_zero
      intro h
      obtain ⟨y, hy, hy0⟩ := Multiset.mem_map.mp h
      obtain ⟨b, hb, rfl⟩ := Multiset.mem_map.mp hy
      have hb1 : 1 < ‖b‖ := not_le.mp (Multiset.mem_filter.mp hb).2
      simp only [Polynomial.eval_sub, Polynomial.eval_one, Polynomial.eval_mul, Polynomial.eval_C,
        Polynomial.eval_X] at hy0
      have : conj b * α = 1 := by linear_combination -hy0
      have hn := congrArg norm this
      rw [norm_mul, Complex.norm_conj, norm_one] at hn
      nlinarith [norm_nonneg α, norm_nonneg b]
    rw [hBo, mul_zero] at e
    exact (mul_eq_zero.mp e).resolve_left hAo
  have hnod : (rOut P).Nodup := (rts_nodup hP).filter _
  have hle : rOut P ≤ Dp.roots := by
    rw [Multiset.le_iff_subset hnod]
    intro α hα
    exact (Polynomial.mem_roots hDp0).mpr (hroots α hα)
  have hcard := Multiset.card_le_card hle
  have hdeg : Dp.natDegree < 8 := natDegree_trunc_lt Dc 7
  have := Polynomial.card_roots' Dp
  rw [card_rOut hP hnu hk] at hcard
  omega

end

end BoydTeam.T8

#print axioms BoydTeam.T8.boyd_k1_of_tree
