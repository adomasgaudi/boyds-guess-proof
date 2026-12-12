import Mathlib
import Vendor.MlgrahamDimitrov.TruncProfile

/-!
# Theorem J, step 1: per-arc caps in fedja's arc estimate

The vendored proof of Konyagin–Lev (`Vendor/MlgrahamDimitrov`, Apache-2.0, from
github.com/mlgraham/lean-eval-dimitrov-submission) charges every arc the sharp constant
`π log 2` through `LayerCake.observation_sharp`. Here each arc gets its own cap `M k`, and is
charged `m(M k / 2) = ∫₀^{M k/2} (2/s)·arcsin s ds` through `LayerCake.observation` instead.

The lemmas below are the vendored `Transplant.arc_estimate`, `Transplant.arc_estimate_theta`,
`TruncProfile.arc_bound`, `TruncProfile.arc_bound_global` and `TruncProfile.total_bound`, with
that one change; their proofs follow the vendored ones line by line.
-/

open Complex Real MeasureTheory Set

namespace GodelMonodromy.TheoremJ

open LeanEval.LayerCake LeanEval.ArgBound LeanEval.CircleBoundary LeanEval.TruncProfile

/-- **Arc estimate with a cap.** For a unimodal profile `0 ≤ Ψ ≤ M < 2` on `[A, B]`,
`∫_A^B log‖2 − Ψ(t)e^{it}‖ dt ≥ (B − A)·log 2 − m(M/2)`, written with
`−m(ρ) = ∫₀^ρ −(2/s)·arcsin s ds`. (Vendored `arc_estimate` with `observation`.) -/
theorem arc_estimate_m {Ψ : ℝ → ℝ} {A B M : ℝ} {a b : ℝ → ℝ}
    (hΨ : Measurable Ψ) (hAB : A ≤ B) (hM0 : 0 ≤ M) (hM1 : M < 2)
    (hΨ0 : ∀ t, 0 ≤ Ψ t) (hΨM : ∀ t, Ψ t ≤ M)
    (hlevel : ∀ s ∈ Set.Ioo (0 : ℝ) (M / 2), {t | s < Ψ t / 2} = Set.Ioo (a s) (b s))
    (hsub : ∀ s ∈ Set.Ioo (0 : ℝ) (M / 2), A ≤ a s ∧ a s ≤ b s ∧ b s ≤ B) :
    (B - A) * Real.log 2 + ∫ s in (0 : ℝ)..(M / 2), -(2 / s * Real.arcsin s)
      ≤ ∫ t in A..B, Real.log ‖(2 : ℂ) - (Ψ t : ℂ) * Complex.exp ((t : ℂ) * Complex.I)‖ := by
  set u : ℝ → ℝ := fun t => Ψ t / 2 with hu
  have humeas : Measurable u := hΨ.div_const 2
  have hu0 : ∀ t, 0 ≤ u t := fun t => by simp only [hu]; linarith [hΨ0 t]
  have huM : ∀ t, u t ≤ M / 2 := fun t => by simp only [hu]; linarith [hΨM t]
  have hM20 : (0 : ℝ) ≤ M / 2 := by linarith
  have hM21 : M / 2 < 1 := by linarith
  have hpt : ∀ t : ℝ,
      Real.log ‖(2 : ℂ) - (Ψ t : ℂ) * Complex.exp ((t : ℂ) * Complex.I)‖
        = Real.log 2 + Real.log ‖(1 : ℂ) - (u t : ℂ) * Complex.exp ((t : ℂ) * Complex.I)‖ := by
    intro t
    have hfac : (2 : ℂ) - (Ψ t : ℂ) * Complex.exp ((t : ℂ) * Complex.I)
        = 2 * ((1 : ℂ) - (u t : ℂ) * Complex.exp ((t : ℂ) * Complex.I)) := by
      simp only [hu]
      push_cast
      ring
    have hpos : 0 < ‖(1 : ℂ) - (u t : ℂ) * Complex.exp ((t : ℂ) * Complex.I)‖ :=
      norm_pos (hu0 t) (lt_of_le_of_lt (huM t) hM21) t
    rw [hfac, norm_mul, show ‖(2 : ℂ)‖ = 2 by norm_num,
      Real.log_mul two_ne_zero (ne_of_gt hpos)]
  rw [intervalIntegral.integral_congr (fun t _ => hpt t)]
  have hint : IntervalIntegrable
      (fun t => Real.log ‖(1 : ℂ) - (u t : ℂ) * Complex.exp ((t : ℂ) * Complex.I)‖)
      volume A B :=
    intervalIntegrable_logNorm humeas hAB hM20 hM21 hu0 huM
  rw [intervalIntegral.integral_add intervalIntegrable_const hint,
    intervalIntegral.integral_const, smul_eq_mul]
  have hobs := observation humeas hAB hM20 hM21 hu0 huM hlevel hsub
  linarith

/-- **Arc estimate with a cap, in the circle variable.** On an arc where the argument is
`θ ↦ cθ + d`, `c > 0`, the arc integral is at least `c⁻¹·(c·(β − α)·log 2 − m(M/2))`. -/
theorem arc_estimate_theta_m {Φ Ψ : ℝ → ℝ} {c d α β M : ℝ} {a b : ℝ → ℝ}
    (hc : 0 < c) (hαβ : α ≤ β)
    (hΨ : Measurable Ψ) (hM0 : 0 ≤ M) (hM1 : M < 2)
    (hΨ0 : ∀ t, 0 ≤ Ψ t) (hΨM : ∀ t, Ψ t ≤ M)
    (hlevel : ∀ s ∈ Set.Ioo (0 : ℝ) (M / 2), {t | s < Ψ t / 2} = Set.Ioo (a s) (b s))
    (hsub : ∀ s ∈ Set.Ioo (0 : ℝ) (M / 2),
      c * α + d ≤ a s ∧ a s ≤ b s ∧ b s ≤ c * β + d)
    (hΦ : ∀ θ, Φ θ = Ψ (c * θ + d)) :
    c⁻¹ * (c * (β - α) * Real.log 2 + ∫ s in (0 : ℝ)..(M / 2), -(2 / s * Real.arcsin s))
      ≤ ∫ θ in α..β, Real.log ‖(2 : ℂ) - (Φ θ : ℂ)
          * Complex.exp (((c * θ + d : ℝ) : ℂ) * Complex.I)‖ := by
  have hAB : c * α + d ≤ c * β + d := by nlinarith
  have hkey := arc_estimate_m hΨ hAB hM0 hM1 hΨ0 hΨM hlevel hsub
  have hsub' : (∫ θ in α..β, Real.log ‖(2 : ℂ) - (Φ θ : ℂ)
        * Complex.exp (((c * θ + d : ℝ) : ℂ) * Complex.I)‖)
      = c⁻¹ * ∫ t in (c * α + d)..(c * β + d),
          Real.log ‖(2 : ℂ) - (Ψ t : ℂ) * Complex.exp ((t : ℂ) * Complex.I)‖ := by
    rw [← LeanEval.Transplant.integral_comp_affine (G := fun t => Real.log ‖(2 : ℂ) - (Ψ t : ℂ)
      * Complex.exp ((t : ℂ) * Complex.I)‖) (ne_of_gt hc) d α β]
    exact intervalIntegral.integral_congr fun θ _ => by rw [hΦ θ]
  rw [hsub']
  have hlen : c * β + d - (c * α + d) = c * (β - α) := by ring
  rw [hlen] at hkey
  exact mul_le_mul_of_nonneg_left hkey (by positivity)

variable {n : ℕ} {φ p : Fin n → ℝ}

/-- **Arc bound with a cap** (vendored `TruncProfile.arc_bound`, charging `m(M/2)`). -/
theorem arc_bound_m (hp : ∀ j, 0 ≤ p j) {κ c d x y M : ℝ}
    (hκ : 0 < κ) (hc : 0 < c) (hxy : x ≤ y) (k : Fin n → ℤ)
    (hk : ∀ j, ∀ τ ∈ Ioo x y, τ - φ j - (k j : ℝ) * (2 * π) ∈ Ioo (-π) π)
    (hzx : bMod φ p x = 0) (hzy : bMod φ p y = 0)
    (hM0 : 0 ≤ M) (hM1 : M < 2) (hMb : ∀ t, tProfile φ p κ c d x y t ≤ M) :
    c⁻¹ * (c * (y - x) * Real.log 2 + ∫ s in (0 : ℝ)..(M / 2), -(2 / s * Real.arcsin s))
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
  refine arc_estimate_theta_m (Ψ := Ψ) (a := fun s => (ab s).1)
    (b := fun s => (ab s).2) hc hxy hcont.measurable hM0 hM1 hΨ0 hMb ?_ ?_ ?_
  · exact fun s hs => (hab s hs.1).1
  · exact fun s hs => ⟨(hab s hs.1).2.1, (hab s hs.1).2.2.1, (hab s hs.1).2.2.2⟩
  · intro θ
    rw [hΨdef, tProfile_apply (ne_of_gt hc)]

/-- **Arc bound with a cap, for the global integrand** `gInt` (vendored `arc_bound_global`). -/
theorem arc_bound_global_m (hp : ∀ j, 0 ≤ p j) {κ c d x y M : ℝ}
    (hκ : 0 < κ) (hc : 0 < c) (hxy : x ≤ y) (k : Fin n → ℤ)
    (hk : ∀ j, ∀ τ ∈ Ioo x y, τ - φ j - (k j : ℝ) * (2 * π) ∈ Ioo (-π) π)
    (hzx : bMod φ p x = 0) (hzy : bMod φ p y = 0)
    (hM0 : 0 ≤ M) (hM1 : M < 2) (hMb : ∀ t, tProfile φ p κ c d x y t ≤ M)
    (hbarg : ∀ θ ∈ Ioo x y, bArg φ p θ = c * θ + d) :
    c⁻¹ * (c * (y - x) * Real.log 2 + ∫ s in (0 : ℝ)..(M / 2), -(2 / s * Real.arcsin s))
      ≤ ∫ θ in x..y, gInt φ p κ θ := by
  have hcongr : (∫ θ in x..y, gInt φ p κ θ)
      = ∫ θ in x..y, Real.log ‖(2 : ℂ) - (truncMod φ p κ x y θ : ℂ)
          * Complex.exp (((c * θ + d : ℝ) : ℂ) * Complex.I)‖ := by
    refine intervalIntegral.integral_congr_ae ?_
    have hnull : ({y} : Set ℝ)ᶜ ∈ MeasureTheory.ae MeasureTheory.volume :=
      MeasureTheory.compl_mem_ae_iff.mpr (MeasureTheory.measure_singleton y)
    filter_upwards [hnull] with θ hθ hθI
    rw [Set.uIoc_of_le hxy] at hθI
    have hmem : θ ∈ Ioo x y := ⟨hθI.1, lt_of_le_of_ne hθI.2 hθ⟩
    rw [gInt, truncMod_of_mem ⟨le_of_lt hmem.1, le_of_lt hmem.2⟩, hbarg θ hmem]
  rw [hcongr]
  exact arc_bound_m hp hκ hc hxy k hk hzx hzy hM0 hM1 hMb

/-- **The total bound with one cap per arc.** Over arcs `[τ k, τ (k+1)]`, `k < m`, on which the
argument is affine of slope `c > 0` and the transplanted profile is at most `M k < 2`, the integral
of `gInt` is at least the sum of the per-arc charges `c⁻¹·(c·len_k·log 2 − m(M k/2))`.
(Vendored `total_bound`, which has a single cap and needs at most `2c` arcs.) -/
theorem total_bound_m (hp : ∀ j, 0 ≤ p j) {κ : ℝ} (hκ : 0 < κ) {m : ℕ} {c : ℝ} (hc : 0 < c)
    (τ : ℕ → ℝ) (kk : ℕ → Fin n → ℤ) (dd : ℕ → ℝ)
    (hmono : ∀ k < m, τ k ≤ τ (k + 1))
    (hk : ∀ k < m, ∀ j, ∀ ε ∈ Ioo (τ k) (τ (k + 1)),
            ε - φ j - (kk k j : ℝ) * (2 * π) ∈ Ioo (-π) π)
    (hz : ∀ k, k ≤ m → bMod φ p (τ k) = 0)
    (hbarg : ∀ k < m, ∀ θ ∈ Ioo (τ k) (τ (k + 1)), bArg φ p θ = c * θ + dd k)
    (M : ℕ → ℝ) (hM0 : ∀ k < m, 0 ≤ M k) (hM1 : ∀ k < m, M k < 2)
    (hMb : ∀ k < m, ∀ t, tProfile φ p κ c (dd k) (τ k) (τ (k + 1)) t ≤ M k)
    (hint : ∀ k < m, IntervalIntegrable (gInt φ p κ) volume (τ k) (τ (k + 1))) :
    ∑ k ∈ Finset.range m, c⁻¹ * (c * (τ (k + 1) - τ k) * Real.log 2
        + ∫ s in (0 : ℝ)..(M k / 2), -(2 / s * Real.arcsin s))
      ≤ ∫ θ in (τ 0)..(τ m), gInt φ p κ θ := by
  rw [← intervalIntegral.sum_integral_adjacent_intervals hint]
  refine Finset.sum_le_sum fun k hk' => ?_
  have hkm := Finset.mem_range.mp hk'
  exact arc_bound_global_m hp hκ hc (hmono k hkm) (kk k) (hk k hkm) (hz k hkm.le) (hz (k + 1) hkm)
    (hM0 k hkm) (hM1 k hkm) (hMb k hkm) (hbarg k hkm)

end GodelMonodromy.TheoremJ
