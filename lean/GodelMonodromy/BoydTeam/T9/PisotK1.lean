import Mathlib
import GodelMonodromy.BoydAssembly

/-!
# T9: the row k = 1 (one root inside the unit circle), from the Dufresnoy–Pisot list

AI-only (Lean team member T9, 12 Dec 2026), unrefereed.  New file; edits nothing.

**Row** (BOYD-REDUCTION.md, Theorem 2).  Let `P ∈ ℤ[X]` be monic, irreducible, not cyclotomic, with
`P(0) = ±1`, exactly one root inside the unit circle and none on it.  Then `house(P)^d ≥ θ^{3/2}`.

**Cited hypothesis** (the only one): `DufresnoyPisot θ` — every Pisot number below `θ^{3/2} ≈ 1.5247`
has one of five listed minimal polynomials (Dufresnoy–Pisot 1955; the list is the five smallest Pisot
numbers).  The other input, "no root on the circle" (`NoUnimodularInput`), is proved by T1.

**Proof formalised here.**  The inside root `r` is real (its conjugate is also inside).  With
`σ = sign r`, `γ = 1/|r|`, the polynomial `Q = u · P*(σX)` (`P*` the reversal, `u = ±1`) is monic,
irreducible, of degree `d`, has the root `γ > 1`, and all its other roots are inside the circle; so `γ`
is a Pisot number.  The roots of `P` outside the circle have product `γ` (unit), and there are `d - 1` of
them, so `γ ≤ house^{d-1}`.  If `house^d < θ^{3/2}`, then `γ < θ^{3/2}`, so `Q` is in the list, and
`γ^{2d} ≥ θ^{3(d-1)}` is checked for each of the five (`pisotList_bound`, by `norm_num`/`nlinarith`
from rational root bounds), contradicting `γ^{2d} ≤ house^{2d(d-1)} < θ^{3(d-1)}`.
-/

namespace BoydTeam.T9
open Polynomial BoydAssembly

theorem reverse_reverse_of_coeff0 {P : ℤ[X]} (h0 : P.coeff 0 ≠ 0) : P.reverse.reverse = P := by
  have hdeg : P.reverse.natDegree = P.natDegree := by
    rw [reverse_natDegree, natTrailingDegree_eq_zero.mpr (Or.inr h0), Nat.sub_zero]
  ext n
  rw [coeff_reverse, coeff_reverse, hdeg, revAt_invol]

theorem natDegree_reverse_of_coeff0 {P : ℤ[X]} (h0 : P.coeff 0 ≠ 0) :
    P.reverse.natDegree = P.natDegree := by
  rw [reverse_natDegree, natTrailingDegree_eq_zero.mpr (Or.inr h0), Nat.sub_zero]

/-- The reversal of a monic irreducible `P ∈ ℤ[X]` with `P(0) ≠ 0` is irreducible. -/
theorem irreducible_reverse {P : ℤ[X]} (hirr : Irreducible P) (hm : P.Monic) (h0 : P.coeff 0 ≠ 0) :
    Irreducible P.reverse := by
  have hdeg := natDegree_reverse_of_coeff0 h0
  have hc0 : P.reverse.coeff 0 = 1 := by rw [coeff_zero_reverse, hm.leadingCoeff]
  refine irreducible_iff.mpr ⟨?_, ?_⟩
  · intro hu
    have h := natDegree_eq_zero_of_isUnit hu
    rw [hdeg] at h
    exact hirr.not_isUnit (by rw [hm.natDegree_eq_zero.mp h]; exact isUnit_one)
  · intro a b hab
    have hP : P = a.reverse * b.reverse := by
      rw [← reverse_reverse_of_coeff0 h0, hab, reverse_mul_of_domain]
    have hab0 : a.coeff 0 * b.coeff 0 = 1 := by
      rw [← mul_coeff_zero, ← hab, hc0]
    have ha0 : a.coeff 0 ≠ 0 := by intro h; rw [h, zero_mul] at hab0; exact zero_ne_one hab0
    have hb0 : b.coeff 0 ≠ 0 := by intro h; rw [h, mul_zero] at hab0; exact zero_ne_one hab0
    have key : ∀ c : ℤ[X], c.coeff 0 ≠ 0 → IsUnit (c.coeff 0) → IsUnit c.reverse → IsUnit c := by
      intro c hc hcu hr
      have h1 := natDegree_eq_zero_of_isUnit hr
      rw [natDegree_reverse_of_coeff0 hc] at h1
      rw [eq_C_of_natDegree_eq_zero h1]
      exact isUnit_C.mpr hcu
    rcases hirr.isUnit_or_isUnit hP with h | h
    · exact Or.inl (key a ha0 (IsUnit.of_mul_eq_one _ hab0) h)
    · exact Or.inr (key b hb0 (IsUnit.of_mul_eq_one _ ((mul_comm _ _).trans hab0)) h)

/-- `p ↦ p(σ X)` (`σ = ±1`) preserves irreducibility. -/
theorem irreducible_comp_sigma {T : ℤ[X]} (hT : Irreducible T) {σ : ℤ} (hσ : σ * σ = 1) :
    Irreducible (T.comp (C σ * X)) := by
  have h : (C σ * X : ℤ[X]).comp (C σ * X) = X := by
    simp only [mul_comp, C_comp, X_comp]
    rw [← mul_assoc, ← C_mul, hσ, C_1, one_mul]
  let e := algEquivOfCompEqX (C σ * X : ℤ[X]) (C σ * X) h h
  have he : e T = T.comp (C σ * X) := by
    show aeval (C σ * X) T = _
    rw [comp_eq_aeval]
  rw [← he]
  exact (MulEquiv.irreducible_iff e).mpr hT

theorem theta_lt' {θ : ℝ} (hθ : θ ^ 3 = θ + 1) (h1 : 1 < θ) : θ < 1.3248 := by
  by_contra h; push Not at h
  nlinarith [mul_nonneg (sub_nonneg.mpr h) (by nlinarith : (0:ℝ) ≤ θ ^ 2 + 1.3248 * θ + 1.3248 ^ 2 - 1)]

theorem g2 {γ : ℝ} (h1 : 1 < γ) (h : γ ^ 4 - γ ^ 3 - 1 = 0) : 1.375 ≤ γ := by
  by_contra hc; push Not at hc
  have a : γ ^ 3 < 1.375 ^ 3 := by gcongr
  have b : γ ^ 3 * (γ - 1) < 1.375 ^ 3 * 0.375 := by
    have : 0 < γ ^ 3 := by positivity
    nlinarith
  nlinarith

theorem g3 {γ : ℝ} (h1 : 1 < γ) (h : γ ^ 5 - γ ^ 4 - γ ^ 3 + γ ^ 2 - 1 = 0) : 1.41 ≤ γ := by
  by_contra hc; push Not at hc
  have e : γ ^ 5 - γ ^ 4 - γ ^ 3 + γ ^ 2 - 1 = γ ^ 2 * ((γ - 1) ^ 2 * (γ + 1)) - 1 := by ring
  have a : γ ^ 2 < 1.41 ^ 2 := by gcongr
  have b : (γ - 1) ^ 2 < 0.41 ^ 2 := by gcongr; linarith
  have c : (γ - 1) ^ 2 * (γ + 1) < 0.41 ^ 2 * 2.41 := by
    have : 0 ≤ (γ - 1) ^ 2 := sq_nonneg _
    nlinarith
  have d : γ ^ 2 * ((γ - 1) ^ 2 * (γ + 1)) < 1.41 ^ 2 * (0.41 ^ 2 * 2.41) := by
    have : 0 ≤ (γ - 1) ^ 2 * (γ + 1) := by positivity
    have : 0 < γ ^ 2 := by positivity
    nlinarith
  nlinarith

theorem g4 {γ : ℝ} (h1 : 1 < γ) (h : γ ^ 3 - γ ^ 2 - 1 = 0) : 1.4 ≤ γ := by
  by_contra hc; push Not at hc
  have a : γ ^ 2 < 1.4 ^ 2 := by gcongr
  have : 0 < γ ^ 2 := by positivity
  nlinarith

theorem g5 {γ : ℝ} (h1 : 1 < γ) (h : γ ^ 6 - γ ^ 5 - γ ^ 4 + γ ^ 2 - 1 = 0) : 1.43 ≤ γ := by
  by_contra hc; push Not at hc
  set t := γ - 1 with ht
  have t0 : 0 < t := by linarith
  have t1 : t < 0.43 := by linarith
  have e : γ ^ 6 - γ ^ 5 - γ ^ 4 + γ ^ 2 - 1 = t ^ 6 + 5 * t ^ 5 + 9 * t ^ 4 + 6 * t ^ 3 - t - 1 := by
    rw [ht]; ring
  rw [e] at h
  have h2 : t ^ 2 < 0.43 * t := by nlinarith
  have h3 : t ^ 3 < 0.43 * t ^ 2 := by nlinarith [pow_pos t0 2]
  have h4 : t ^ 4 < 0.43 * t ^ 3 := by nlinarith [pow_pos t0 3]
  have h5 : t ^ 5 < 0.43 * t ^ 4 := by nlinarith [pow_pos t0 4]
  have h6 : t ^ 6 < 0.43 * t ^ 5 := by nlinarith [pow_pos t0 5]
  nlinarith [pow_pos t0 2, pow_pos t0 3, pow_pos t0 4, pow_pos t0 5]

/-- The minimal polynomials of the five Pisot numbers below `θ^{3/2}` (≈ 1.5247). -/
noncomputable def pisotList : List ℤ[X] :=
  [X ^ 3 - X - 1, X ^ 4 - X ^ 3 - 1, X ^ 5 - X ^ 4 - X ^ 3 + X ^ 2 - 1, X ^ 3 - X ^ 2 - 1,
    X ^ 6 - X ^ 5 - X ^ 4 + X ^ 2 - 1]

theorem pisotList_bound {θ : ℝ} (hθ : θ ^ 3 = θ + 1) {Q : ℤ[X]} (hQ : Q ∈ pisotList) {γ : ℝ}
    (h1 : 1 < γ) (hr : aeval γ Q = 0) :
    2 ≤ Q.natDegree ∧ θ ^ (3 * (Q.natDegree - 1)) ≤ γ ^ (2 * Q.natDegree) := by
  have hθ1 : 1 < θ := BoydAssembly.theta_gt_one hθ
  have hθ2 := theta_lt' hθ hθ1
  have hθ0 : 0 ≤ θ + 1 := by linarith
  simp only [pisotList, List.mem_cons, List.not_mem_nil, or_false] at hQ
  rcases hQ with rfl | rfl | rfl | rfl | rfl
  · have hd : (X ^ 3 - X - 1 : ℤ[X]).natDegree = 3 := by compute_degree!
    rw [hd]
    simp at hr
    have hfac : (γ - θ) * (γ ^ 2 + γ * θ + θ ^ 2 - 1) = 0 := by linear_combination hr - hθ
    have hpos : 0 < γ ^ 2 + γ * θ + θ ^ 2 - 1 := by nlinarith
    have he : γ = θ := by
      rcases mul_eq_zero.mp hfac with h | h
      · linarith
      · linarith
    subst he; norm_num
  · have hd : (X ^ 4 - X ^ 3 - 1 : ℤ[X]).natDegree = 4 := by compute_degree!
    rw [hd]
    simp at hr
    have hg := g2 h1 (by linear_combination hr)
    refine ⟨by norm_num, ?_⟩
    calc θ ^ (3 * (4 - 1)) = (θ + 1) ^ 3 := by rw [show θ ^ (3 * (4 - 1)) = (θ ^ 3) ^ 3 by ring, hθ]
      _ ≤ 2.3248 ^ 3 := by gcongr; linarith
      _ ≤ 1.375 ^ 8 := by norm_num
      _ ≤ γ ^ (2 * 4) := by gcongr
  · have hd : (X ^ 5 - X ^ 4 - X ^ 3 + X ^ 2 - 1 : ℤ[X]).natDegree = 5 := by compute_degree!
    rw [hd]
    simp at hr
    have hg := g3 h1 (by linear_combination hr)
    refine ⟨by norm_num, ?_⟩
    calc θ ^ (3 * (5 - 1)) = (θ + 1) ^ 4 := by rw [show θ ^ (3 * (5 - 1)) = (θ ^ 3) ^ 4 by ring, hθ]
      _ ≤ 2.3248 ^ 4 := by gcongr; linarith
      _ ≤ 1.41 ^ 10 := by norm_num
      _ ≤ γ ^ (2 * 5) := by gcongr
  · have hd : (X ^ 3 - X ^ 2 - 1 : ℤ[X]).natDegree = 3 := by compute_degree!
    rw [hd]
    simp at hr
    have hg := g4 h1 (by linear_combination hr)
    refine ⟨by norm_num, ?_⟩
    have : θ ≤ γ := by linarith
    norm_num
    gcongr
  · have hd : (X ^ 6 - X ^ 5 - X ^ 4 + X ^ 2 - 1 : ℤ[X]).natDegree = 6 := by compute_degree!
    rw [hd]
    simp at hr
    have hg := g5 h1 (by linear_combination hr)
    refine ⟨by norm_num, ?_⟩
    calc θ ^ (3 * (6 - 1)) = (θ + 1) ^ 5 := by rw [show θ ^ (3 * (6 - 1)) = (θ ^ 3) ^ 5 by ring, hθ]
      _ ≤ 2.3248 ^ 5 := by gcongr; linarith
      _ ≤ 1.43 ^ 12 := by norm_num
      _ ≤ γ ^ (2 * 6) := by gcongr

/-- **CITED HYPOTHESIS (Dufresnoy–Pisot 1955, the classification of small Pisot numbers).**
Every Pisot number `γ < θ^{3/2}` has its minimal polynomial in `pisotList`, i.e. it is one of
1.32472 (x³-x-1), 1.38028 (x⁴-x³-1), 1.44327 (x⁵-x⁴-x³+x²-1), 1.46557 (x³-x²-1), 1.50159 (x⁶-x⁵-x⁴+x²-1).
Here a Pisot number is a real algebraic integer `γ > 1` all of whose other conjugates lie in the open unit
disc; `Q` is its minimal polynomial over `ℤ` (monic, irreducible, `Q(γ) = 0`), and `γ < θ^{3/2}` is written
`γ² < θ³`. -/
def DufresnoyPisot (θ : ℝ) : Prop :=
  ∀ Q : ℤ[X], Q.Monic → Irreducible Q → ∀ γ : ℝ, 1 < γ → γ ^ 2 < θ ^ 3 → aeval γ Q = 0 →
    (∀ z ∈ Q.aroots ℂ, z ≠ (γ : ℂ) → ‖z‖ < 1) → Q ∈ pisotList

/-- **Row k = 1 (BOYD-REDUCTION.md, Theorem 2).**  An admissible unit `P` with exactly one root inside the
unit circle and none on it satisfies Boyd's inequality, given the Dufresnoy–Pisot list. -/
theorem boyd_of_k1 {θ : ℝ} (hθ : θ ^ 3 = θ + 1) (hDP : DufresnoyPisot θ) {P : ℤ[X]}
    (hP : Admissible P) (hu : IsUnit (P.coeff 0)) (hk : kIn P = 1) (hnu : NoUnimodularRoot P) :
    BoydIneq θ P := by
  have hθ1 : 1 < θ := theta_gt_one hθ
  have hP0 : P ≠ 0 := hP.monic.ne_zero
  set n := P.natDegree with hn
  -- the unique root inside the circle
  obtain ⟨r, hr⟩ := Multiset.card_eq_one.mp hk
  have hrmem : r ∈ (rts P).filter (fun β => ‖β‖ < 1) := by rw [hr]; exact Multiset.mem_singleton_self r
  have hrR : r ∈ rts P := Multiset.mem_of_mem_filter hrmem
  have hr1 : ‖r‖ < 1 := (Multiset.mem_filter.mp hrmem).2
  have hrroot : aeval r P = 0 := (mem_aroots.mp hrR).2
  have huniq : ∀ w ∈ rts P, ‖w‖ < 1 → w = r := by
    intro w hw hw1
    have h : w ∈ (rts P).filter (fun β => ‖β‖ < 1) := Multiset.mem_filter.mpr ⟨hw, hw1⟩
    rw [hr] at h
    exact Multiset.mem_singleton.mp h
  -- it is real
  have hconj : (starRingEnd ℂ) r = r := by
    apply huniq
    · rw [mem_aroots]
      refine ⟨hP0, ?_⟩
      have h := aeval_algHom_apply ((starRingEnd ℂ).toIntAlgHom) r P
      rw [hrroot, map_zero] at h
      exact h
    · rw [Complex.norm_conj]; exact hr1
  obtain ⟨ρ, hρ⟩ := Complex.conj_eq_iff_real.mp hconj
  subst hρ
  have hρ1 : |ρ| < 1 := by rwa [Complex.norm_real, Real.norm_eq_abs] at hr1
  have hρ0 : ρ ≠ 0 := by
    intro h
    apply hP.coeff0
    have h2 := coeff_zero_eq_aeval_zero' (A := ℂ) P
    rw [h, Complex.ofReal_zero] at hrroot
    rw [hrroot] at h2
    simpa using h2
  have hρroot : aeval ρ P = 0 := by
    have h := aeval_algebraMap_apply ℂ ρ P
    rw [Complex.coe_algebraMap, hrroot] at h
    exact_mod_cast h.symm
  -- the sign σ and γ = 1/|ρ|
  obtain ⟨σ, hσ1, hσρ⟩ : ∃ σ : ℤ, σ * σ = 1 ∧ (σ : ℝ) * ρ = |ρ| := by
    rcases lt_or_gt_of_ne hρ0 with h | h
    · exact ⟨-1, by norm_num, by rw [abs_of_neg h]; push_cast; ring⟩
    · exact ⟨1, by norm_num, by rw [abs_of_pos h]; push_cast; ring⟩
  have hσR : (σ : ℝ) * σ = 1 := by exact_mod_cast hσ1
  have hσ0 : σ ≠ 0 := by rintro rfl; norm_num at hσ1
  have habs : 0 < |ρ| := abs_pos.mpr hρ0
  set γ : ℝ := 1 / |ρ| with hγ
  have hγ1 : 1 < γ := by rw [hγ, one_lt_div habs]; exact hρ1
  have hσγ : (σ : ℝ) * γ = ρ⁻¹ := by
    rw [hγ, ← hσρ]; field_simp
  -- the polynomial Q = u · P*(σ X), monic irreducible, with root γ
  set T : ℤ[X] := (P.reverse).comp (C σ * X) with hT
  have hTirr : Irreducible T :=
    irreducible_comp_sigma (irreducible_reverse hP.irred hP.monic hP.coeff0) hσ1
  have hdegσ : (C σ * X : ℤ[X]).natDegree = 1 := natDegree_C_mul_X σ hσ0
  have hrevdeg : P.reverse.natDegree = n := natDegree_reverse_of_coeff0 hP.coeff0
  have hTdeg : T.natDegree = n := by rw [hT, natDegree_comp, hdegσ, hrevdeg, mul_one]
  have hlcrev : P.reverse.leadingCoeff = P.coeff 0 := by
    rw [reverse_leadingCoeff, trailingCoeff, natTrailingDegree_eq_zero.mpr (Or.inr hP.coeff0)]
  have hTlc : T.leadingCoeff = P.coeff 0 * σ ^ n := by
    have hl : (C σ * X : ℤ[X]).leadingCoeff = σ := by
      rw [leadingCoeff_mul, leadingCoeff_C, leadingCoeff_X, mul_one]
    rw [hT, leadingCoeff_comp (by rw [hdegσ]; norm_num), hlcrev, hrevdeg, hl]
  have hc2 : P.coeff 0 * P.coeff 0 = 1 := by
    rcases Int.isUnit_iff.mp hu with h | h <;> rw [h] <;> norm_num
  have huu : P.coeff 0 * σ ^ n * (P.coeff 0 * σ ^ n) = 1 := by
    rw [show P.coeff 0 * σ ^ n * (P.coeff 0 * σ ^ n) = (P.coeff 0 * P.coeff 0) * (σ * σ) ^ n by ring,
      hc2, hσ1, one_pow, one_mul]
  set u : ℤ := P.coeff 0 * σ ^ n with hu'
  have hu0 : u ≠ 0 := by rintro h; rw [h, zero_mul] at huu; exact zero_ne_one huu
  set Q : ℤ[X] := C u * T with hQ
  have hQmonic : Q.Monic := by
    rw [Monic, hQ, leadingCoeff_mul, leadingCoeff_C, hTlc]; exact huu
  have hQirr : Irreducible Q := by
    rw [hQ]; exact (irreducible_isUnit_mul (isUnit_C.mpr (IsUnit.of_mul_eq_one _ huu))).mpr hTirr
  have hQdeg : Q.natDegree = n := by rw [hQ, natDegree_C_mul hu0, hTdeg]
  have haevalQ : ∀ {A : Type} [CommRing A] [Algebra ℤ A] (z : A),
      aeval z Q = (u : A) * aeval ((σ : A) * z) P.reverse := by
    intro A _ _ z
    rw [hQ, hT, map_mul, aeval_C, aeval_comp]
    simp
  have hQγ : aeval γ Q = 0 := by
    rw [haevalQ, hσγ]
    let _ : Invertible ρ := invertibleOfNonzero hρ0
    have key := eval₂_reverse_eq_zero_iff (algebraMap ℤ ℝ) ρ P
    rw [invOf_eq_inv] at key
    rw [aeval_def, key.mpr (by rw [← aeval_def]; exact hρroot), mul_zero]
  have hQconj : ∀ z ∈ Q.aroots ℂ, z ≠ (γ : ℂ) → ‖z‖ < 1 := by
    intro z hz hzγ
    have hz0 : aeval z Q = 0 := (mem_aroots.mp hz).2
    rw [haevalQ] at hz0
    have hy : aeval ((σ : ℂ) * z) P.reverse = 0 := by
      rcases mul_eq_zero.mp hz0 with h | h
      · exact absurd (by exact_mod_cast h) hu0
      · exact h
    set y : ℂ := (σ : ℂ) * z with hydef
    have hy0 : y ≠ 0 := by
      intro h
      rw [h, ← coeff_zero_eq_aeval_zero', coeff_zero_reverse, hP.monic.leadingCoeff] at hy
      simp at hy
    let _ : Invertible y⁻¹ := invertibleOfNonzero (inv_ne_zero hy0)
    have key := eval₂_reverse_eq_zero_iff (algebraMap ℤ ℂ) y⁻¹ P
    rw [invOf_eq_inv, inv_inv] at key
    have hw : aeval y⁻¹ P = 0 := by rw [aeval_def]; exact key.mp (by rw [← aeval_def]; exact hy)
    have hwR : y⁻¹ ∈ rts P := mem_aroots.mpr ⟨hP0, hw⟩
    have hσn : ‖(σ : ℂ)‖ = 1 := by
      have : ‖(σ : ℂ)‖ * ‖(σ : ℂ)‖ = 1 := by
        rw [← norm_mul]; exact_mod_cast (by rw [hσ1]; simp : ‖((σ * σ : ℤ) : ℂ)‖ = 1)
      nlinarith [norm_nonneg (σ : ℂ)]
    have hyz : ‖y‖ = ‖z‖ := by rw [hydef, norm_mul, hσn, one_mul]
    by_cases hlt : ‖y⁻¹‖ < 1
    · exfalso
      have he := huniq _ hwR hlt
      apply hzγ
      have : y = (ρ : ℂ)⁻¹ := by rw [← he, inv_inv]
      have hσγC : (σ : ℂ) * (γ : ℂ) = (ρ : ℂ)⁻¹ := by exact_mod_cast hσγ
      have hσσ : (σ : ℂ) * σ = 1 := by exact_mod_cast hσ1
      calc z = (σ : ℂ) * ((σ : ℂ) * z) := by rw [← mul_assoc, hσσ, one_mul]
        _ = (σ : ℂ) * ((σ : ℂ) * γ) := by rw [← hydef, this, hσγC]
        _ = γ := by rw [← mul_assoc, hσσ, one_mul]
    · have hne := hnu _ hwR
      have hgt : 1 < ‖y⁻¹‖ := lt_of_le_of_ne (not_lt.mp hlt) (Ne.symm hne)
      rw [norm_inv] at hgt
      rw [← hyz]
      have hpos : 0 < ‖y‖ := norm_pos_iff.mpr hy0
      rwa [one_lt_inv₀ hpos] at hgt
  -- the outside roots: their product is γ, there are n - 1 of them
  obtain ⟨β0, hβ0, hmax⟩ := exists_max_root hP
  have hR1 := one_le_max hP hu hmax
  set Rh := ‖β0‖ with hRh
  have hprod : ((rts P).map (fun β => ‖β‖)).prod = 1 := by
    rw [← coeff0_norm hP.monic]
    rcases Int.isUnit_iff.mp hu with h | h <;> rw [h] <;> norm_num
  have hsplit := Multiset.filter_add_not (fun β : ℂ => ‖β‖ < 1) (rts P)
  set O := (rts P).filter (fun β : ℂ => ¬ ‖β‖ < 1) with hO
  have hcard : Multiset.card O = n - 1 := by
    have h := congrArg Multiset.card hsplit
    rw [Multiset.card_add, card_rts hP.monic, hr, Multiset.card_singleton] at h
    omega
  have hOprod : (O.map (fun β => ‖β‖)).prod = γ := by
    rw [← hsplit, Multiset.map_add, Multiset.prod_add, hr, Multiset.map_singleton,
      Multiset.prod_singleton, Complex.norm_real, Real.norm_eq_abs] at hprod
    rw [hγ, eq_div_iff habs.ne', mul_comm, hprod]
  have hγle : γ ≤ Rh ^ (n - 1) := by
    rw [← hOprod, ← hcard]
    have h := prod_le_pow_card' (O.map (fun β => ‖β‖)) Rh
      (by intro x hx; obtain ⟨β, _, rfl⟩ := Multiset.mem_map.mp hx; exact norm_nonneg _)
      (by intro x hx; obtain ⟨β, hβ, rfl⟩ := Multiset.mem_map.mp hx
          exact hmax β (Multiset.mem_of_mem_filter hβ))
    rwa [Multiset.card_map] at h
  -- conclusion
  by_contra hB
  have hlt : Rh ^ n < θ ^ ((3 : ℝ) / 2) := by
    by_contra h; push Not at h; exact hB ⟨β0, hβ0, h⟩
  have hsq : (Rh ^ n) ^ 2 < θ ^ 3 := by
    rw [← rpow32_sq (by linarith : (0 : ℝ) ≤ θ)]
    exact pow_lt_pow_left₀ hlt (by positivity) (by norm_num)
  have hRn1 : Rh ^ (n - 1) ≤ Rh ^ n := pow_le_pow_right₀ hR1 (Nat.sub_le _ _)
  have hγ2 : γ ^ 2 < θ ^ 3 := by
    calc γ ^ 2 ≤ (Rh ^ n) ^ 2 := by gcongr; linarith
      _ < θ ^ 3 := hsq
  have hmem := hDP Q hQmonic hQirr γ hγ1 hγ2 hQγ hQconj
  obtain ⟨hn2, hbound⟩ := pisotList_bound hθ hmem hγ1 hQγ
  rw [hQdeg] at hn2 hbound
  have hfinal : γ ^ (2 * n) < θ ^ (3 * (n - 1)) := by
    calc γ ^ (2 * n) ≤ (Rh ^ (n - 1)) ^ (2 * n) := by gcongr
      _ = ((Rh ^ n) ^ 2) ^ (n - 1) := by rw [← pow_mul, ← pow_mul, ← pow_mul]; ring_nf
      _ < (θ ^ 3) ^ (n - 1) := by
          apply pow_lt_pow_left₀ hsq (by positivity); omega
      _ = θ ^ (3 * (n - 1)) := by rw [← pow_mul]
  linarith

/-- **Discharges `RowInputs.k1`** of `BoydAssembly`, given the Dufresnoy–Pisot list and `NoUnimodularInput`
(the latter is proved by T1: `BoydTeam.T1.noUnimodularInput`). -/
theorem k1_input {θ : ℝ} (hθ : θ ^ 3 = θ + 1) (hDP : DufresnoyPisot θ) (Hnu : NoUnimodularInput) :
    ∀ P : ℤ[X], Admissible P → ¬ Reciprocal P → IsUnit (P.coeff 0) → kIn P = 1 → BoydIneq θ P :=
  fun _ hP hnr hu hk => boyd_of_k1 hθ hDP hP hu hk (Hnu _ hP hnr)

end BoydTeam.T9

#print axioms BoydTeam.T9.boyd_of_k1
#print axioms BoydTeam.T9.k1_input
