import Mathlib
import GodelMonodromy.BoydAssembly

/-!
# T9: the reciprocal row, from Theorem T (BOYD-RECIP3.md) and its cited inputs

AI-only (Lean team member T9, 12 Dec 2026), unrefereed.  New file; edits nothing.

Notation: `P` monic irreducible reciprocal, not cyclotomic, degree `d`; `s` = share of roots off the
unit circle; `c = d · log house(P)`; `θ` the real root of `x³ = x + 1`; Boyd's bound is `c ≥ (3/2) log θ`.

Three layers, each a proved implication:
1. `thmT_input`: **Theorem T** (the inequality in `s, c`, hypothesis `TheoremT`) plus Kronecker's theorem
   in the form `KroneckerOff` (some root is off the circle) ⟹ Boyd's inequality for every reciprocal `P`
   (this is exactly the type of `BoydAssembly.RowInputs.thmT`).  The numerical part (at `c = 0.423`,
   above `(3/2) log θ = 0.42180`, the inequality of Theorem T fails, margin `1.1·10⁻³`) is proved in
   Lean with `Real.cos_bound`, `Real.exp_bound` and `π > 3.141592`.
2. `theoremT_of_cut`: the **capacity bookkeeping** of BOYD-RECIP3 §4.3–4.4 (structures `CutData`,
   `CutDataOne`: real numbers standing for capacities, gap measures, gap counts and the harmonic measure
   of the needles, with the inequalities R4, Haliste, (b), (c) and the counts as fields) ⟹ Theorem T.
   The concavity step is done with the identity `cos u cos v ≤ cos²((u+v)/2)`.
3. Precise statements of the cited theorems (`HalisteStatement`, `RobinsonStatement`), with logarithmic
   capacity defined as the transfinite diameter (`tdCap`).  **Not proved, and not connected to layer 2**:
   instantiating them for the cut sets of `P` needs the conformal identity `γᵢ = γ_D + 2 log cap Sᵢ`
   (BOYD-RECIP3 §4.2), Lemma S, Carleman's principle and the one-needle formulas — potential theory not
   in Mathlib.  Those steps are the fields of `CutData`.
-/

namespace BoydTeam.T9

open Polynomial BoydAssembly Real

noncomputable section

/-! ## 1. Numerics: Theorem T's inequality fails below `c = 0.423` -/

open Real

/-- `cos x ≤ 1 - x²/2 + (5/96) x⁴` for `|x| ≤ 1`. -/
theorem cos_le_poly {x : ℝ} (hx : |x| ≤ 1) : cos x ≤ 1 - x ^ 2 / 2 + x ^ 4 * (5 / 96) := by
  have h := Real.cos_bound hx
  have h4 : |x| ^ 4 = x ^ 4 := by rw [pow_abs]; exact abs_of_nonneg (by positivity)
  rw [h4] at h
  linarith [le_abs_self (cos x - (1 - x ^ 2 / 2))]

/-- `exp (-y) ≥ 1 - y + y²/2 - y³/6 - (5/96) y⁴` for `0 ≤ y ≤ 1`. -/
theorem exp_neg_ge {y : ℝ} (h0 : 0 ≤ y) (h1 : y ≤ 1) :
    1 - y + y ^ 2 / 2 - y ^ 3 / 6 - y ^ 4 * (5 / 96) ≤ exp (-y) := by
  have hy : |(-y)| ≤ 1 := by rw [abs_neg, abs_of_nonneg h0]; exact h1
  have h := Real.exp_bound hy (n := 4) (by norm_num)
  have h4 : |(-y)| ^ 4 = y ^ 4 := by rw [abs_neg, abs_of_nonneg h0]
  rw [h4] at h
  simp [Finset.sum_range_succ, Nat.factorial] at h
  have := neg_abs_le (exp (-y) - (1 + -y + y ^ 2 / 2 + -y ^ 3 / 6))
  norm_num at h
  nlinarith [abs_le.mp h]

/-- **Exclusion lemma for Theorem T, s < 1.** For `0 ≤ s ≤ 1` and `0 ≤ c ≤ 0.423`:
`3sc < π` and `cos((π - 3sc)/4) < exp(-(5/8) s (2 - s) c²)`. -/
theorem tineq_lt {s c : ℝ} (hs0 : 0 ≤ s) (hs1 : s ≤ 1) (hc0 : 0 ≤ c) (hc : c ≤ 0.423) :
    3 * s * c < π ∧ cos ((π - 3 * s * c) / 4) < exp (-(5 / 8) * s * (2 - s) * c ^ 2) := by
  have hpi1 := Real.pi_gt_d6
  have hpi2 := Real.pi_lt_d6
  have hsc : s * c ≤ 0.423 := by nlinarith
  have hsc0 : 0 ≤ s * c := mul_nonneg hs0 hc0
  refine ⟨by nlinarith, ?_⟩
  set x0 : ℝ := (3.141592 - 3 * 0.423) / 4 with hx0
  have hcos : cos ((π - 3 * s * c) / 4) ≤ cos x0 := by
    apply Real.cos_le_cos_of_nonneg_of_le_pi (by norm_num [hx0]) (by linarith) (by rw [hx0]; nlinarith)
  have hcx0 : cos x0 ≤ 0.8930 := by
    have h := cos_le_poly (x := x0) (by rw [hx0, abs_of_nonneg (by norm_num)]; norm_num)
    rw [hx0] at h ⊢; norm_num at h ⊢; linarith
  set y0 : ℝ := 5 / 8 * 0.423 ^ 2 with hy0
  have hexp : exp (-y0) ≤ exp (-(5 / 8) * s * (2 - s) * c ^ 2) := by
    apply Real.exp_le_exp.mpr
    have h1 : s * (2 - s) ≤ 1 := by nlinarith
    have h2 : c ^ 2 ≤ 0.423 ^ 2 := by gcongr
    have h3 : 0 ≤ s * (2 - s) := by nlinarith
    rw [hy0]; nlinarith [mul_le_mul h1 h2 (sq_nonneg c) (by norm_num)]
  have hey0 : 0.8941 ≤ exp (-y0) := by
    have h := exp_neg_ge (y := y0) (by rw [hy0]; norm_num) (by rw [hy0]; norm_num)
    rw [hy0] at h ⊢; norm_num at h ⊢; linarith
  linarith

/-- **Exclusion lemma for Theorem T, s = 1.** For `0 ≤ c ≤ 0.423`:
`3c < π` and `cos((π - 3c)/2) < exp(-(5/4) c²)`. -/
theorem tineq1_lt {c : ℝ} (hc0 : 0 ≤ c) (hc : c ≤ 0.423) :
    3 * c < π ∧ cos ((π - 3 * c) / 2) < exp (-(5 / 4) * c ^ 2) := by
  have hpi1 := Real.pi_gt_d6
  have hpi2 := Real.pi_lt_d6
  refine ⟨by nlinarith, ?_⟩
  set x0 : ℝ := (3.141592 - 3 * 0.423) / 2 with hx0
  have hcos : cos ((π - 3 * c) / 2) ≤ cos x0 := by
    apply Real.cos_le_cos_of_nonneg_of_le_pi (by norm_num [hx0]) (by linarith) (by rw [hx0]; nlinarith)
  have hcx0 : cos x0 ≤ 0.61 := by
    have h := cos_le_poly (x := x0) (by rw [hx0, abs_of_nonneg (by norm_num)]; norm_num)
    rw [hx0] at h ⊢; norm_num at h ⊢; linarith
  have hexp : 0.77 ≤ exp (-(5 / 4) * c ^ 2) := by
    have h := Real.add_one_le_exp (-(5 / 4) * c ^ 2)
    have h2 : c ^ 2 ≤ 0.423 ^ 2 := by gcongr
    nlinarith
  linarith

/-- `log θ < 0.282` for the real root `θ` of `x³ = x + 1`. -/
theorem log_theta_lt {θ : ℝ} (hθ : θ ^ 3 = θ + 1) (h1 : 1 < θ) : Real.log θ < 0.282 := by
  have hθ2 : θ < 1.3248 := by
    by_contra h; push Not at h
    nlinarith [mul_nonneg (sub_nonneg.mpr h) (by nlinarith : (0:ℝ) ≤ θ ^ 2 + 1.3248 * θ + 1.3248 ^ 2 - 1)]
  rw [Real.log_lt_iff_lt_exp (by linarith)]
  have h := Real.sum_le_exp_of_nonneg (x := 0.282) (by norm_num) 4
  simp [Finset.sum_range_succ, Nat.factorial] at h
  norm_num at h
  linarith

/-! ## 2. Theorem T and the row -/

/-- Number of roots of `P` off the unit circle (with multiplicity). -/
def offCount (P : ℤ[X]) : ℕ := Multiset.card ((rts P).filter (fun β => ‖β‖ ≠ 1))

/-- `s`: the share of roots off the unit circle. -/
def sShare (P : ℤ[X]) : ℝ := (offCount P : ℝ) / P.natDegree

/-- The inequality of Theorem T for share `s` and `c = d log house`:
for `s < 1`: `3sc ≥ π` or `cos((π - 3sc)/4) ≥ exp(-(5/8) s (2-s) c²)`;
for `s = 1`: `3c ≥ π` or `cos((π - 3c)/2) ≥ exp(-(5/4) c²)`. -/
def TIneq (s c : ℝ) : Prop :=
  (s < 1 → π ≤ 3 * s * c ∨ exp (-(5 / 8) * s * (2 - s) * c ^ 2) ≤ cos ((π - 3 * s * c) / 4)) ∧
  (s = 1 → π ≤ 3 * c ∨ exp (-(5 / 4) * c ^ 2) ≤ cos ((π - 3 * c) / 2))

/-- **HYPOTHESIS `TheoremT`** (BOYD-RECIP3.md §4.4, Theorem T; AI-refereed once, BOYD-REFEREE-RECIP3.md).
For every admissible reciprocal `P` with at least one root off the unit circle, and every root `β0` of
maximal modulus, the pair `s = sShare P`, `c = d log |β0|` satisfies `TIneq s c`.
It rests on Robinson's theorem, Dimitrov's proposition, Haliste's theorem (cited) and on Lemma S,
Carleman's principle and the needle formulas (paper); see `CutData` for the reduction proved here. -/
def TheoremT : Prop :=
  ∀ P : ℤ[X], Admissible P → Reciprocal P → 0 < sShare P → ∀ β0 ∈ rts P,
    (∀ β ∈ rts P, ‖β‖ ≤ ‖β0‖) → TIneq (sShare P) (P.natDegree * Real.log ‖β0‖)

/-- **HYPOTHESIS `KroneckerOff`** (Kronecker 1857): an admissible (in particular non-cyclotomic) `P` has a
root off the unit circle. -/
def KroneckerOff : Prop := ∀ P : ℤ[X], Admissible P → ∃ β ∈ rts P, ‖β‖ ≠ 1

theorem sShare_pos {P : ℤ[X]} (hP : Admissible P) (hK : ∃ β ∈ rts P, ‖β‖ ≠ 1) : 0 < sShare P := by
  obtain ⟨β, hβ, h1⟩ := hK
  have hmem : β ∈ (rts P).filter (fun β => ‖β‖ ≠ 1) := Multiset.mem_filter.mpr ⟨hβ, h1⟩
  have hc : 0 < offCount P := Multiset.card_pos_iff_exists_mem.mpr ⟨β, hmem⟩
  have hd : (0 : ℝ) < P.natDegree := by exact_mod_cast natDegree_pos hP
  unfold sShare
  exact div_pos (by exact_mod_cast hc) hd

theorem sShare_le_one {P : ℤ[X]} (hP : Admissible P) : sShare P ≤ 1 := by
  have hd : (0 : ℝ) < P.natDegree := by exact_mod_cast natDegree_pos hP
  have hc : offCount P ≤ P.natDegree := by
    rw [← card_rts hP.monic]; exact Multiset.card_le_card (Multiset.filter_le _ _)
  unfold sShare
  rw [div_le_one hd]
  exact_mod_cast hc

/-- **Reciprocal row.**  Given Theorem T and Kronecker, every admissible reciprocal `P` satisfies Boyd's
inequality.  Has exactly the type of `BoydAssembly.RowInputs.thmT`. -/
theorem thmT_input {θ : ℝ} (hθ : θ ^ 3 = θ + 1) (HT : TheoremT) (HK : KroneckerOff) :
    ∀ P : ℤ[X], Admissible P → Reciprocal P → BoydIneq θ P := by
  intro P hP hrec
  by_cases hu : IsUnit (P.coeff 0)
  swap
  · exact boyd_of_not_unit hθ hP hu
  obtain ⟨β0, hβ0, hmax⟩ := exists_max_root hP
  by_contra hB
  have hθ1 : 1 < θ := theta_gt_one hθ
  have hR1 := one_le_max hP hu hmax
  have hlt : ‖β0‖ ^ P.natDegree < θ ^ ((3 : ℝ) / 2) := by
    by_contra h; push Not at h; exact hB ⟨β0, hβ0, h⟩
  have hc0 : 0 ≤ (P.natDegree : ℝ) * Real.log ‖β0‖ :=
    mul_nonneg (Nat.cast_nonneg _) (Real.log_nonneg hR1)
  have hc : (P.natDegree : ℝ) * Real.log ‖β0‖ ≤ 0.423 := by
    have h1 := Real.log_lt_log (pow_pos (by linarith) _) hlt
    rw [Real.log_pow, Real.log_rpow (by linarith)] at h1
    have h2 := log_theta_lt hθ hθ1
    linarith
  have hs0 := sShare_pos hP (HK P hP)
  have hs1 := sShare_le_one hP
  obtain ⟨hlt1, hone⟩ := HT P hP hrec hs0 β0 hβ0 hmax
  rcases lt_or_eq_of_le hs1 with h | h
  · obtain ⟨hA, hB'⟩ := tineq_lt hs0.le hs1 hc0 hc
    rcases hlt1 h with h' | h'
    · linarith
    · linarith
  · obtain ⟨hA, hB'⟩ := tineq1_lt hc0 hc
    rcases hone h with h' | h'
    · linarith
    · linarith

/-! ## 3. From the capacity bookkeeping to Theorem T (BOYD-RECIP3 §4.3–4.4) -/

/-- Data for `s < 1` (two complementary arc systems).  `capD = cap(K_D)`, `K_D` = closed unit disc ∪ needles;
`capS₁, capS₂` = capacities of the images `S₁, S₂ ⊂ 𝕋` of the Dirichlet parts under the conformal map of the
outside of `K_D` onto the outside of the disc; `a₁, a₂` = total measures (fractions of the circle) of their
gaps; `J₁, J₂` = numbers of gaps; `ωN` = harmonic measure of the needles from `∞`.  Fields:
* `r4ᵢ : 1 ≤ capD · capSᵢ²` — R4 (Robinson's theorem + Dimitrov's proposition: `γᵢ = log(2 cap J(E)) ≥ 0`)
  combined with the identity `γᵢ = log capD + 2 log capSᵢ` (§4.2);
* `halisteᵢ : capSᵢ^{Jᵢ} ≤ cos(π aᵢ / 2)` — **Haliste's theorem** for `Sᵢ`, a union of `Jᵢ` arcs of total length
  `l = 2π(1 - aᵢ)` (`sin(l/4) = cos(π aᵢ/2)`);
* `needleCap : capD ≤ exp((5/2) s c² / d)` — (b), from Lemma S and the one-needle capacity `cosh²(L/2)`;
* `needleHarm : ωN ≤ 3 s c / π` — (c), Carleman + one-needle harmonic measure;
* `sum : a₁ + a₂ + ωN = 1`, `count : J₁ + J₂ ≤ (2 - s) d` — bookkeeping (§4.2). -/
structure CutData (s c d : ℝ) where
  capD : ℝ
  capS₁ : ℝ
  capS₂ : ℝ
  a₁ : ℝ
  a₂ : ℝ
  J₁ : ℕ
  J₂ : ℕ
  ωN : ℝ
  hcapS₁ : 0 ≤ capS₁
  hcapS₂ : 0 ≤ capS₂
  ha₁ : 0 ≤ a₁
  ha₂ : 0 ≤ a₂
  hωN : 0 ≤ ωN
  hJ₁ : 1 ≤ J₁
  hJ₂ : 1 ≤ J₂
  r4₁ : 1 ≤ capD * capS₁ ^ 2
  r4₂ : 1 ≤ capD * capS₂ ^ 2
  haliste₁ : capS₁ ^ J₁ ≤ cos (π * a₁ / 2)
  haliste₂ : capS₂ ^ J₂ ≤ cos (π * a₂ / 2)
  needleCap : capD ≤ exp (5 / 2 * s * c ^ 2 / d)
  needleHarm : ωN ≤ 3 * s * c / π
  sum : a₁ + a₂ + ωN = 1
  count : ((J₁ + J₂ : ℕ) : ℝ) ≤ (2 - s) * d

/-- Data for `s = 1` (no root on the circle: one system, `S` = image of the needles). -/
structure CutDataOne (c d : ℝ) where
  capD : ℝ
  capS : ℝ
  a : ℝ
  J : ℕ
  ωN : ℝ
  hcapS : 0 ≤ capS
  ha : 0 ≤ a
  hωN : 0 ≤ ωN
  hJ : 1 ≤ J
  r4 : 1 ≤ capD * capS ^ 2
  haliste : capS ^ J ≤ cos (π * a / 2)
  needleCap : capD ≤ exp (5 / 2 * c ^ 2 / d)
  needleHarm : ωN ≤ 3 * c / π
  sum : a + ωN = 1
  count : (J : ℝ) ≤ d

/-- One arc system: `1 ≤ capD` and `1 ≤ capD^J · cos(π a/2)²`. -/
theorem system_bound {capD capS a : ℝ} {J : ℕ} (hJ : 1 ≤ J) (hcap0 : 0 ≤ capS) (ha0 : 0 ≤ a)
    (ha1 : a ≤ 1) (hr4 : 1 ≤ capD * capS ^ 2) (hhal : capS ^ J ≤ cos (π * a / 2)) :
    1 ≤ capD ∧ 0 ≤ cos (π * a / 2) ∧ 1 ≤ capD ^ J * cos (π * a / 2) ^ 2 := by
  have hcos0 : 0 ≤ cos (π * a / 2) := by
    apply Real.cos_nonneg_of_mem_Icc
    constructor <;> nlinarith [Real.pi_pos]
  have hS1 : capS ≤ 1 := by
    by_contra h; push Not at h
    have : 1 < capS ^ J := one_lt_pow₀ h (by omega)
    linarith [Real.cos_le_one (π * a / 2)]
  have hS2 : capS ^ 2 ≤ 1 := pow_le_one₀ hcap0 hS1
  have hD : 1 ≤ capD := by
    by_contra h; push Not at h
    rcases le_or_gt capD 0 with h0 | h0
    · nlinarith [sq_nonneg capS]
    · nlinarith [mul_le_mul_of_nonneg_left hS2 h0.le]
  refine ⟨hD, hcos0, ?_⟩
  have h1 : 1 ≤ (capD * capS ^ 2) ^ J := one_le_pow₀ hr4
  have h2 : (capD * capS ^ 2) ^ J = capD ^ J * (capS ^ J) ^ 2 := by ring
  have h3 : (capS ^ J) ^ 2 ≤ cos (π * a / 2) ^ 2 := pow_le_pow_left₀ (pow_nonneg hcap0 _) hhal 2
  have h4 : 0 ≤ capD ^ J := pow_nonneg (by linarith) _
  nlinarith [mul_le_mul_of_nonneg_left h3 h4]

/-- `cos u · cos v ≤ cos²((u+v)/2)`. -/
theorem cos_mul_le_cos_sq (u v : ℝ) : cos u * cos v ≤ cos ((u + v) / 2) ^ 2 := by
  rw [Real.cos_sq, show 2 * ((u + v) / 2) = u + v by ring]
  have h1 := Real.cos_add u v
  have h2 := Real.cos_sub u v
  have h3 := Real.cos_le_one (u - v)
  linarith

/-- If `1 ≤ capD^J · x^k` with `x ≥ 0`, `capD = exp L`, `0 ≤ L`, `J L ≤ K`, then `exp(-K/k) ≤ x`. -/
theorem root_bound {capD x K : ℝ} {J k : ℕ} (hk : 0 < k) (hD : 1 ≤ capD) (hx : 0 ≤ x)
    (h : 1 ≤ capD ^ J * x ^ k) (hK : (J : ℝ) * Real.log capD ≤ K) : exp (-K / k) ≤ x := by
  have hDpos : 0 < capD := by linarith
  have hDJ : capD ^ J ≤ exp K := by
    rw [← Real.exp_log hDpos, ← Real.exp_nat_mul]
    exact Real.exp_le_exp.mpr hK
  by_contra hlt; push Not at hlt
  have hkR : (0 : ℝ) < k := by exact_mod_cast hk
  have h1 : x ^ k < exp (-K / k) ^ k := pow_lt_pow_left₀ hlt hx hk.ne'
  have h2 : exp (-K / k) ^ k = exp (-K) := by
    rw [← Real.exp_nat_mul]; congr 1; field_simp
  rw [h2] at h1
  have h3 : capD ^ J * x ^ k < exp K * exp (-K) := by
    calc capD ^ J * x ^ k ≤ exp K * x ^ k := by gcongr
      _ < exp K * exp (-K) := by gcongr
  rw [← Real.exp_add, add_neg_cancel, Real.exp_zero] at h3
  linarith

/-- **Theorem T for `s < 1`, from `CutData`** (BOYD-RECIP3 §4.4). -/
theorem tineq_of_cutData {s c d : ℝ} (hd : 0 < d) (D : CutData s c d) :
    π ≤ 3 * s * c ∨ exp (-(5 / 8) * s * (2 - s) * c ^ 2) ≤ cos ((π - 3 * s * c) / 4) := by
  by_cases hpc : π ≤ 3 * s * c
  · exact Or.inl hpc
  right
  push Not at hpc
  have hpi := Real.pi_pos
  have ha₁1 : D.a₁ ≤ 1 := by linarith [D.ha₂, D.hωN, D.sum]
  have ha₂1 : D.a₂ ≤ 1 := by linarith [D.ha₁, D.hωN, D.sum]
  obtain ⟨hD, hc₁, h₁⟩ := system_bound D.hJ₁ D.hcapS₁ D.ha₁ ha₁1 D.r4₁ D.haliste₁
  obtain ⟨-, hc₂, h₂⟩ := system_bound D.hJ₂ D.hcapS₂ D.ha₂ ha₂1 D.r4₂ D.haliste₂
  set u₁ := π * D.a₁ / 2
  set u₂ := π * D.a₂ / 2
  set ub := (u₁ + u₂) / 2 with hub
  have hprod : cos u₁ * cos u₂ ≤ cos ub ^ 2 := cos_mul_le_cos_sq u₁ u₂
  have hprod0 : 0 ≤ cos u₁ * cos u₂ := mul_nonneg hc₁ hc₂
  have hub_eq : ub = π * (1 - D.ωN) / 4 := by
    rw [hub]; have := D.sum; simp only [u₁, u₂]; rw [← this]; ring
  have hub0 : 0 ≤ ub := by rw [hub_eq]; nlinarith [D.ha₁, D.ha₂, D.sum]
  have hubpi : ub ≤ π := by rw [hub_eq]; nlinarith [D.hωN]
  have hcub0 : 0 ≤ cos ub :=
    Real.cos_nonneg_of_mem_Icc ⟨by linarith, by rw [hub_eq]; nlinarith [D.hωN]⟩
  -- combine the two systems
  have hall : 1 ≤ D.capD ^ (D.J₁ + D.J₂) * cos ub ^ 4 := by
    have h12 : 1 ≤ (D.capD ^ D.J₁ * cos u₁ ^ 2) * (D.capD ^ D.J₂ * cos u₂ ^ 2) := by
      nlinarith
    have e : (D.capD ^ D.J₁ * cos u₁ ^ 2) * (D.capD ^ D.J₂ * cos u₂ ^ 2)
        = D.capD ^ (D.J₁ + D.J₂) * (cos u₁ * cos u₂) ^ 2 := by ring
    have hsq : (cos u₁ * cos u₂) ^ 2 ≤ cos ub ^ 4 := by
      rw [show cos ub ^ 4 = (cos ub ^ 2) ^ 2 by ring]
      exact pow_le_pow_left₀ hprod0 hprod 2
    have hDJ : 0 ≤ D.capD ^ (D.J₁ + D.J₂) := pow_nonneg (by linarith) _
    nlinarith [mul_le_mul_of_nonneg_left hsq hDJ]
  have hlog0 : 0 ≤ Real.log D.capD := Real.log_nonneg hD
  have hlogb : Real.log D.capD ≤ 5 / 2 * s * c ^ 2 / d := by
    have := Real.log_le_log (by linarith) D.needleCap
    rwa [Real.log_exp] at this
  have hK : ((D.J₁ + D.J₂ : ℕ) : ℝ) * Real.log D.capD ≤ 5 / 2 * s * (2 - s) * c ^ 2 := by
    have hcnt := D.count
    calc ((D.J₁ + D.J₂ : ℕ) : ℝ) * Real.log D.capD ≤ ((2 - s) * d) * Real.log D.capD :=
          mul_le_mul_of_nonneg_right hcnt hlog0
      _ ≤ ((2 - s) * d) * (5 / 2 * s * c ^ 2 / d) := by
          apply mul_le_mul_of_nonneg_left hlogb
          have : (0 : ℝ) ≤ ((D.J₁ + D.J₂ : ℕ) : ℝ) := Nat.cast_nonneg _
          linarith
      _ = 5 / 2 * s * (2 - s) * c ^ 2 := by field_simp
  have hroot := root_bound (k := 4) (by norm_num) hD hcub0 hall hK
  have hA : cos ub ≤ cos ((π - 3 * s * c) / 4) := by
    apply Real.cos_le_cos_of_nonneg_of_le_pi (by linarith) hubpi
    rw [hub_eq]
    have := D.needleHarm
    have h3 : π * D.ωN ≤ 3 * s * c := by
      have := mul_le_mul_of_nonneg_left this hpi.le
      rwa [mul_div_cancel₀ _ hpi.ne'] at this
    nlinarith
  calc exp (-(5 / 8) * s * (2 - s) * c ^ 2) = exp (-(5 / 2 * s * (2 - s) * c ^ 2) / (4 : ℕ)) := by
        congr 1; push_cast; ring
    _ ≤ cos ub := hroot
    _ ≤ _ := hA

/-- **Theorem T for `s = 1`, from `CutDataOne`.** -/
theorem tineq_of_cutDataOne {c d : ℝ} (hd : 0 < d) (D : CutDataOne c d) :
    π ≤ 3 * c ∨ exp (-(5 / 4) * c ^ 2) ≤ cos ((π - 3 * c) / 2) := by
  by_cases hpc : π ≤ 3 * c
  · exact Or.inl hpc
  right
  push Not at hpc
  have hpi := Real.pi_pos
  have ha1 : D.a ≤ 1 := by linarith [D.hωN, D.sum]
  obtain ⟨hD, hc, h⟩ := system_bound D.hJ D.hcapS D.ha ha1 D.r4 D.haliste
  have hlog0 : 0 ≤ Real.log D.capD := Real.log_nonneg hD
  have hlogb : Real.log D.capD ≤ 5 / 2 * c ^ 2 / d := by
    have := Real.log_le_log (by linarith) D.needleCap
    rwa [Real.log_exp] at this
  have hK : (D.J : ℝ) * Real.log D.capD ≤ 5 / 2 * c ^ 2 := by
    calc (D.J : ℝ) * Real.log D.capD ≤ d * Real.log D.capD := mul_le_mul_of_nonneg_right D.count hlog0
      _ ≤ d * (5 / 2 * c ^ 2 / d) := mul_le_mul_of_nonneg_left hlogb hd.le
      _ = 5 / 2 * c ^ 2 := by field_simp
  have hroot := root_bound (k := 2) (by norm_num) hD hc h hK
  have hA : cos (π * D.a / 2) ≤ cos ((π - 3 * c) / 2) := by
    apply Real.cos_le_cos_of_nonneg_of_le_pi (by linarith) (by nlinarith)
    have h3 : π * D.ωN ≤ 3 * c := by
      have := mul_le_mul_of_nonneg_left D.needleHarm hpi.le
      rwa [mul_div_cancel₀ _ hpi.ne'] at this
    have : D.a = 1 - D.ωN := by linarith [D.sum]
    rw [this]; nlinarith
  calc exp (-(5 / 4) * c ^ 2) = exp (-(5 / 2 * c ^ 2) / (2 : ℕ)) := by congr 1; push_cast; ring
    _ ≤ cos (π * D.a / 2) := hroot
    _ ≤ _ := hA

/-- **HYPOTHESIS `CutInput`** (BOYD-RECIP3 §4.1–4.3, refereed in BOYD-REFEREE-RECIP3.md): for every admissible
reciprocal `P` with `s > 0`, the cut-set data exist, with `d = deg P`, `c = d log house`. -/
def CutInput : Prop :=
  ∀ P : ℤ[X], Admissible P → Reciprocal P → 0 < sShare P → ∀ β0 ∈ rts P, (∀ β ∈ rts P, ‖β‖ ≤ ‖β0‖) →
    (sShare P < 1 → Nonempty (CutData (sShare P) (P.natDegree * Real.log ‖β0‖) P.natDegree)) ∧
    (sShare P = 1 → Nonempty (CutDataOne (P.natDegree * Real.log ‖β0‖) P.natDegree))

/-- **Theorem T from the capacity bookkeeping.** -/
theorem theoremT_of_cut (H : CutInput) : TheoremT := by
  intro P hP hrec hs β0 hβ0 hmax
  have hd : (0 : ℝ) < P.natDegree := by exact_mod_cast natDegree_pos hP
  obtain ⟨h1, h2⟩ := H P hP hrec hs β0 hβ0 hmax
  refine ⟨fun hlt => ?_, fun heq => ?_⟩
  · obtain ⟨D⟩ := h1 hlt
    exact tineq_of_cutData hd D
  · obtain ⟨D⟩ := h2 heq
    exact tineq_of_cutDataOne hd D

/-- The reciprocal row from the cut-set data and Kronecker. -/
theorem thmT_input_of_cut {θ : ℝ} (hθ : θ ^ 3 = θ + 1) (H : CutInput) (HK : KroneckerOff) :
    ∀ P : ℤ[X], Admissible P → Reciprocal P → BoydIneq θ P :=
  thmT_input hθ (theoremT_of_cut H) HK

/-! ## 4. The cited theorems, stated precisely (not proved; see the module docstring for the gap) -/

/-- Transfinite diameter of order `n`: `sup over z₁..zₙ ∈ K of (∏_{i<j} |zᵢ - zⱼ|)^{2/(n(n-1))}`. -/
def tdN (K : Set ℂ) (n : ℕ) : ℝ :=
  ⨆ z : Fin n → K, (∏ i : Fin n, ∏ j : Fin n, if i < j then ‖((z i : ℂ) - z j)‖ else 1) ^
    ((2 : ℝ) / ((n : ℝ) * ((n : ℝ) - 1)))

/-- Logarithmic capacity of a compact set, as its transfinite diameter (Fekete–Szegő: the sequence
`tdN K n` is non-increasing and its limit is the logarithmic capacity). -/
def tdCap (K : Set ℂ) : ℝ := ⨅ n : {n : ℕ // 2 ≤ n}, tdN K n

/-- The closed arc `{e^{iu} : t ≤ u ≤ t + ℓ}` of the unit circle. -/
def arc (t ℓ : ℝ) : Set ℂ := {z | ∃ u ∈ Set.Icc t (t + ℓ), z = Complex.exp (u * Complex.I)}

/-- **CITED: Haliste's theorem** (K. Haliste, Arkiv för Mat. 27 (1989) 97–104; as stated in Dubinin–Karp,
arXiv 0905.3283, Lemma 4; not read first hand by any session).  A union of `n` pairwise disjoint closed arcs
of the unit circle with total length `l` has logarithmic capacity at most `sin(l/4)^{1/n}`. -/
def HalisteStatement : Prop :=
  ∀ (n : ℕ), 1 ≤ n → ∀ t ℓ : Fin n → ℝ, (∀ k, 0 ≤ ℓ k) → ∑ k, ℓ k ≤ 2 * π →
    Pairwise (fun i j => Disjoint (arc (t i) (ℓ i)) (arc (t j) (ℓ j))) →
    tdCap (⋃ k, arc (t k) (ℓ k)) ≤ Real.sin ((∑ k, ℓ k) / 4) ^ ((1 : ℝ) / n)

/-- **CITED: Robinson's theorem** (R. M. Robinson, Trans. AMS 130 (1968), p. 533; as stated in Pritsker,
arXiv 2101.06710, Theorem 3).  Let `E ⊂ ℂ` be compact with connected complement `G = ℂ \ E` (so `G ∪ {∞}` is a
domain), `0 ∈ G`.  Let `F` be holomorphic on `G` and at `∞`, with integer Taylor coefficients at `0` and
integer coefficients in powers of `1/z` at `∞`.  If some Laurent polynomial `h = Σ_{k=-l}^{m} A_k z^k` with
`|A_m| ≥ 1`, `|A_{-l}| ≥ 1` satisfies `|h| < 1` on `E`, then `F` is a rational function. -/
def RobinsonStatement : Prop :=
  ∀ E : Set ℂ, IsCompact E → (0 : ℂ) ∉ E → IsConnected Eᶜ →
  ∀ F : ℂ → ℂ, DifferentiableOn ℂ F Eᶜ →
    (∃ a : ℕ → ℤ, ∃ r > (0 : ℝ), ∀ z : ℂ, ‖z‖ < r → HasSum (fun k => (a k : ℂ) * z ^ k) (F z)) →
    (∃ b : ℕ → ℤ, ∃ R : ℝ, ∀ z : ℂ, R < ‖z‖ → HasSum (fun k => (b k : ℂ) * z⁻¹ ^ k) (F z)) →
    (∃ (l m : ℕ) (A : ℤ → ℂ), 1 ≤ ‖A m‖ ∧ 1 ≤ ‖A (-(l : ℤ))‖ ∧
      ∀ z ∈ E, ‖∑ k ∈ Finset.Icc (-(l : ℤ)) (m : ℤ), A k * z ^ k‖ < 1) →
    ∃ p q : ℂ[X], q ≠ 0 ∧ ∀ z ∈ Eᶜ, q.eval z ≠ 0 → F z = p.eval z / q.eval z

end

end BoydTeam.T9

#print axioms BoydTeam.T9.thmT_input
#print axioms BoydTeam.T9.theoremT_of_cut
#print axioms BoydTeam.T9.thmT_input_of_cut
