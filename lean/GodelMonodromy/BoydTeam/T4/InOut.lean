import Mathlib
import GodelMonodromy.BoydAssembly
import GodelMonodromy.BoydTeam.T4.Series
import GodelMonodromy.BoydTeam.T4.Reduction

/-!
# T4: the inside and outside Blaschke products `c_in`, `c_out` of `P` as real power series (AI-only, unrefereed)

Lean team member T4, 12-13 Dec 2026.  New file; edits nothing.

Let `P ∈ ℤ[X]` be monic, `P(0) = ±1`, without roots on the unit circle; `k` roots inside, `d - k` outside,
`x = log M(P)`.  Proved here:

* `p_in`: a monic REAL polynomial whose complex roots are exactly the inside roots of `P` (degree `k`);
  `q_out`: a monic real polynomial whose roots are the `1/β`, `β` the outside roots (degree `d - k`).
  (Real because the root multiset of `P` is closed under complex conjugation, `rts_conj`.)
* `cser p σ = σ p / p* ∈ ℝ⟦X⟧` (a real finite Blaschke product as a power series, `p*` = reverse).
* `c_in := cser p_in σ_in`, `c_out := cser q_out σ_out` (signs `σ = ±1`) satisfy
  `c(0) = e^{-x}` and `z c_in' = c_in · Σ I_n z^n`, `z c_out' = c_out · Σ (-O_n) z^n`, with `I_n = Iin P n`,
  `O_n = Oout P n` (BOYD-F345 §2.1: `c_in = e^{-x} exp(Σ I_n z^n/n)`, `c_out = e^{-x} exp(-Σ O_n z^n/n)`).
-/

namespace BoydTeam.T4

open Polynomial BoydAssembly

noncomputable section

/-! ## 1. Real polynomials from conjugation-invariant root multisets -/

/-- `∏_{β ∈ s} (X - β)` over `ℂ`. -/
def cprod (s : Multiset ℂ) : ℂ[X] := (s.map (fun β => X - Polynomial.C β)).prod

theorem cprod_monic (s : Multiset ℂ) : (cprod s).Monic :=
  monic_multiset_prod_of_monic _ _ (fun β _ => monic_X_sub_C β)

theorem roots_cprod (s : Multiset ℂ) : (cprod s).roots = s := roots_multiset_prod_X_sub_C s

theorem map_conj_cprod (s : Multiset ℂ) :
    (cprod s).map (starRingEnd ℂ) = cprod (s.map (starRingEnd ℂ)) := by
  simp [cprod, Polynomial.map_multiset_prod, Multiset.map_map]

/-- A conjugation-invariant multiset of roots gives a monic real polynomial. -/
theorem real_of_conj_inv (s : Multiset ℂ) (hs : s.map (starRingEnd ℂ) = s) :
    ∃ p : ℝ[X], p.map Complex.ofRealHom = cprod s ∧ p.Monic := by
  have hl : cprod s ∈ lifts Complex.ofRealHom := by
    rw [lifts_iff_coeff_lifts]
    intro n
    have h := congrArg (fun q => q.coeff n) (map_conj_cprod s)
    simp only [coeff_map, hs] at h
    exact ⟨_, Complex.conj_eq_iff_re.mp h⟩
  obtain ⟨q, hq, -, hmon⟩ := lifts_and_degree_eq_and_monic hl (cprod_monic s)
  exact ⟨q, hq, hmon⟩

/-- The complex roots of `P ∈ ℤ[X]` are closed under conjugation (with multiplicity). -/
theorem rts_conj {P : ℤ[X]} (hm : P.Monic) : (rts P).map (starRingEnd ℂ) = rts P := by
  have hs : (P.map (algebraMap ℤ ℂ)).Splits := IsAlgClosed.splits _
  have hcard : Multiset.card (P.map (algebraMap ℤ ℂ)).roots = (P.map (algebraMap ℤ ℂ)).natDegree :=
    hs.natDegree_eq_card_roots.symm
  have h := roots_map_of_injective_of_card_eq_natDegree (f := starRingEnd ℂ) (RingHom.injective _) hcard
  have hfix : (P.map (algebraMap ℤ ℂ)).map (starRingEnd ℂ) = P.map (algebraMap ℤ ℂ) := by
    rw [Polynomial.map_map]; congr 1
  rw [hfix] at h
  rw [rts, aroots_def]; exact h

theorem filter_conj {P : ℤ[X]} (hm : P.Monic) (p : ℝ → Prop) [DecidablePred p] :
    ((rts P).filter (fun β => p ‖β‖)).map (starRingEnd ℂ) = (rts P).filter (fun β => p ‖β‖) := by
  conv_rhs => rw [← rts_conj hm]
  rw [Multiset.filter_map]
  congr 1
  apply Multiset.filter_congr
  intro β _
  simp [Function.comp, Complex.norm_conj]

/-- Inside roots `|β| < 1`. -/
abbrev Rin (P : ℤ[X]) : Multiset ℂ := (rts P).filter (fun β => ‖β‖ < 1)
/-- Outside roots `|β| > 1`. -/
abbrev Rout (P : ℤ[X]) : Multiset ℂ := (rts P).filter (fun β => 1 < ‖β‖)
/-- The reflected outside roots `1/β`. -/
abbrev Rq (P : ℤ[X]) : Multiset ℂ := (Rout P).map (fun β => β⁻¹)

theorem Rin_conj {P : ℤ[X]} (hm : P.Monic) : (Rin P).map (starRingEnd ℂ) = Rin P :=
  filter_conj hm (fun r => r < 1)

theorem Rq_conj {P : ℤ[X]} (hm : P.Monic) : (Rq P).map (starRingEnd ℂ) = Rq P := by
  have h : (Rout P).map (starRingEnd ℂ) = Rout P := filter_conj hm (fun r => 1 < r)
  unfold Rq
  rw [Multiset.map_map]
  conv_rhs => rw [← h, Multiset.map_map]
  apply Multiset.map_congr rfl
  intro β _
  simp [map_inv₀]

/-- The inside polynomial `p_in = ∏_{|β|<1} (X - β)`, real monic. -/
def pin (P : ℤ[X]) (hm : P.Monic) : ℝ[X] := (real_of_conj_inv (Rin P) (Rin_conj hm)).choose
/-- The reflected outside polynomial `q_out = ∏_{|β|>1} (X - 1/β)`, real monic. -/
def qout (P : ℤ[X]) (hm : P.Monic) : ℝ[X] := (real_of_conj_inv (Rq P) (Rq_conj hm)).choose

theorem pin_spec {P : ℤ[X]} (hm : P.Monic) :
    (pin P hm).map Complex.ofRealHom = cprod (Rin P) ∧ (pin P hm).Monic :=
  (real_of_conj_inv (Rin P) (Rin_conj hm)).choose_spec

theorem qout_spec {P : ℤ[X]} (hm : P.Monic) :
    (qout P hm).map Complex.ofRealHom = cprod (Rq P) ∧ (qout P hm).Monic :=
  (real_of_conj_inv (Rq P) (Rq_conj hm)).choose_spec

/-! ## 2. Real Blaschke series `σ p / p*` and their log-derivatives -/

theorem rev_coeff_zero {p : ℝ[X]} (hp : p.Monic) :
    PowerSeries.constantCoeff (p.reverse : PowerSeries ℝ) = ((1 : ℝˣ) : ℝ) := by
  rw [Polynomial.constantCoeff_coe, coeff_zero_reverse, hp.leadingCoeff]; rfl

/-- `σ p / p*` as a real power series. -/
def cser (p : ℝ[X]) (σ : ℝ) : PowerSeries ℝ :=
  PowerSeries.C σ * (p : PowerSeries ℝ) * PowerSeries.invOfUnit (p.reverse : PowerSeries ℝ) 1

theorem cser_mul_rev {p : ℝ[X]} (hp : p.Monic) (σ : ℝ) :
    cser p σ * (p.reverse : PowerSeries ℝ) = PowerSeries.C σ * (p : PowerSeries ℝ) := by
  rw [cser, mul_assoc, PowerSeries.invOfUnit_mul _ _ (rev_coeff_zero hp), mul_one]

theorem constantCoeff_cser {p : ℝ[X]} (hp : p.Monic) (σ : ℝ) :
    PowerSeries.constantCoeff (cser p σ) = σ * p.coeff 0 := by
  rw [cser, map_mul, map_mul, PowerSeries.constantCoeff_invOfUnit, PowerSeries.constantCoeff_C,
    Polynomial.constantCoeff_coe]
  simp

theorem cprod_reverse (s : Multiset ℂ) :
    ((cprod s).reverse : PowerSeries ℂ) =
      (s.map (fun β => 1 - PowerSeries.C β * PowerSeries.X)).prod := by
  rw [cprod, reverse_prod_X_sub_C, coe_multiset_prod, Multiset.map_map]
  congr 1; apply Multiset.map_congr rfl; intro β _
  simp [Polynomial.coe_sub, Polynomial.coe_X, Polynomial.coe_C, Polynomial.coe_mul]

theorem cprod_coe (s : Multiset ℂ) :
    ((cprod s) : PowerSeries ℂ) = (s.map (fun β => PowerSeries.X - PowerSeries.C β)).prod := by
  rw [cprod, coe_multiset_prod, Multiset.map_map]
  congr 1; apply Multiset.map_congr rfl; intro β _
  simp [Polynomial.coe_sub, Polynomial.coe_X, Polynomial.coe_C]

/-- Log-derivative of `σ p / p*` (over `ℂ`), `p` with nonzero roots `s`. -/
theorem D_cser_map {p : ℝ[X]} (hp : p.Monic) (σ : ℝ) {s : Multiset ℂ}
    (hps : p.map Complex.ofRealHom = cprod s) (hs0 : ∀ β ∈ s, β ≠ 0) :
    D (PowerSeries.map Complex.ofRealHom (cser p σ)) =
      ((s.map LDroot).sum - (s.map LDrev).sum) * PowerSeries.map Complex.ofRealHom (cser p σ) := by
  set A := PowerSeries.map Complex.ofRealHom (cser p σ)
  have hrev : (p.reverse).map Complex.ofRealHom = (cprod s).reverse := by
    rw [← hps]; ext n
    rw [Polynomial.coeff_map, coeff_reverse, coeff_reverse, Polynomial.coeff_map,
      natDegree_map_eq_of_injective Complex.ofRealHom.injective]
  have e1 : A * ((cprod s).reverse : PowerSeries ℂ) = PowerSeries.C (σ : ℂ) * ((cprod s) : PowerSeries ℂ) := by
    have h := congrArg (PowerSeries.map Complex.ofRealHom) (cser_mul_rev hp σ)
    rw [map_mul, map_mul, PowerSeries.map_C, ← Polynomial.polynomial_map_coe,
      ← Polynomial.polynomial_map_coe, hrev, hps] at h
    exact h
  have hV : HasLD ((cprod s) : PowerSeries ℂ) (s.map LDroot).sum := by
    rw [cprod_coe]; exact HasLD.prod _ _ _ (fun β hβ => hasLD_root (hs0 β hβ))
  have hU : HasLD ((cprod s).reverse : PowerSeries ℂ) (s.map LDrev).sum := by
    rw [cprod_reverse]; exact HasLD.prod _ _ _ (fun β _ => hasLD_rev β)
  unfold HasLD at hV hU
  have e2 : D (A * ((cprod s).reverse : PowerSeries ℂ)) = D (PowerSeries.C (σ : ℂ) * ((cprod s) : PowerSeries ℂ)) := by
    rw [e1]
  rw [D_mul, D_mul, D_C, hU, hV] at e2
  have key : (D A - ((s.map LDroot).sum - (s.map LDrev).sum) * A) * ((cprod s).reverse : PowerSeries ℂ) = 0 := by
    linear_combination e2 - (s.map LDroot).sum * e1
  have hne : ((cprod s).reverse : PowerSeries ℂ) ≠ 0 := by
    apply ne_zero_of_cc
    rw [Polynomial.constantCoeff_coe, coeff_zero_reverse, (cprod_monic s).leadingCoeff]
  exact sub_eq_zero.mp ((mul_eq_zero.mp key).resolve_right hne)

/-- `z c'/c` of `c = σ p/p*`, real: `Iser`. -/
def Iser (p : ℝ[X]) (σ : ℝ) (h : σ * p.coeff 0 ≠ 0) : PowerSeries ℝ :=
  D (cser p σ) * PowerSeries.invOfUnit (cser p σ) (Units.mk0 _ h)

theorem D_cser {p : ℝ[X]} (hp : p.Monic) (σ : ℝ) (h : σ * p.coeff 0 ≠ 0) :
    D (cser p σ) = Iser p σ h * cser p σ := by
  rw [Iser, mul_assoc, PowerSeries.invOfUnit_mul _ _ (by rw [constantCoeff_cser hp]; rfl), mul_one]

/-- **The log-coefficients of `σ p/p*`**: `[z^n] (z c'/c) = Σ_{β ∈ s} (β^n - β^{-n})` (`n ≥ 1`). -/
theorem Iser_coeff {p : ℝ[X]} (hp : p.Monic) (σ : ℝ) (h : σ * p.coeff 0 ≠ 0) {s : Multiset ℂ}
    (hps : p.map Complex.ofRealHom = cprod s) (hs0 : ∀ β ∈ s, β ≠ 0) (n : ℕ) (hn : 1 ≤ n) :
    ((PowerSeries.coeff n (Iser p σ h) : ℝ) : ℂ) = (s.map (fun β => β ^ n - β⁻¹ ^ n)).sum := by
  have e1 := D_cser_map hp σ hps hs0
  have e2 : D (PowerSeries.map Complex.ofRealHom (cser p σ)) =
      PowerSeries.map Complex.ofRealHom (Iser p σ h) * PowerSeries.map Complex.ofRealHom (cser p σ) := by
    rw [D_map, D_cser hp σ h, map_mul]
  have hne : PowerSeries.map Complex.ofRealHom (cser p σ) ≠ 0 := by
    intro h0
    have := congrArg (PowerSeries.coeff 0) h0
    rw [PowerSeries.coeff_map, PowerSeries.coeff_zero_eq_constantCoeff_apply, constantCoeff_cser hp] at this
    apply h
    have h3 : Complex.ofRealHom (σ * p.coeff 0) = 0 := by rw [this]; simp
    exact Complex.ofRealHom.injective (h3.trans (map_zero _).symm)
  have key : (PowerSeries.map Complex.ofRealHom (Iser p σ h) - ((s.map LDroot).sum - (s.map LDrev).sum))
      * PowerSeries.map Complex.ofRealHom (cser p σ) = 0 := by
    linear_combination e2.symm.trans e1
  have hI := sub_eq_zero.mp ((mul_eq_zero.mp key).resolve_right hne)
  have hc := congrArg (PowerSeries.coeff n) hI
  rw [PowerSeries.coeff_map, map_sub, map_multiset_sum, map_multiset_sum, Multiset.map_map,
    Multiset.map_map, ← Multiset.sum_map_sub] at hc
  rw [show ((PowerSeries.coeff n (Iser p σ h) : ℝ) : ℂ) = Complex.ofRealHom (PowerSeries.coeff n (Iser p σ h))
    from rfl, hc]
  congr 1
  apply Multiset.map_congr rfl
  intro β _
  simp [LDroot, LDrev, show n ≠ 0 by omega]
  ring

theorem Iser_coeff_zero {p : ℝ[X]} (σ : ℝ) (h : σ * p.coeff 0 ≠ 0) :
    PowerSeries.coeff 0 (Iser p σ h) = 0 := by
  rw [Iser, PowerSeries.coeff_zero_eq_constantCoeff_apply, map_mul, constantCoeff_D, zero_mul]

/-- The log recursion in T2's indexed form, for any `I` with `I (i+1) = [z^{i+1}] (z c'/c)`. -/
theorem hlog_of {c L : PowerSeries ℝ} (hD : D c = L * c) (hL0 : PowerSeries.coeff 0 L = 0)
    (I : ℕ → ℝ) (hI : ∀ n, 1 ≤ n → I n = PowerSeries.coeff n L) (n : ℕ) :
    ((n : ℝ) + 1) * PowerSeries.coeff (n + 1) c
      = ∑ i ∈ Finset.range (n + 1), I (i + 1) * PowerSeries.coeff (n - i) c := by
  have h := congrArg (PowerSeries.coeff (n + 1)) hD
  rw [coeff_D, PowerSeries.coeff_mul, Finset.Nat.sum_antidiagonal_eq_sum_range_succ_mk,
    Finset.sum_range_succ'] at h
  push_cast at h
  rw [h, hL0, zero_mul, add_zero]
  apply Finset.sum_congr rfl
  intro i _
  rw [hI (i + 1) (by omega)]


/-! ## 3. `c_in` and `c_out` of `P` -/

theorem norm_prod_map (s : Multiset ℂ) (f : ℂ → ℂ) :
    ‖(s.map f).prod‖ = (s.map (fun β => ‖f β‖)).prod := by
  induction s using Multiset.induction_on with
  | empty => simp
  | cons a s ih => simp [norm_mul, ih]

theorem cprod_coeff_zero (s : Multiset ℂ) : (cprod s).coeff 0 = (s.map (fun β => -β)).prod := by
  rw [coeff_zero_eq_eval_zero, cprod, eval_multiset_prod, Multiset.map_map]
  congr 1; apply Multiset.map_congr rfl; intro β _; simp

theorem natDegree_of_spec {p : ℝ[X]} {s : Multiset ℂ} (hps : p.map Complex.ofRealHom = cprod s) :
    p.natDegree = Multiset.card s := by
  rw [← natDegree_map_eq_of_injective Complex.ofRealHom.injective, hps, cprod,
    natDegree_multiset_prod_X_sub_C_eq_card]

theorem roots_of_spec {p : ℝ[X]} {s : Multiset ℂ} (hps : p.map Complex.ofRealHom = cprod s) :
    (p.map Complex.ofRealHom).roots = s := by rw [hps, roots_cprod]

/-- `|p(0)| = ∏_{β∈s} |β|`. -/
theorem abs_coeff_zero_of_spec {p : ℝ[X]} {s : Multiset ℂ} (hps : p.map Complex.ofRealHom = cprod s) :
    |p.coeff 0| = (s.map (fun β => ‖β‖)).prod := by
  have h := congrArg (fun q => q.coeff 0) hps
  simp only [Polynomial.coeff_map, cprod_coeff_zero] at h
  have h2 := congrArg (fun z : ℂ => ‖z‖) h
  simp only [Complex.ofRealHom_eq_coe, Complex.norm_real, Real.norm_eq_abs, norm_prod_map, norm_neg] at h2
  exact h2

/-- The sign making `σ p(0) = |p(0)|`. -/
def sgn (r : ℝ) : ℝ := if 0 ≤ r then 1 else -1

theorem sgn_mul (r : ℝ) : sgn r * r = |r| := by
  unfold sgn; split_ifs with h
  · rw [one_mul, abs_of_nonneg h]
  · rw [neg_one_mul, abs_of_neg (not_le.mp h)]

theorem sgn_pm (r : ℝ) : sgn r = 1 ∨ sgn r = -1 := by
  unfold sgn; split_ifs <;> simp

theorem exp_neg_xOut (P : ℤ[X]) : Real.exp (-xOut P) = ((Rout P).map (fun β => ‖β‖⁻¹)).prod := by
  rw [xOut, ← Multiset.sum_map_neg, Real.exp_multiset_sum, Multiset.map_map]
  apply congrArg
  apply Multiset.map_congr rfl
  intro β hβ
  have h1 : 0 < ‖β‖ := lt_trans one_pos (Multiset.mem_filter.mp hβ).2
  simp only [Function.comp, Real.exp_neg, Real.exp_log h1]

theorem rts_split {P : ℤ[X]} (hnu : ∀ β ∈ rts P, ‖β‖ ≠ 1) : rts P = Rin P + Rout P := by
  conv_lhs => rw [← Multiset.filter_add_not (fun β : ℂ => ‖β‖ < 1) (rts P)]
  congr 1
  apply Multiset.filter_congr
  intro β hβ
  constructor
  · intro h; exact lt_of_le_of_ne (not_lt.mp h) (Ne.symm (hnu β hβ))
  · intro h; exact not_lt.mpr h.le

theorem prod_in_eq {P : ℤ[X]} (hm : P.Monic) (hu : IsUnit (P.coeff 0)) (hnu : ∀ β ∈ rts P, ‖β‖ ≠ 1) :
    ((Rin P).map (fun β => ‖β‖)).prod = Real.exp (-xOut P) := by
  have h1 := coeff0_norm hm
  have habs : |(P.coeff 0 : ℝ)| = 1 := by
    rcases Int.isUnit_iff.mp hu with h | h <;> rw [h] <;> simp
  have hs : BoydAssembly.rts P = Rin P + Rout P := rts_split hnu
  rw [habs, hs, Multiset.map_add, Multiset.prod_add] at h1
  rw [exp_neg_xOut]
  have hpos : 0 < ((Rout P).map (fun β => ‖β‖)).prod := by
    apply Multiset.prod_pos
    intro a ha
    obtain ⟨β, hβ, rfl⟩ := Multiset.mem_map.mp ha
    exact lt_trans one_pos (Multiset.mem_filter.mp hβ).2
  have hinv : ((Rout P).map (fun β => ‖β‖⁻¹)).prod = (((Rout P).map (fun β => ‖β‖)).prod)⁻¹ := by
    rw [← Multiset.prod_map_inv]
  rw [hinv]
  field_simp
  linarith

theorem Rin_ne_zero {P : ℤ[X]} (hu : IsUnit (P.coeff 0)) : ∀ β ∈ Rin P, β ≠ 0 := by
  have h0 : P.coeff 0 ≠ 0 := fun h => by rw [h] at hu; exact not_isUnit_zero hu
  exact fun β hβ => root_ne_zero h0 (Multiset.mem_of_mem_filter hβ)

theorem Rq_ne_zero {P : ℤ[X]} (hu : IsUnit (P.coeff 0)) : ∀ β ∈ Rq P, β ≠ 0 := by
  have h0 : P.coeff 0 ≠ 0 := fun h => by rw [h] at hu; exact not_isUnit_zero hu
  intro γ hγ
  obtain ⟨β, hβ, rfl⟩ := Multiset.mem_map.mp hγ
  exact inv_ne_zero (root_ne_zero h0 (Multiset.mem_of_mem_filter hβ))

theorem coeff0_ne_of_spec {p : ℝ[X]} {s : Multiset ℂ} (hps : p.map Complex.ofRealHom = cprod s)
    (hs0 : ∀ β ∈ s, β ≠ 0) : p.coeff 0 ≠ 0 := by
  intro h
  have := abs_coeff_zero_of_spec hps
  rw [h, abs_zero] at this
  have hpos : 0 < (s.map (fun β => ‖β‖)).prod := by
    apply Multiset.prod_pos
    intro a ha
    obtain ⟨β, hβ, rfl⟩ := Multiset.mem_map.mp ha
    exact norm_pos_iff.mpr (hs0 β hβ)
  linarith

/-- The data of a real Blaschke-type series `c = σ p/p*` attached to `P`. -/
structure BSeries (P : ℤ[X]) (deg : ℕ) (L : ℕ → ℝ) where
  p : ℝ[X]
  σ : ℝ
  hpm : p.Monic
  hdeg : p.natDegree = deg
  hroots : ∀ z ∈ (p.map Complex.ofRealHom).roots, ‖z‖ < 1
  hσ : σ = 1 ∨ σ = -1
  h0 : σ * p.coeff 0 ≠ 0
  hc0 : PowerSeries.constantCoeff (cser p σ) = Real.exp (-xOut P)
  hlogd : D (cser p σ) = Iser p σ h0 * cser p σ
  hL : ∀ n, 1 ≤ n → L n = PowerSeries.coeff n (Iser p σ h0)

/-- **`c_in`**: degree `k`, roots inside, `c_in(0) = e^{-x}`, `z c_in'/c_in = Σ I_n z^n`. -/
def cIn {P : ℤ[X]} (hm : P.Monic) (hu : IsUnit (P.coeff 0)) (hnu : ∀ β ∈ rts P, ‖β‖ ≠ 1) :
    BSeries P (kIn P) (Iin P) where
  p := pin P hm
  σ := sgn ((pin P hm).coeff 0)
  hpm := (pin_spec hm).2
  hdeg := natDegree_of_spec (pin_spec hm).1
  hroots := by
    rw [roots_of_spec (pin_spec hm).1]; intro z hz; exact (Multiset.mem_filter.mp hz).2
  hσ := sgn_pm _
  h0 := by
    rw [sgn_mul]; exact abs_ne_zero.mpr (coeff0_ne_of_spec (pin_spec hm).1 (Rin_ne_zero hu))
  hc0 := by
    rw [constantCoeff_cser (pin_spec hm).2, sgn_mul, abs_coeff_zero_of_spec (pin_spec hm).1,
      prod_in_eq hm hu hnu]
  hlogd := D_cser (pin_spec hm).2 _ _
  hL := by
    intro n hn
    have h := Iser_coeff (pin_spec hm).2 (sgn ((pin P hm).coeff 0)) (by
      rw [sgn_mul]; exact abs_ne_zero.mpr (coeff0_ne_of_spec (pin_spec hm).1 (Rin_ne_zero hu)))
      (pin_spec hm).1 (Rin_ne_zero hu) n hn
    have h2 := congrArg Complex.re h
    rw [Complex.ofReal_re] at h2
    rw [h2]; rfl

/-- **`c_out`**: degree `d - k`, roots `1/β` inside, `c_out(0) = e^{-x}`, `z c_out'/c_out = -Σ O_n z^n`. -/
def cOut {P : ℤ[X]} (hm : P.Monic) (hu : IsUnit (P.coeff 0)) (hnu : ∀ β ∈ rts P, ‖β‖ ≠ 1) :
    BSeries P (P.natDegree - kIn P) (fun n => -Oout P n) where
  p := qout P hm
  σ := sgn ((qout P hm).coeff 0)
  hpm := (qout_spec hm).2
  hdeg := by
    have hs : BoydAssembly.rts P = Rin P + Rout P := rts_split hnu
    rw [natDegree_of_spec (qout_spec hm).1, Rq, Multiset.card_map, ← card_rts hm, hs,
      Multiset.card_add]
    simp [kIn]
  hroots := by
    rw [roots_of_spec (qout_spec hm).1]; intro z hz
    obtain ⟨β, hβ, rfl⟩ := Multiset.mem_map.mp hz
    rw [norm_inv]; exact inv_lt_one_of_one_lt₀ (Multiset.mem_filter.mp hβ).2
  hσ := sgn_pm _
  h0 := by
    rw [sgn_mul]; exact abs_ne_zero.mpr (coeff0_ne_of_spec (qout_spec hm).1 (Rq_ne_zero hu))
  hc0 := by
    rw [constantCoeff_cser (qout_spec hm).2, sgn_mul, abs_coeff_zero_of_spec (qout_spec hm).1,
      exp_neg_xOut, Rq, Multiset.map_map]
    apply congrArg; apply Multiset.map_congr rfl; intro β _; simp [Function.comp, norm_inv]
  hlogd := D_cser (qout_spec hm).2 _ _
  hL := by
    intro n hn
    have h := Iser_coeff (qout_spec hm).2 (sgn ((qout P hm).coeff 0)) (by
      rw [sgn_mul]; exact abs_ne_zero.mpr (coeff0_ne_of_spec (qout_spec hm).1 (Rq_ne_zero hu)))
      (qout_spec hm).1 (Rq_ne_zero hu) n hn
    have h2 := congrArg Complex.re h
    rw [Complex.ofReal_re] at h2
    rw [h2, Rq, Multiset.map_map, Oout]
    have e : ((Rout P).map ((fun β : ℂ => β ^ n - β⁻¹ ^ n) ∘ fun β => β⁻¹))
        = ((Rout P).map (fun β => -(β ^ n - β⁻¹ ^ n))) := by
      apply Multiset.map_congr rfl; intro β _; simp only [Function.comp, inv_inv]; ring
    rw [e, Multiset.sum_map_neg, Complex.neg_re]

end

end BoydTeam.T4
