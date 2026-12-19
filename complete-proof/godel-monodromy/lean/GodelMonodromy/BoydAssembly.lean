import Mathlib
import GodelMonodromy.BoydF345Chain.Chain
import GodelMonodromy.BoydF345.Logic
import GodelMonodromy.BoydF345.SchurAlgebra3
import GodelMonodromy.BoydF345.SchurAlgebra4
import GodelMonodromy.BoydF345A.Elementary
import GodelMonodromy.BoydF345A.S0Index
import GodelMonodromy.BoydF345A.StripMax
import GodelMonodromy.BoydF345A.CertOutside
import GodelMonodromy.BoydF345A.CertInside
import GodelMonodromy.BoydF345A.SchurAlgebra3
import GodelMonodromy.BoydF345A.Sch5K5
import GodelMonodromy.BoydF345A.Sch5Step4
import GodelMonodromy.BoydEngine.Engine
import GodelMonodromy.BoydEngine.MeanValue
import GodelMonodromy.BoydEngine.Toeplitz

/-!
# Boyd's guess: assembly of the Lean pieces, row by row

AI-written (Lean assembly session, 12 Dec 2026), unrefereed.  New file; it edits nothing and only imports the
existing Boyd modules (BoydF345Chain, BoydF345, BoydF345A, BoydEngine).

**Boyd's guess** (as used in this project): for every monic irreducible non-cyclotomic `P ∈ ℤ[X]` of degree `d`,
with complex roots `β`, some root has `|β|^d ≥ θ^{3/2}`, i.e. `house(P)^d ≥ θ^{3/2}`, where `θ` is the real root of
`x³ = x + 1`.  Here this is `BoydIneq θ P` (root form; the house is the largest `|β|`).  `θ` is a parameter with
`θ^3 = θ + 1`; that cubic has exactly one real root, so this pins `θ` down (`theta_gt_one` proves `θ > 1`).

**Nothing below proves Boyd's guess.**  Each row theorem has the form
"if the named hypotheses `H₁ … Hₙ` hold, then `BoydIneq θ P`", and Lean checks only the logical glue plus
whatever the imported modules prove.  Every hypothesis is an explicit argument or a field of a structure below
(never an `axiom`, never `sorry`).  What they stand for (paper lemma, Arb certificate, program output, cited
theorem) is documented at each definition and in `boyd-cowork/explore/f345_code/LEAN-ASSEMBLY.md`.

Rows:
* `boyd_of_not_unit`   |P(0)| ≥ 2: **fully proved in Lean** (no hypothesis besides `θ³ = θ + 1`).
* `boyd_of_search`     d ≤ 31: Toeplitz pruning soundness proved (`BoydEngine.Toeplitz.search_prune`);
                       hypothesis = what the exact search program outputs (`SearchOutput`) + its start-up check.
* `boyd_of_stage`, `boyd_of_FRow`   k = 2, 3, 4, 5 roots inside (certificate rows): the reduction
                       `house^d < θ^{3/2} ⟹ L < L0`, `x = log M ≤ L(1 - k/d)`, `x > 0`, `|S_m| ≥ m` (Lemma 1),
                       Lemma S0 and the whole region chain are proved; hypotheses = the analytic reduction data
                       (`ReductionData`), `NoUnimodularRoot`, the stage numerics and the per-cell results.
* `boyd_on_proved_rows`  all rows together, given the bundle `RowInputs` (adds the cited rows: Theorem A,
                       k = 1 (Dufresnoy–Pisot), reciprocal P (Theorem T)).
-/

namespace BoydAssembly

open Polynomial BoydF345Chain

noncomputable section

/-! ## 0. Objects -/

/-- The complex roots of `P`, with multiplicity. -/
abbrev rts (P : ℤ[X]) : Multiset ℂ := P.aroots ℂ

/-- **Boyd's inequality** for `P` (root form of `house(P)^d ≥ θ^{3/2}`). -/
def BoydIneq (θ : ℝ) (P : ℤ[X]) : Prop :=
  ∃ β ∈ rts P, θ ^ ((3 : ℝ) / 2) ≤ ‖β‖ ^ P.natDegree

/-- The class of Boyd's guess: monic, irreducible, `P ≠ X` (nonzero constant term), not cyclotomic. -/
structure Admissible (P : ℤ[X]) : Prop where
  monic : P.Monic
  irred : Irreducible P
  coeff0 : P.coeff 0 ≠ 0
  noncyc : ∀ n : ℕ, P ≠ cyclotomic n ℤ

/-- `P` is reciprocal or anti-reciprocal (`P* = ±P`). -/
def Reciprocal (P : ℤ[X]) : Prop := P.reverse = P ∨ P.reverse = -P

/-- `k`: the number of roots strictly inside the unit circle. -/
def kIn (P : ℤ[X]) : ℕ := Multiset.card ((rts P).filter (fun β => ‖β‖ < 1))

/-- `x = log M(P)`: the sum of `log |β|` over the roots outside the unit circle (unit case: `M = ∏_{|β|>1} |β|`). -/
def xOut (P : ℤ[X]) : ℝ := (((rts P).filter (fun β => 1 < ‖β‖)).map (fun β => Real.log ‖β‖)).sum

/-! ## 1. Facts about θ (proved) -/

theorem theta_gt_one {θ : ℝ} (hθ : θ ^ 3 = θ + 1) : 1 < θ := by
  by_contra h
  push Not at h
  have e : θ ^ 3 = θ * θ ^ 2 := by ring
  rcases le_or_gt 0 θ with h0 | h0
  · have h2 : θ ^ 2 ≤ 1 := by nlinarith [mul_nonneg h0 (sub_nonneg.mpr h)]
    have h3 : θ * θ ^ 2 ≤ θ * 1 := mul_le_mul_of_nonneg_left h2 h0
    linarith
  · have hsq : 0 < θ ^ 2 := by nlinarith [mul_pos_of_neg_of_neg h0 h0]
    have hneg : θ * θ ^ 2 < 0 := mul_neg_of_neg_of_pos h0 hsq
    have h1 : θ < -1 := by linarith
    have h2 : 1 < θ ^ 2 := by
      nlinarith [mul_pos_of_neg_of_neg (show θ - 1 < 0 by linarith) (show θ + 1 < 0 by linarith)]
    have h3 : θ * θ ^ 2 < θ * 1 := mul_lt_mul_of_neg_left h2 h0
    linarith

theorem theta_lt_three {θ : ℝ} (hθ : θ ^ 3 = θ + 1) : θ < 3 := by
  have h1 := theta_gt_one hθ
  by_contra h
  push Not at h
  have e : θ ^ 3 = θ * θ ^ 2 := by ring
  have h9 : 9 ≤ θ ^ 2 := by nlinarith
  have : θ * 9 ≤ θ * θ ^ 2 := mul_le_mul_of_nonneg_left h9 (by linarith)
  linarith

theorem rpow32_sq {θ : ℝ} (h0 : 0 ≤ θ) : (θ ^ ((3 : ℝ) / 2)) ^ 2 = θ ^ 3 := by
  rw [← Real.rpow_mul_natCast h0, ← Real.rpow_natCast θ 3]
  norm_num

/-- `θ^{3/2} < 2`. -/
theorem theta32_lt_two {θ : ℝ} (hθ : θ ^ 3 = θ + 1) : θ ^ ((3 : ℝ) / 2) < 2 := by
  have h1 := theta_gt_one hθ
  have h3 := theta_lt_three hθ
  have hsq := rpow32_sq (le_of_lt (lt_trans zero_lt_one h1))
  have hnn : 0 ≤ θ ^ ((3 : ℝ) / 2) := Real.rpow_nonneg (by linarith) _
  nlinarith

/-! ## 2. Roots: degree, product, maximal root (proved) -/

theorem natDegree_pos {P : ℤ[X]} (hP : Admissible P) : 0 < P.natDegree := by
  rcases Nat.eq_zero_or_pos P.natDegree with h | h
  · exfalso
    have h1 : P = 1 := hP.monic.natDegree_eq_zero.mp h
    exact not_irreducible_one (h1 ▸ hP.irred)
  · exact h

theorem card_rts {P : ℤ[X]} (hm : P.Monic) : Multiset.card (rts P) = P.natDegree := by
  have hs : (P.map (algebraMap ℤ ℂ)).Splits := IsAlgClosed.splits _
  rw [rts, aroots_def, ← hs.natDegree_eq_card_roots, hm.natDegree_map]

/-- `|P(0)| = ∏ |β|` (monic `P`, split over `ℂ`). -/
theorem coeff0_norm {P : ℤ[X]} (hm : P.Monic) :
    |(P.coeff 0 : ℝ)| = ((rts P).map (fun β => ‖β‖)).prod := by
  have hs : (P.map (algebraMap ℤ ℂ)).Splits := IsAlgClosed.splits _
  have h := hs.coeff_zero_eq_prod_roots_of_monic (hm.map (algebraMap ℤ ℂ))
  rw [coeff_map] at h
  have h2 := congrArg (fun z : ℂ => ‖z‖) h
  simp only [norm_mul, norm_pow, norm_neg, norm_one, one_pow, one_mul] at h2
  rw [rts, aroots_def, ← Multiset.norm_prod, ← h2]
  simp

theorem prod_le_pow_card' (s : Multiset ℝ) (c : ℝ) (h0 : ∀ x ∈ s, 0 ≤ x) (h : ∀ x ∈ s, x ≤ c) :
    s.prod ≤ c ^ Multiset.card s := by
  induction s using Multiset.induction_on with
  | empty => simp
  | cons a s ih =>
    simp only [Multiset.prod_cons, Multiset.card_cons, pow_succ]
    have ha0 : 0 ≤ a := h0 a (Multiset.mem_cons.mpr (Or.inl rfl))
    have hac : a ≤ c := h a (Multiset.mem_cons.mpr (Or.inl rfl))
    have ih' := ih (fun x hx => h0 x (Multiset.mem_cons_of_mem hx))
      (fun x hx => h x (Multiset.mem_cons_of_mem hx))
    have hp : 0 ≤ s.prod := Multiset.prod_nonneg (fun x hx => h0 x (Multiset.mem_cons_of_mem hx))
    calc a * s.prod ≤ c * c ^ Multiset.card s := mul_le_mul hac ih' hp (le_trans ha0 hac)
      _ = c ^ Multiset.card s * c := mul_comm _ _

theorem exists_max_root {P : ℤ[X]} (hP : Admissible P) :
    ∃ β0 ∈ rts P, ∀ β ∈ rts P, ‖β‖ ≤ ‖β0‖ := by
  have hne : rts P ≠ 0 := by
    intro h
    have h1 := card_rts hP.monic
    rw [h, Multiset.card_zero] at h1
    have := natDegree_pos hP
    omega
  exact Multiset.exists_max_image (fun β => ‖β‖) hne

/-- `|P(0)| ≤ house(P)^d`. -/
theorem coeff0_le_max {P : ℤ[X]} (hP : Admissible P) {β0 : ℂ}
    (hmax : ∀ β ∈ rts P, ‖β‖ ≤ ‖β0‖) : |(P.coeff 0 : ℝ)| ≤ ‖β0‖ ^ P.natDegree := by
  rw [coeff0_norm hP.monic, ← card_rts hP.monic]
  have h0 : ∀ x ∈ (rts P).map (fun β => ‖β‖), 0 ≤ x := by
    intro x hx
    obtain ⟨β, _, rfl⟩ := Multiset.mem_map.mp hx
    exact norm_nonneg _
  have hc : ∀ x ∈ (rts P).map (fun β => ‖β‖), x ≤ ‖β0‖ := by
    intro x hx
    obtain ⟨β, hβ, rfl⟩ := Multiset.mem_map.mp hx
    exact hmax β hβ
  have := prod_le_pow_card' _ ‖β0‖ h0 hc
  rwa [Multiset.card_map] at this

/-! ## 3. Row |P(0)| ≥ 2: fully proved -/

/-- **Row N (non-units), proved in Lean with no hypothesis**: if `P(0) ≠ ±1` then
`house(P)^d ≥ |P(0)| ≥ 2 > θ^{3/2}`. -/
theorem boyd_of_not_unit {θ : ℝ} (hθ : θ ^ 3 = θ + 1) {P : ℤ[X]} (hP : Admissible P)
    (hnu : ¬ IsUnit (P.coeff 0)) : BoydIneq θ P := by
  obtain ⟨β0, hβ0, hmax⟩ := exists_max_root hP
  refine ⟨β0, hβ0, ?_⟩
  have h1 := coeff0_le_max hP hmax
  have hne1 : P.coeff 0 ≠ 1 := fun h => hnu (by rw [h]; exact isUnit_one)
  have hne2 : P.coeff 0 ≠ -1 := fun h => hnu (by rw [h]; exact isUnit_one.neg)
  have hz := hP.coeff0
  have h2z : (2 : ℤ) ≤ |P.coeff 0| := by
    rcases le_or_gt 0 (P.coeff 0) with h | h
    · rw [abs_of_nonneg h]; omega
    · rw [abs_of_neg h]; omega
  have h2 : (2 : ℝ) ≤ |(P.coeff 0 : ℝ)| := by exact_mod_cast h2z
  linarith [theta32_lt_two hθ]

/-! ## 4. The unit reduction: from `¬ Boyd` to a configuration of `Chain.lean` (proved parts) -/

/-- HYPOTHESIS shape `NoUnimodularRoot`: no root of `P` lies on the unit circle.
Discharge (not done here; standard, about 50 lines on the pattern of `He.lean`): if `|β| = 1` then
`β̄ = 1/β` is a root, so `β` is a root of `P*`; `P` irreducible gives `P ∣ P*`, so `P* = ±P` (reciprocal). -/
def NoUnimodularRoot (P : ℤ[X]) : Prop := ∀ β ∈ rts P, ‖β‖ ≠ 1

/-- For a unit, `1 ≤ house(P)`. -/
theorem one_le_max {P : ℤ[X]} (hP : Admissible P) (hunit : IsUnit (P.coeff 0)) {β0 : ℂ}
    (hmax : ∀ β ∈ rts P, ‖β‖ ≤ ‖β0‖) : 1 ≤ ‖β0‖ := by
  have h1 := coeff0_le_max hP hmax
  have habs : |(P.coeff 0 : ℝ)| = 1 := by
    rcases Int.isUnit_iff.mp hunit with h | h <;> rw [h] <;> simp
  rw [habs] at h1
  exact (one_le_pow_iff_of_nonneg (norm_nonneg _) (natDegree_pos hP).ne').mp h1

/-- `x = log M ≤ (d - k) log house(P)`. -/
theorem xOut_le {P : ℤ[X]} (hP : Admissible P) {β0 : ℂ}
    (hmax : ∀ β ∈ rts P, ‖β‖ ≤ ‖β0‖) (h1 : 1 ≤ ‖β0‖) :
    xOut P ≤ ((P.natDegree : ℝ) - kIn P) * Real.log ‖β0‖ := by
  have hlog0 : 0 ≤ Real.log ‖β0‖ := Real.log_nonneg h1
  have hsum : xOut P ≤
      Multiset.card ((rts P).filter (fun β => 1 < ‖β‖)) • Real.log ‖β0‖ := by
    unfold xOut
    have := Multiset.sum_le_card_nsmul
      (((rts P).filter (fun β => 1 < ‖β‖)).map (fun β => Real.log ‖β‖)) (Real.log ‖β0‖) (by
        intro y hy
        obtain ⟨β, hβ, rfl⟩ := Multiset.mem_map.mp hy
        have hβR : β ∈ rts P := Multiset.mem_of_mem_filter hβ
        have hβ1 : 1 < ‖β‖ := (Multiset.mem_filter.mp hβ).2
        exact Real.log_le_log (by linarith) (hmax β hβR))
    simpa using this
  have hcard : Multiset.card ((rts P).filter (fun β => 1 < ‖β‖)) + kIn P ≤ P.natDegree := by
    have hsplit := Multiset.filter_add_not (fun β : ℂ => ‖β‖ < 1) (rts P)
    have hc := congrArg Multiset.card hsplit
    rw [Multiset.card_add, card_rts hP.monic] at hc
    have hle : (rts P).filter (fun β => 1 < ‖β‖) ≤ (rts P).filter (fun β => ¬ ‖β‖ < 1) :=
      Multiset.monotone_filter_right (rts P) (fun b hb => by push Not; exact hb.le)
    have := Multiset.card_le_card hle
    have hk : kIn P = Multiset.card ((rts P).filter (fun β => ‖β‖ < 1)) := rfl
    omega
  rw [nsmul_eq_mul] at hsum
  have hc' : (Multiset.card ((rts P).filter (fun β => 1 < ‖β‖)) : ℝ) ≤ (P.natDegree : ℝ) - kIn P := by
    have : ((Multiset.card ((rts P).filter (fun β => 1 < ‖β‖)) + kIn P : ℕ) : ℝ) ≤ P.natDegree := by
      exact_mod_cast hcard
    push_cast at this
    linarith
  nlinarith

/-- `x = log M > 0` for a unit without unimodular roots (Kronecker-free: the maximal root is `> 1`). -/
theorem xOut_pos {P : ℤ[X]} {β0 : ℂ} (hβ0 : β0 ∈ rts P) (h1 : 1 ≤ ‖β0‖) (hnu : NoUnimodularRoot P) :
    0 < xOut P := by
  have hgt : 1 < ‖β0‖ := lt_of_le_of_ne h1 (Ne.symm (hnu β0 hβ0))
  have hmem : β0 ∈ (rts P).filter (fun β => 1 < ‖β‖) := Multiset.mem_filter.mpr ⟨hβ0, hgt⟩
  have hpos : 0 < Real.log ‖β0‖ := Real.log_pos hgt
  unfold xOut
  have := Multiset.single_le_sum (s := ((rts P).filter (fun β => 1 < ‖β‖)).map (fun β => Real.log ‖β‖))
    (by
      intro y hy
      obtain ⟨β, hβ, rfl⟩ := Multiset.mem_map.mp hy
      exact (Real.log_pos (Multiset.mem_filter.mp hβ).2).le)
    (Real.log ‖β0‖) (Multiset.mem_map_of_mem _ hmem)
  linarith

theorem kIn_le {P : ℤ[X]} (hP : Admissible P) : kIn P ≤ P.natDegree := by
  rw [← card_rts hP.monic]
  exact Multiset.card_le_card (Multiset.filter_le _ _)

/-- HYPOTHESIS bundle `ReductionData P` (paper: BOYD-F.md Lemmas 1-2 and 10.1, BOYD-F345.md (2.1), (2.2), (S0)).
For a unit non-reciprocal `P` with `k` roots inside, write `εP/P* = 1 + Σ a_n z^n` (integer coefficients) and
`z f'/f = Σ S_n z^n`; `m` is the first index with `S_m ≠ 0`; `S_m = I_m + O_m` splits the inside and outside
contributions; `c_in`, `c_out` are the two Schur functions (`γ0 = e^{-x}`, `x = xOut P`), sharing `γ0..γ(m-1)`.
Fields and what discharges them:
* `a, S, ha0, hrec, hz, hne`: the power-series identity of Lemma 1 (formal algebra; `hne` = `m` is defined as the
  first nonzero index, which exists because `P` is not reciprocal).  Used through `BoydF345.Logic.abs_first_nonzero_ge`.
* `I, O, hS`: definitions of the inside/outside sums (algebra).
* `C, γ, γm, γm', Im', hγ.., hI, hI', hO`: Schur's theorem (parameters of a Schur function lie in `[-1,1]`; not in
  Mathlib), the shared parameters (`εP/P* = 1 + O(z^m)`), the index bound `m ≤ min(k, d-k)` (algebra proved in
  `BoydF345A.S0Index.index_lemma`; root count by the argument principle = hypothesis) and the affine formula
  `I_m = C + Sl γm` (`schur_I_formula`, Lean for `m ≤ 4`; `m = 5` only `cert_5` and `jstep_4` in Lean). -/
structure ReductionData (P : ℤ[X]) where
  m : ℕ
  hm1 : 1 ≤ m
  a : ℕ → ℤ
  S : ℕ → ℚ
  ha0 : a 0 = 1
  hrec : ∀ n : ℕ, 1 ≤ n → (n : ℚ) * a n = ∑ j ∈ Finset.Icc 1 n, S j * a (n - j)
  hz : ∀ j : ℕ, 1 ≤ j → j < m → S j = 0
  hne : S m ≠ 0
  I : ℕ → ℝ
  O : ℕ → ℝ
  hS : ((S m : ℚ) : ℝ) = I m + O m
  C : ℝ
  Im' : ℝ
  γ : ℕ → ℝ
  γm : ℝ
  γm' : ℝ
  hγ : ∀ j, |γ j| ≤ 1
  hγm : |γm| ≤ 1
  hγm' : |γm'| ≤ 1
  hI : I m = C + 2 * m * Real.sinh (xOut P) * (∏ j ∈ Finset.Ico 1 m, (1 - γ j ^ 2)) * γm
  hI' : Im' = C + 2 * m * Real.sinh (xOut P) * (∏ j ∈ Finset.Ico 1 m, (1 - γ j ^ 2)) * γm'
  hO : O m = -Im'

/-- The sign `sig = sign S_m`. -/
def sigOf {P : ℤ[X]} (R : ReductionData P) : ℝ := if 0 ≤ ((R.S R.m : ℚ) : ℝ) then 1 else -1

theorem sigOf_spec {P : ℤ[X]} (R : ReductionData P) :
    (sigOf R = 1 ∨ sigOf R = -1) ∧ (R.m : ℝ) ≤ sigOf R * ((R.S R.m : ℚ) : ℝ) := by
  have hq := BoydF345.Logic.abs_first_nonzero_ge R.a R.S R.m R.hm1 R.ha0 R.hrec R.hz R.hne
  have hr : (R.m : ℝ) ≤ |((R.S R.m : ℚ) : ℝ)| := by
    have : ((R.m : ℚ) : ℝ) ≤ ((|R.S R.m| : ℚ) : ℝ) := by exact_mod_cast hq
    simpa [Rat.cast_abs] using this
  unfold sigOf
  split_ifs with h
  · exact ⟨Or.inl rfl, by rw [one_mul]; rwa [abs_of_nonneg h] at hr⟩
  · push Not at h
    exact ⟨Or.inr rfl, by rw [neg_one_mul]; rwa [abs_of_neg h] at hr⟩

/-- Lemma S0 for `P`, from the Schur data (proved by `BoydF345A.S0Index.lemma_S0`). -/
theorem S0_of_data {P : ℤ[X]} (R : ReductionData P) (hx : 0 ≤ xOut P) :
    |((R.S R.m : ℚ) : ℝ)| ≤ 4 * R.m * Real.sinh (xOut P) := by
  have hS : ((R.S R.m : ℚ) : ℝ) = R.I R.m - R.Im' := by rw [R.hS, R.hO]; ring
  exact (BoydF345A.S0Index.lemma_S0 R.m (xOut P) R.C (R.I R.m) R.Im' R.γm R.γm' _ R.γ hx R.hγ R.hγm
    R.hγm' R.hI R.hI' hS).2

/-! ## 5. Certificate rows: one stage of `pipe.py region` -/

/-- One stage of the region check (a certificate file and its grid): degrees with `1/d ∈ [slo, shi]`,
`k` roots inside, constant `L0`, rational `p2 > θ`, cell bounds `Bfun i j`, sinh upper bounds `sh i j`. -/
structure Stage where
  k : ℕ
  slo : ℝ
  shi : ℝ
  ns : ℕ
  nx : ℕ
  L0 : ℝ
  p2 : ℝ
  Bfun : ℕ → ℕ → ℝ
  sh : ℕ → ℕ → ℝ

/-- HYPOTHESIS bundle `StageNumerics` (checked by `pipe.py`/`fverify.check_constants`, Arb/exact rationals):
grid sizes positive, `L0 ≥ 0`, `p2 ≥ 1`, `p2³ - p2 - 1 > 0` (exact), `exp(2 L0) > p2³` (Arb), and
`sinh(x2) ≤ sh` on every cell (`BoydF345A.Elementary.sinh_le_up` + `BoydF345Chain.round_up_gt` prove the
method; the per-cell numbers are evaluated by the code). -/
structure StageNumerics (st : Stage) : Prop where
  hns : 0 < st.ns
  hnx : 0 < st.nx
  hL0 : 0 ≤ st.L0
  hp2 : 1 ≤ st.p2
  hp2c : st.p2 ^ 3 - st.p2 - 1 > 0
  hexp : Real.exp (2 * st.L0) > st.p2 ^ 3
  hshv : ∀ i j, Real.sinh ((xCell (xTop st.L0 st.k (sCell st.slo st.shi st.ns i).1) st.nx j).2) ≤ st.sh i j

/-- HYPOTHESIS shape `CellsValid` (per configuration, for the cell containing it):
(a) `sig O_m ≤ Bfun i j`: the certificate lemma (`CertBound`: maximum principle, proved in strip form in
`CertOutside`/`CertInside`, plus `|Res(P, Φ_q)| ≥ 1` and the Arb checks (C0)-(C2)) or the trivial bound, combined
by `BoydF345Chain.cellB_sound`;
(b) the cell was accepted in one of the modes of `BoydF345Chain.Mode` (skip / direct with a valid remainder /
branch-and-bound `schur_rig3.prove_box`, whose engine is sound by `BoydEngine.engine_sound` given `EncSound`). -/
def CellsValid (st : Stage) (d x : ℝ) (m : ℕ) (sig Sm Im Om : ℝ) : Prop :=
  ∀ i j, i < st.ns → j < st.nx →
    (sCell st.slo st.shi st.ns i).1 ≤ 1 / d → 1 / d ≤ (sCell st.slo st.shi st.ns i).2 →
    (xCell (xTop st.L0 st.k (sCell st.slo st.shi st.ns i).1) st.nx j).1 ≤ x →
    x ≤ (xCell (xTop st.L0 st.k (sCell st.slo st.shi st.ns i).1) st.nx j).2 →
    sig * Om ≤ st.Bfun i j ∧ Mode m x (st.sh i j) (st.Bfun i j) Sm Im sig

/-- **One stage of a certificate row (k = 2..5).**  A unit, non-reciprocal `P` with `k = st.k` roots inside and
`1/d` in the stage satisfies Boyd, given the hypotheses `NoUnimodularRoot`, `ReductionData`, `StageNumerics` and
`CellsValid`.  Proved glue: `¬Boyd ⟹ house^d < θ^{3/2} ⟹ L := d log house < L0` (`theta_lt`, `L0_gt`, `logG_lt`),
`0 < x = log M ≤ L (1 - k/d)`, `m ≤ sig S_m` (`abs_first_nonzero_ge`), Lemma S0 (`lemma_S0`), then
`BoydF345Chain.chain` gives `False`. -/
theorem boyd_of_stage {θ : ℝ} (hθ : θ ^ 3 = θ + 1) {P : ℤ[X]} (hP : Admissible P)
    (hunit : IsUnit (P.coeff 0)) (hnu : NoUnimodularRoot P) (R : ReductionData P)
    (st : Stage) (hnum : StageNumerics st) (hk : st.k = kIn P)
    (hlo : st.slo ≤ 1 / (P.natDegree : ℝ)) (hhi : 1 / (P.natDegree : ℝ) ≤ st.shi)
    (hcells : ¬ BoydIneq θ P →
      CellsValid st P.natDegree (xOut P) R.m (sigOf R) ((R.S R.m : ℚ) : ℝ) (R.I R.m) (R.O R.m)) :
    BoydIneq θ P := by
  by_contra hB
  have hcv := hcells hB
  obtain ⟨β0, hβ0, hmax⟩ := exists_max_root hP
  have hdpos := natDegree_pos hP
  have hd : (0 : ℝ) < P.natDegree := by exact_mod_cast hdpos
  have hG : ‖β0‖ ^ P.natDegree < θ ^ ((3 : ℝ) / 2) := by
    by_contra h
    push Not at h
    exact hB ⟨β0, hβ0, h⟩
  have h1 := one_le_max hP hunit hmax
  have hθ1 := theta_gt_one hθ
  have hθp := BoydF345Chain.theta_lt hθ hθ1.le hnum.hp2 hnum.hp2c
  have hL0 := BoydF345Chain.L0_gt (by linarith) hθp hnum.hexp
  have hGpos : 0 < ‖β0‖ ^ P.natDegree := pow_pos (by linarith) _
  have hlogG := BoydF345Chain.logG_lt (by linarith) hGpos hG hL0
  rw [Real.log_pow] at hlogG
  have hx0 := xOut_pos hβ0 h1 hnu
  have hxle := xOut_le hP hmax h1
  have hkR : ((st.k : ℕ) : ℝ) = (kIn P : ℝ) := by rw [hk]
  have hxL : xOut P ≤ ((P.natDegree : ℝ) * Real.log ‖β0‖) * (1 - (st.k : ℝ) * (1 / (P.natDegree : ℝ))) := by
    have e : ((P.natDegree : ℝ) * Real.log ‖β0‖) * (1 - (st.k : ℝ) * (1 / (P.natDegree : ℝ)))
        = ((P.natDegree : ℝ) - kIn P) * Real.log ‖β0‖ := by
      rw [hkR]; field_simp
    rw [e]; exact hxle
  have hk1 : (st.k : ℝ) * (1 / (P.natDegree : ℝ)) ≤ 1 := by
    rw [hkR, mul_one_div, div_le_one hd]
    exact_mod_cast kIn_le hP
  obtain ⟨hsig, hSm⟩ := sigOf_spec R
  let c : Config :=
    { d := P.natDegree
      k := st.k
      m := R.m
      x := xOut P
      L := (P.natDegree : ℝ) * Real.log ‖β0‖
      sig := sigOf R
      Sm := ((R.S R.m : ℚ) : ℝ)
      I := R.I
      O := R.O
      hd := hd
      hk := Nat.cast_nonneg _
      hm1 := R.hm1
      hsig := hsig
      hS := R.hS
      hSm := hSm
      hx0 := hx0
      hxL := hxL
      hS0 := S0_of_data R hx0.le }
  exact chain c hnum.hns hnum.hnx hnum.hL0 hlogG hlo hhi hk1 st.Bfun st.sh hnum.hshv
    (fun i j hi hj a b c' d' => (hcv i j hi hj a b c' d').1)
    (fun i j hi hj a b c' d' => (hcv i j hi hj a b c' d').2)

/-- HYPOTHESIS bundle for a certificate row `k`, degrees `d ≥ dmin` (the list of certificate files of that row):
* `numerics`: each stage passes `StageNumerics` and is for `k`;
* `cover`: the stages cover every `d ≥ dmin` (a finite list of ranges plus a tail stage with `slo = 0`);
* `cells`: `CellsValid` for every stage and every such `P` (Arb certificates + certificate lemma + region check;
  "PROOF OK" lines of `region.log` / `FINAL-CHECKS.md`). -/
structure FRowInputs (θ : ℝ) (k dmin : ℕ) where
  stages : List Stage
  numerics : ∀ st ∈ stages, StageNumerics st ∧ st.k = k
  cover : ∀ d : ℕ, dmin ≤ d → ∃ st ∈ stages, st.slo ≤ 1 / (d : ℝ) ∧ 1 / (d : ℝ) ≤ st.shi
  cells : ∀ st ∈ stages, ∀ P : ℤ[X], Admissible P → IsUnit (P.coeff 0) → ¬ Reciprocal P → kIn P = k →
    st.slo ≤ 1 / (P.natDegree : ℝ) → 1 / (P.natDegree : ℝ) ≤ st.shi → ∀ R : ReductionData P,
    ¬ BoydIneq θ P →
    CellsValid st P.natDegree (xOut P) R.m (sigOf R) ((R.S R.m : ℚ) : ℝ) (R.I R.m) (R.O R.m)

/-- HYPOTHESIS `ReductionInput`: every unit non-reciprocal admissible `P` has its `ReductionData` (paper). -/
def ReductionInput : Prop :=
  ∀ P : ℤ[X], Admissible P → IsUnit (P.coeff 0) → ¬ Reciprocal P → Nonempty (ReductionData P)

/-- HYPOTHESIS `NoUnimodularInput`: a non-reciprocal admissible `P` has no root of modulus 1 (standard). -/
def NoUnimodularInput : Prop := ∀ P : ℤ[X], Admissible P → ¬ Reciprocal P → NoUnimodularRoot P

/-- **Certificate row `k`, `d ≥ dmin`.** -/
theorem boyd_of_FRow {θ : ℝ} (hθ : θ ^ 3 = θ + 1) {k dmin : ℕ} (F : FRowInputs θ k dmin)
    (Hred : ReductionInput) (Hnu : NoUnimodularInput) {P : ℤ[X]} (hP : Admissible P)
    (hunit : IsUnit (P.coeff 0)) (hnr : ¬ Reciprocal P) (hk : kIn P = k) (hd : dmin ≤ P.natDegree) :
    BoydIneq θ P := by
  obtain ⟨st, hst, hlo, hhi⟩ := F.cover _ hd
  obtain ⟨hnum, hstk⟩ := F.numerics st hst
  obtain ⟨R⟩ := Hred P hP hunit hnr
  exact boyd_of_stage hθ hP hunit (Hnu P hP hnr) R st hnum (hstk.trans hk.symm) hlo hhi
    (F.cells st hst P hP hunit hnr hk hlo hhi R)

/-! ## 6. The exact search (d ≤ 31) -/

open BoydEngine.Toeplitz in
/-- `c_k = ρ^k Re p_k`, `p_k = Σ β^k` the power sums of the roots (indexed by `toEnumFinset`, see `pc_eq`). -/
def pc (ρ : ℝ) (R : Multiset ℂ) (k : ℕ) : ℝ := ρ ^ k * (∑ r ∈ R.toEnumFinset, r.1 ^ k).re

theorem pc_eq (ρ : ℝ) (R : Multiset ℂ) (k : ℕ) : pc ρ R k = ρ ^ k * ((R.map (fun z => z ^ k)).sum).re := by
  unfold pc
  congr 2
  rw [Finset.sum_eq_multiset_sum]
  conv_rhs => rw [← Multiset.map_toEnumFinset_fst R]
  rw [Multiset.map_map]
  rfl

open BoydEngine.Toeplitz in
/-- The pruning inequalities of `rigor_search.js` for the power sums of a root multiset `R`: for every real
vector `U` and every `m`, `Q_U = Σ U_i U_j c_{|i-j|} ≥ 0` and `|Δ| ≤ Q_U`, `Δ = Σ U_i U_j c_{|m-i-j|}`. -/
def PrunePass (ρ : ℝ) (R : Multiset ℂ) : Prop :=
  ∀ (m : ℕ) (U : Fin m → ℝ), 0 ≤ TF (pc ρ R) U U ∧
    |∑ i : Fin m, ∑ j : Fin m, U i * U j * pc ρ R (nd m (i + j))| ≤ TF (pc ρ R) U U

/-- HYPOTHESIS `SearchOutput θ d ρ` (the exact search, BOYD-SEARCH-RIGOR.md, `rigor_search.js`,
`rigor_certify.py`, SEARCH-LOG.md): every admissible `P` of degree `d` whose power sums pass the pruning
inequalities is enumerated (Newton's identities, the reductions `a₁ ≥ 0`, `a_d = ±1`, integer scaling: code) and
every enumerated survivor satisfies Boyd (exact / Arb classification certificates). -/
def SearchOutput (θ : ℝ) (d : ℕ) (ρ : ℝ) : Prop :=
  ∀ P : ℤ[X], Admissible P → P.natDegree = d → PrunePass ρ (rts P) → BoydIneq θ P

/-- **Row d ≤ 31 (search).**  Proved glue: `¬Boyd ⟹ |β|^{2d} ≤ θ³` for every root, then the start-up check on
`ρ` (`rho_ok`) and the Toeplitz/Cauchy–Schwarz lemma (`search_prune`) give `PrunePass`, contradicting the search
output.  Hypotheses: the start-up check (exact BigInt inequalities `hy1`, `hyc`) and `SearchOutput`. -/
theorem boyd_of_search {θ : ℝ} (hθ : θ ^ 3 = θ + 1) {P : ℤ[X]} (hP : Admissible P) (ρ : ℝ) (hρ : 0 < ρ)
    (hy1 : 1 ≤ (1 / ρ) ^ (2 * P.natDegree) - 1)
    (hyc : 0 ≤ ((1 / ρ) ^ (2 * P.natDegree) - 1) ^ 3 - ((1 / ρ) ^ (2 * P.natDegree) - 1) - 1)
    (hsearch : SearchOutput θ P.natDegree ρ) : BoydIneq θ P := by
  by_contra hB
  apply hB
  apply hsearch P hP rfl
  have hθ1 := theta_gt_one hθ
  have hz : ∀ r ∈ (rts P).toEnumFinset, ‖r.1‖ ^ (2 * P.natDegree) ≤ θ ^ 3 := by
    intro r hr
    have hr1 : r.1 ∈ rts P := Multiset.mem_of_mem_toEnumFinset hr
    have hlt : ‖r.1‖ ^ P.natDegree < θ ^ ((3 : ℝ) / 2) := by
      by_contra h
      push Not at h
      exact hB ⟨r.1, hr1, h⟩
    rw [pow_mul', ← rpow32_sq (by linarith : (0 : ℝ) ≤ θ)]
    exact pow_le_pow_left₀ (pow_nonneg (norm_nonneg _) _) hlt.le 2
  intro m U
  exact BoydEngine.Toeplitz.search_prune (rts P).toEnumFinset (fun r => r.1) θ ρ P.natDegree
    (natDegree_pos hP) hρ hθ1.le hθ hy1 hyc hz U

/-! ## 7. All proved rows together -/

/-- The rows claimed proved by the project (as of 12 Dec 2026), with `k = kIn P`, `d = natDegree P`. -/
def ProvedRow (P : ℤ[X]) : Prop :=
  Reciprocal P ∨ ¬ IsUnit (P.coeff 0) ∨ P.natDegree ≤ 31 ∨ P.natDegree ≤ 3 * kIn P ∨ kIn P = 1 ∨
    kIn P = 2 ∨ kIn P = 3 ∨ (kIn P = 4 ∧ 44 ≤ P.natDegree) ∨ (kIn P = 5 ∧ 75 ≤ P.natDegree)

/-- All hypotheses of all rows, each named.  Cited/paper rows enter as plain implications. -/
structure RowInputs (θ : ℝ) where
  /-- Theorem T (BOYD-RECIP3.md; paper, AI-refereed; cites Haliste 1989 and R4): reciprocal `P`. -/
  thmT : ∀ P : ℤ[X], Admissible P → Reciprocal P → BoydIneq θ P
  /-- Theorem A (BOYD-REDUCTION.md, BOYD-WEDGE.md R5; cites Smyth 1971 / Dixon–Dubickas): `k ≥ d/3`. -/
  thmA : ∀ P : ℤ[X], Admissible P → ¬ Reciprocal P → IsUnit (P.coeff 0) → P.natDegree ≤ 3 * kIn P →
    BoydIneq θ P
  /-- k = 1 (BOYD-REDUCTION.md Thm 2; cites Dufresnoy–Pisot). -/
  k1 : ∀ P : ℤ[X], Admissible P → ¬ Reciprocal P → IsUnit (P.coeff 0) → kIn P = 1 → BoydIneq θ P
  /-- The exact search, every `d ≤ 31`, with its start-up check on `ρ`. -/
  search : ∀ d : ℕ, 1 ≤ d → d ≤ 31 → ∃ ρ : ℝ, 0 < ρ ∧ 1 ≤ (1 / ρ) ^ (2 * d) - 1 ∧
    0 ≤ ((1 / ρ) ^ (2 * d) - 1) ^ 3 - ((1 / ρ) ^ (2 * d) - 1) - 1 ∧ SearchOutput θ d ρ
  /-- Shared analytic inputs of the certificate rows. -/
  red : ReductionInput
  nounim : NoUnimodularInput
  /-- Certificate rows (BOYD-F.md 10.1 for k = 2; BOYD-F345.md, FINAL-CHECKS.md for k = 3, 4, 5; k = 4 at
  d = 44, 45 also uses the unrefereed confinement lemma fc_NOTE.md inside its certificate lemma). -/
  F2 : FRowInputs θ 2 22
  F3 : FRowInputs θ 3 31
  F4 : FRowInputs θ 4 44
  F5 : FRowInputs θ 5 75

/-- **All proved rows.**  For admissible `P` in a proved row, Boyd's inequality holds, given `RowInputs`. -/
theorem boyd_on_proved_rows {θ : ℝ} (hθ : θ ^ 3 = θ + 1) (H : RowInputs θ) {P : ℤ[X]}
    (hP : Admissible P) (hrow : ProvedRow P) : BoydIneq θ P := by
  by_cases hrec : Reciprocal P
  · exact H.thmT P hP hrec
  by_cases hu : IsUnit (P.coeff 0)
  swap
  · exact boyd_of_not_unit hθ hP hu
  by_cases hd31 : P.natDegree ≤ 31
  · obtain ⟨ρ, hρ, hy1, hyc, hs⟩ := H.search P.natDegree (natDegree_pos hP) hd31
    exact boyd_of_search hθ hP ρ hρ hy1 hyc hs
  push Not at hd31
  rcases hrow with h | h | h | h | h | h | h | h | h
  · exact absurd h hrec
  · exact absurd hu h
  · omega
  · exact H.thmA P hP hrec hu h
  · exact H.k1 P hP hrec hu h
  · exact boyd_of_FRow hθ H.F2 H.red H.nounim hP hu hrec h (by omega)
  · exact boyd_of_FRow hθ H.F3 H.red H.nounim hP hu hrec h (by omega)
  · exact boyd_of_FRow hθ H.F4 H.red H.nounim hP hu hrec h.1 h.2
  · exact boyd_of_FRow hθ H.F5 H.red H.nounim hP hu hrec h.1 h.2

end

end BoydAssembly

/-! ## Axiom check: the assembly and every imported Boyd theorem it relies on -/

#print axioms BoydAssembly.boyd_of_not_unit
#print axioms BoydAssembly.boyd_of_search
#print axioms BoydAssembly.boyd_of_stage
#print axioms BoydAssembly.boyd_of_FRow
#print axioms BoydAssembly.boyd_on_proved_rows
#print axioms BoydF345Chain.chain
#print axioms BoydF345Chain.cellB_sound
#print axioms BoydF345Chain.group_sound
#print axioms BoydF345Chain.m2_minus_rem
#print axioms BoydF345.Logic.abs_first_nonzero_ge
#print axioms BoydF345.Logic.cap_rule
#print axioms BoydF345.Logic.m2_closed_forms
#print axioms BoydF345.SchurAlgebra3.schur_I_formula
#print axioms BoydF345.SchurAlgebra4.schur_I_formula
#print axioms BoydF345A.SchurAlgebra3.schur_I_formula
#print axioms BoydF345A.SchurAlgebra5.cert_5
#print axioms BoydF345A.SchurAlgebra5.jstep_4
#print axioms BoydF345A.Elementary.tanh_le_self
#print axioms BoydF345A.Elementary.sinh_le_up
#print axioms BoydF345A.Elementary.sinh_div_le_up
#print axioms BoydF345A.S0Index.lemma_S0
#print axioms BoydF345A.S0Index.index_lemma
#print axioms BoydF345A.StripMax.strip_bound
#print axioms BoydF345A.CertOutside.outside_max
#print axioms BoydF345A.CertInside.inside_max
#print axioms BoydF345A.CertInside.cert_sum
#print axioms BoydEngine.engine_sound
#print axioms BoydEngine.adaptive_sound
#print axioms BoydEngine.MeanValue.mean_value_up
#print axioms BoydEngine.Toeplitz.search_prune
