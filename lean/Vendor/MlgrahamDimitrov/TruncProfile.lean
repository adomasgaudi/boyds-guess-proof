-- Vendored from github.com/mlgraham/lean-eval-dimitrov-submission, commit 661e66a9 (2026-08-27),
-- file dimitrov/Submission/TruncProfile.lean. Apache License 2.0 (see LICENSE in this folder).
-- Changes: import paths Submission.* -> Vendor.MlgrahamDimitrov.*; port fixes for Lean 4.36 are marked PORT.
import Mathlib
import Vendor.MlgrahamDimitrov.CircleBoundary
import Vendor.MlgrahamDimitrov.Transplant
import Vendor.MlgrahamDimitrov.BoundaryProfile

/-!
# The truncated boundary profile

`observation_sharp` is stated for a profile defined on all of `ℝ`, supported on `[A,B]`, with
super-level sets that are open intervals. On one arc the boundary modulus supplies that, provided it
is **truncated to the arc and extended by zero** — and the extension is continuous precisely because
the modulus vanishes at the antipodes, which are the arc's endpoints.

This file builds the truncation and its two properties: continuity, and convexity of the super-level
sets (from log-concavity on the open arc).
-/

open Real Set MeasureTheory

namespace LeanEval.TruncProfile

open LeanEval.CircleBoundary

variable {n : ℕ} {φ p : Fin n → ℝ}

/-- At an antipode of a spike with positive weight the modulus vanishes. -/
theorem bMod_eq_zero (hp : ∀ j, 0 ≤ p j) {θ : ℝ} {j₀ : Fin n} (hj : 0 < p j₀)
    (hcos : Real.cos ((θ - φ j₀) / 2) = 0) : bMod φ p θ = 0 := by
  refine Finset.prod_eq_zero (Finset.mem_univ j₀) ?_
  rw [hcos, abs_zero, mul_zero]
  exact Real.zero_rpow (ne_of_gt hj)

/-- Away from every antipode the modulus is positive. -/
theorem bMod_pos {θ : ℝ} (hcos : ∀ j, Real.cos ((θ - φ j) / 2) ≠ 0) : 0 < bMod φ p θ := by
  refine Finset.prod_pos fun j _ => ?_
  refine Real.rpow_pos_of_pos ?_ _
  have := abs_pos.mpr (hcos j)
  linarith

/-- The modulus truncated to an arc and extended by zero. -/
noncomputable def truncMod (φ p : Fin n → ℝ) (κ x y : ℝ) (θ : ℝ) : ℝ :=
  if x ≤ θ then (if θ ≤ y then κ * bMod φ p θ else 0) else 0

theorem truncMod_of_mem {κ x y θ : ℝ} (h : θ ∈ Icc x y) :
    truncMod φ p κ x y θ = κ * bMod φ p θ := by
  rw [truncMod, if_pos h.1, if_pos h.2]

theorem truncMod_of_notMem {κ x y θ : ℝ} (h : θ ∉ Icc x y) :
    truncMod φ p κ x y θ = 0 := by
  rw [truncMod]
  by_cases hx : x ≤ θ
  · rw [if_pos hx, if_neg]
    intro hy
    exact h ⟨hx, hy⟩
  · rw [if_neg hx]

theorem truncMod_nonneg (hp : ∀ j, 0 ≤ p j) {κ : ℝ} (hκ : 0 ≤ κ) (x y θ : ℝ) :
    0 ≤ truncMod φ p κ x y θ := by
  rw [truncMod]
  split_ifs
  · exact mul_nonneg hκ (bMod_nonneg φ p θ)
  all_goals exact le_rfl

/-- **The truncation is continuous**, because the modulus vanishes at both endpoints. -/
theorem continuous_truncMod (hp : ∀ j, 0 ≤ p j) {κ x y : ℝ} (hxy : x ≤ y)
    (hzx : bMod φ p x = 0) (hzy : bMod φ p y = 0) :
    Continuous (truncMod φ p κ x y) := by
  have hcont : Continuous fun θ => κ * bMod φ p θ :=
    (continuous_bMod φ p hp).const_mul κ
  have hinner : Continuous fun θ : ℝ => if θ ≤ y then κ * bMod φ p θ else 0 := by
    refine Continuous.if_le hcont continuous_const continuous_id continuous_const fun θ hθ => ?_
    rw [hθ, hzy, mul_zero]
  refine Continuous.if_le hinner continuous_const continuous_const continuous_id fun θ hθ => ?_
  rw [← hθ, if_pos hxy, hzx, mul_zero]

theorem truncMod_support {κ x y θ : ℝ} (h : θ ∉ Icc x y) : truncMod φ p κ x y θ = 0 :=
  truncMod_of_notMem h

/-! ### Convexity of the super-level sets -/

theorem cos_pos_of_arc (k : Fin n → ℤ) {x y θ : ℝ} (hθ : θ ∈ Ioo x y)
    (hk : ∀ j, ∀ τ ∈ Ioo x y, τ - φ j - (k j : ℝ) * (2 * π) ∈ Ioo (-π) π) (j : Fin n) :
    0 < Real.cos (red (θ - φ j) / 2) := by
  have hin := hk j θ hθ
  have hred : red (θ - φ j) = θ - φ j - (k j : ℝ) * (2 * π) :=
    red_eq_sub ⟨hin.1, le_of_lt hin.2⟩
  rw [hred]
  refine LeanEval.BoundaryProfile.cos_half_pos ?_
  exact hin

theorem bMod_pos_of_arc (k : Fin n → ℤ) {x y θ : ℝ} (hθ : θ ∈ Ioo x y)
    (hk : ∀ j, ∀ τ ∈ Ioo x y, τ - φ j - (k j : ℝ) * (2 * π) ∈ Ioo (-π) π) :
    0 < bMod φ p θ := by
  refine bMod_pos fun j => ?_
  have hpos := cos_pos_of_arc k hθ hk j
  have habs : |Real.cos (red (θ - φ j) / 2)| = |Real.cos ((θ - φ j) / 2)| :=
    abs_cos_red_half _
  rw [abs_of_pos hpos] at habs
  intro hzero
  rw [hzero, abs_zero] at habs
  linarith

/-- **The super-level sets of the truncated profile are convex.** -/
theorem convex_superlevel (hp : ∀ j, 0 ≤ p j) {κ x y : ℝ} (hκ : 0 < κ) (hxy : x ≤ y)
    (k : Fin n → ℤ)
    (hk : ∀ j, ∀ τ ∈ Ioo x y, τ - φ j - (k j : ℝ) * (2 * π) ∈ Ioo (-π) π)
    (hzx : bMod φ p x = 0) (hzy : bMod φ p y = 0) (s : ℝ) :
    Convex ℝ {θ | s < truncMod φ p κ x y θ} := by
  rcases lt_or_ge s 0 with hs | hs
  · have : {θ : ℝ | s < truncMod φ p κ x y θ} = Set.univ := by
      ext θ
      simp only [Set.mem_setOf_eq, Set.mem_univ, iff_true]
      exact lt_of_lt_of_le hs (truncMod_nonneg hp hκ.le x y θ)
    rw [this]
    exact convex_univ
  -- the set sits inside the open arc
  have hsub : {θ : ℝ | s < truncMod φ p κ x y θ} ⊆ Ioo x y := by
    intro θ hθ
    simp only [Set.mem_setOf_eq] at hθ
    by_contra hcon
    rcases lt_or_ge θ x with h | h
    · rw [truncMod_of_notMem (by simp [Set.mem_Icc]; intro h'; linarith)] at hθ
      linarith
    rcases lt_or_ge y θ with h2 | h2
    · rw [truncMod_of_notMem (by simp [Set.mem_Icc]; intro _; linarith)] at hθ
      linarith
    · -- θ ∈ Icc x y but not Ioo: an endpoint
      have hend : θ = x ∨ θ = y := by
        rcases eq_or_lt_of_le h with heq | hlt
        · exact Or.inl heq.symm
        rcases eq_or_lt_of_le h2 with heq2 | hlt2
        · exact Or.inr heq2
        · exact absurd ⟨hlt, hlt2⟩ hcon
      rw [truncMod_of_mem ⟨h, h2⟩] at hθ
      rcases hend with rfl | rfl
      · rw [hzx, mul_zero] at hθ; linarith
      · rw [hzy, mul_zero] at hθ; linarith
  rcases eq_or_lt_of_le hs with rfl | hspos
  · -- `s = 0`: the set is exactly the open arc
    have : {θ : ℝ | (0 : ℝ) < truncMod φ p κ x y θ} = Ioo x y := by
      refine Set.Subset.antisymm hsub fun θ hθ => ?_
      simp only [Set.mem_setOf_eq]
      rw [truncMod_of_mem ⟨le_of_lt hθ.1, le_of_lt hθ.2⟩]
      exact mul_pos hκ (bMod_pos_of_arc (p := p) k hθ hk)
    rw [this]
    exact convex_Ioo x y
  -- `s > 0`: the set is a super-level set of the concave `bLogMod`
  have hconc := LeanEval.CircleBoundary.concaveOn_bLogMod φ p k (convex_Ioo x y) hp hk
  have heq : {θ : ℝ | s < truncMod φ p κ x y θ}
      = {θ ∈ Ioo x y | Real.log (s / κ) < bLogMod φ p θ} := by
    ext θ
    constructor
    · intro hθ
      have hmem := hsub hθ
      refine ⟨hmem, ?_⟩
      simp only [Set.mem_setOf_eq] at hθ
      rw [truncMod_of_mem ⟨le_of_lt hmem.1, le_of_lt hmem.2⟩] at hθ
      have hbpos : 0 < bMod φ p θ := bMod_pos_of_arc k hmem hk
      rw [← log_bMod φ p (fun j => cos_pos_of_arc k hmem hk j)]
      refine Real.log_lt_log (by positivity) ?_
      rw [div_lt_iff₀ hκ]
      linarith [hθ]
    · rintro ⟨hmem, hlog⟩
      simp only [Set.mem_setOf_eq]
      rw [truncMod_of_mem ⟨le_of_lt hmem.1, le_of_lt hmem.2⟩]
      have hbpos : 0 < bMod φ p θ := bMod_pos_of_arc k hmem hk
      rw [← log_bMod φ p (fun j => cos_pos_of_arc k hmem hk j)] at hlog
      have := (Real.log_lt_log_iff (by positivity) (by positivity)).mp hlog
      rw [div_lt_iff₀ hκ] at this
      linarith
  rw [heq]
  exact hconc.convex_gt _

/-! ### The transplanted profile, and the arc bound

Composing the truncation with the inverse of the affine argument map gives the profile in the
`t`-variable. Continuity, support and convexity all transfer, because an affine map is continuous
with convex preimages — so `level_set_Ioo` applies and `arc_estimate_theta` can be discharged.
-/

/-- The truncated modulus, transplanted to the argument variable. -/
noncomputable def tProfile (φ p : Fin n → ℝ) (κ c d x y : ℝ) (t : ℝ) : ℝ :=
  truncMod φ p κ x y ((t - d) / c)

theorem tProfile_apply {κ c d x y θ : ℝ} (hc : c ≠ 0) :
    tProfile φ p κ c d x y (c * θ + d) = truncMod φ p κ x y θ := by
  rw [tProfile]
  congr 1
  field_simp
  ring

theorem continuous_tProfile (hp : ∀ j, 0 ≤ p j) {κ c d x y : ℝ} (hc : c ≠ 0) (hxy : x ≤ y)
    (hzx : bMod φ p x = 0) (hzy : bMod φ p y = 0) :
    Continuous (tProfile φ p κ c d x y) :=
  (continuous_truncMod hp hxy hzx hzy).comp (by fun_prop)

theorem tProfile_nonneg (hp : ∀ j, 0 ≤ p j) {κ : ℝ} (hκ : 0 ≤ κ) (c d x y t : ℝ) :
    0 ≤ tProfile φ p κ c d x y t := truncMod_nonneg hp hκ x y _

theorem tProfile_support {κ c d x y t : ℝ} (hc : 0 < c)
    (h : t ∉ Icc (c * x + d) (c * y + d)) : tProfile φ p κ c d x y t = 0 := by
  refine truncMod_of_notMem ?_
  intro hmem
  have h1 := hmem.1
  have h2 := hmem.2
  rw [le_div_iff₀ hc] at h1
  rw [div_le_iff₀ hc] at h2
  exact h ⟨by linarith, by linarith⟩

theorem convex_tProfile_superlevel (hp : ∀ j, 0 ≤ p j) {κ c d x y : ℝ} (hκ : 0 < κ) (hc : c ≠ 0)
    (hxy : x ≤ y) (k : Fin n → ℤ)
    (hk : ∀ j, ∀ τ ∈ Ioo x y, τ - φ j - (k j : ℝ) * (2 * π) ∈ Ioo (-π) π)
    (hzx : bMod φ p x = 0) (hzy : bMod φ p y = 0) (s : ℝ) :
    Convex ℝ {t | s < tProfile φ p κ c d x y t} := by
  have hconv := convex_superlevel hp hκ hxy k hk hzx hzy s
  intro u hu v hv a b ha hb hab
  have h1 : (u - d) / c ∈ {θ | s < truncMod φ p κ x y θ} := hu
  have h2 : (v - d) / c ∈ {θ | s < truncMod φ p κ x y θ} := hv
  have h3 := hconv h1 h2 ha hb hab
  have hkey : a • ((u - d) / c) + b • ((v - d) / c) = (a • u + b • v - d) / c := by
    simp only [smul_eq_mul]
    field_simp
    linear_combination (-d) * hab
  rwa [hkey] at h3

/-- **The arc bound.** `arc_estimate_theta`, discharged for a real arc of the boundary profile. -/
theorem arc_bound (hp : ∀ j, 0 ≤ p j) {κ c d x y M : ℝ}
    (hκ : 0 < κ) (hc : 0 < c) (hxy : x ≤ y) (k : Fin n → ℤ)
    (hk : ∀ j, ∀ τ ∈ Ioo x y, τ - φ j - (k j : ℝ) * (2 * π) ∈ Ioo (-π) π)
    (hzx : bMod φ p x = 0) (hzy : bMod φ p y = 0)
    (hM0 : 0 ≤ M) (hM1 : M < 2) (hMb : ∀ t, tProfile φ p κ c d x y t ≤ M) :
    c⁻¹ * ((c * (y - x) - π) * Real.log 2)
      ≤ ∫ θ in x..y, Real.log ‖(2 : ℂ) - (truncMod φ p κ x y θ : ℂ)
          * Complex.exp (((c * θ + d : ℝ) : ℂ) * Complex.I)‖ := by
  classical
  set Ψ : ℝ → ℝ := tProfile φ p κ c d x y with hΨdef
  have hcont : Continuous Ψ := continuous_tProfile hp (ne_of_gt hc) hxy hzx hzy
  have hΨ0 : ∀ t, 0 ≤ Ψ t := fun t => tProfile_nonneg hp hκ.le c d x y t
  have hAB : c * x + d ≤ c * y + d := by nlinarith
  have hsupp : ∀ t, t ∉ Icc (c * x + d) (c * y + d) → Ψ t / 2 = 0 := by
    intro t ht
    rw [hΨdef, tProfile_support hc ht]
    ring
  have hquasi : ∀ s : ℝ, Convex ℝ {t | s < Ψ t / 2} := by
    intro s
    have h : Convex ℝ {t | 2 * s < tProfile φ p κ c d x y t} :=
      convex_tProfile_superlevel (d := d) hp hκ (ne_of_gt hc) hxy k hk hzx hzy (2 * s)
    have hset : {t | s < Ψ t / 2} = {t | 2 * s < Ψ t} := by
      ext t
      simp only [Set.mem_setOf_eq]
      constructor <;> intro h' <;> linarith
    rw [hset]
    exact h
  -- choose the endpoints of each super-level interval
  have hex : ∀ s : ℝ, ∃ ab : ℝ × ℝ, 0 < s →
      ({t | s < Ψ t / 2} = Ioo ab.1 ab.2 ∧ c * x + d ≤ ab.1 ∧ ab.1 ≤ ab.2
        ∧ ab.2 ≤ c * y + d) := by
    intro s
    rcases le_or_gt s 0 with hs | hs
    · exact ⟨(0, 0), fun hc' => absurd hc' (not_lt.mpr hs)⟩
    · obtain ⟨A', B', h1, h2, h3, h4⟩ :=
        LeanEval.BoundaryProfile.level_set_Ioo hAB (hcont.div_const 2) hsupp hquasi hs
      exact ⟨(A', B'), fun _ => ⟨h1, h2, h3, h4⟩⟩
  choose ab hab using hex
  refine LeanEval.Transplant.arc_estimate_theta (Ψ := Ψ) (a := fun s => (ab s).1)
    (b := fun s => (ab s).2) hc hxy hcont.measurable hM0 hM1 hΨ0 hMb ?_ ?_ ?_
  · exact fun s hs => (hab s hs.1).1
  · exact fun s hs => ⟨(hab s hs.1).2.1, (hab s hs.1).2.2.1, (hab s hs.1).2.2.2⟩
  · intro θ
    rw [hΨdef, tProfile_apply (ne_of_gt hc)]

/-- **The arc bound for the global integrand.** On the arc the truncation is the modulus and the
argument is the affine map, so the arc estimate applies to the single function that will be summed
over all arcs. -/
theorem arc_bound_global (hp : ∀ j, 0 ≤ p j) {κ c d x y M : ℝ}
    (hκ : 0 < κ) (hc : 0 < c) (hxy : x ≤ y) (k : Fin n → ℤ)
    (hk : ∀ j, ∀ τ ∈ Ioo x y, τ - φ j - (k j : ℝ) * (2 * π) ∈ Ioo (-π) π)
    (hzx : bMod φ p x = 0) (hzy : bMod φ p y = 0)
    (hM0 : 0 ≤ M) (hM1 : M < 2) (hMb : ∀ t, tProfile φ p κ c d x y t ≤ M)
    (hbarg : ∀ θ ∈ Ioo x y, LeanEval.CircleBoundary.bArg φ p θ = c * θ + d) :
    c⁻¹ * ((c * (y - x) - π) * Real.log 2)
      ≤ ∫ θ in x..y, Real.log ‖(2 : ℂ) - ((κ * bMod φ p θ : ℝ) : ℂ)
          * Complex.exp (((LeanEval.CircleBoundary.bArg φ p θ : ℝ) : ℂ) * Complex.I)‖ := by
  have hcongr : (∫ θ in x..y, Real.log ‖(2 : ℂ) - ((κ * bMod φ p θ : ℝ) : ℂ)
        * Complex.exp (((LeanEval.CircleBoundary.bArg φ p θ : ℝ) : ℂ) * Complex.I)‖)
      = ∫ θ in x..y, Real.log ‖(2 : ℂ) - (truncMod φ p κ x y θ : ℂ)
          * Complex.exp (((c * θ + d : ℝ) : ℂ) * Complex.I)‖ := by
    refine intervalIntegral.integral_congr_ae ?_
    have hnull : ({y} : Set ℝ)ᶜ ∈ MeasureTheory.ae MeasureTheory.volume :=
      MeasureTheory.compl_mem_ae_iff.mpr (MeasureTheory.measure_singleton y)
    filter_upwards [hnull] with θ hθ hθI
    rw [Set.uIoc_of_le hxy] at hθI
    have hmem : θ ∈ Ioo x y := ⟨hθI.1, lt_of_le_of_ne hθI.2 hθ⟩
    rw [truncMod_of_mem ⟨le_of_lt hmem.1, le_of_lt hmem.2⟩, hbarg θ hmem]
  rw [hcongr]
  exact arc_bound hp hκ hc hxy k hk hzx hzy hM0 hM1 hMb

/-! ### The total bound

Given a partition of one turn of the circle into arcs whose endpoints are antipodes and whose
interiors avoid them, the arc estimates sum to `≥ 0`. This is fedja's conclusion, with the arc
geometry taken as a hypothesis — the construction of the partition from the points is separate
bookkeeping.
-/

/-- The global integrand. -/
noncomputable def gInt (φ p : Fin n → ℝ) (κ : ℝ) (θ : ℝ) : ℝ :=
  Real.log ‖(2 : ℂ) - ((κ * bMod φ p θ : ℝ) : ℂ)
    * Complex.exp (((LeanEval.CircleBoundary.bArg φ p θ : ℝ) : ℂ) * Complex.I)‖

/-- **The total bound.** -/
theorem total_bound (hp : ∀ j, 0 ≤ p j) {κ : ℝ} (hκ : 0 < κ)
    {m nw : ℕ} (hnw : 0 < nw) (hmn : m ≤ nw)
    {c : ℝ} (hcw : c = (nw : ℝ) / 2)
    (τ : ℕ → ℝ) (htot : τ m - τ 0 = 2 * π)
    (kk : ℕ → Fin n → ℤ) (dd : ℕ → ℝ)
    (hmono : ∀ k < m, τ k ≤ τ (k + 1))
    (hk : ∀ k < m, ∀ j, ∀ ε ∈ Ioo (τ k) (τ (k + 1)),
            ε - φ j - (kk k j : ℝ) * (2 * π) ∈ Ioo (-π) π)
    (hz : ∀ k, k ≤ m → bMod φ p (τ k) = 0)
    (hbarg : ∀ k < m, ∀ θ ∈ Ioo (τ k) (τ (k + 1)),
            LeanEval.CircleBoundary.bArg φ p θ = c * θ + dd k)
    {M : ℝ} (hM0 : 0 ≤ M) (hM1 : M < 2)
    (hMb : ∀ k, k < m → ∀ t, tProfile φ p κ c (dd k) (τ k) (τ (k + 1)) t ≤ M)
    (hint : ∀ k < m, IntervalIntegrable (gInt φ p κ) volume (τ k) (τ (k + 1))) :
    0 ≤ ∫ θ in (τ 0)..(τ m), gInt φ p κ θ := by
  have hcpos : 0 < c := by
    rw [hcw]
    have : (0 : ℝ) < (nw : ℝ) := by exact_mod_cast hnw
    linarith
  refine LeanEval.Transplant.sum_arc_bounds hnw hmn τ (gInt φ p κ) htot hint fun k hkm => ?_
  have harc := arc_bound_global (φ := φ) (p := p) hp hκ hcpos (hmono k hkm) (kk k)
    (hk k hkm) (hz k (le_of_lt hkm)) (hz (k + 1) hkm) hM0 hM1 (hMb k hkm) (hbarg k hkm)
  have hceq : c⁻¹ = 2 / (nw : ℝ) := by
    rw [hcw]
    field_simp
  rw [hceq] at harc
  have hshape : 2 / (nw : ℝ) * (((nw : ℝ) / 2) * (τ (k + 1) - τ k) - π) * Real.log 2
      = 2 / (nw : ℝ) * ((c * (τ (k + 1) - τ k) - π) * Real.log 2) := by
    rw [hcw]
    ring
  rw [hshape]
  exact harc

end LeanEval.TruncProfile
