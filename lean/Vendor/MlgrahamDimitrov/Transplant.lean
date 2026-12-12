-- Vendored from github.com/mlgraham/lean-eval-dimitrov-submission, commit 661e66a9 (2026-08-27),
-- file dimitrov/Submission/Transplant.lean. Apache License 2.0 (see LICENSE in this folder).
-- Changes: import paths Submission.* -> Vendor.MlgrahamDimitrov.*; port fixes for Lean 4.36 are marked PORT.
import Mathlib
import Vendor.MlgrahamDimitrov.LayerCake

/-!
# The transplant

fedja's estimate is applied arc by arc, in the variable `t = arg f`. Two conversions are needed to
get there from the circle:

* the **normalisation**: `observation_sharp` is stated for `1 − u e^{it}` with `u ∈ [0,1)`, while the
  circle integral carries `2 − Ψ e^{it}` with `Ψ ∈ [0,2)`. The two differ by `log 2` per unit
  length, which is exactly why the observation reads `≥ log 2 · (|I| − π)`;
* the **change of variables**: on each arc `arg f` is affine in `θ` with slope `n/2`, so the arc
  integral is `2/n` times an integral in `t`.
-/

open Complex Real MeasureTheory

namespace LeanEval.Transplant

open LeanEval.LayerCake LeanEval.ArgBound

/-- **The arc estimate.** In the `2 − Ψ e^{it}` normalisation the observation reads
`≥ (|I| − π) log 2`. -/
theorem arc_estimate {Ψ : ℝ → ℝ} {A B M : ℝ} {a b : ℝ → ℝ}
    (hΨ : Measurable Ψ) (hAB : A ≤ B) (hM0 : 0 ≤ M) (hM1 : M < 2)
    (hΨ0 : ∀ t, 0 ≤ Ψ t) (hΨM : ∀ t, Ψ t ≤ M)
    (hlevel : ∀ s ∈ Set.Ioo (0 : ℝ) (M / 2), {t | s < Ψ t / 2} = Set.Ioo (a s) (b s))
    (hsub : ∀ s ∈ Set.Ioo (0 : ℝ) (M / 2), A ≤ a s ∧ a s ≤ b s ∧ b s ≤ B) :
    (B - A - π) * Real.log 2
      ≤ ∫ t in A..B, Real.log ‖(2 : ℂ) - (Ψ t : ℂ) * Complex.exp ((t : ℂ) * Complex.I)‖ := by
  set u : ℝ → ℝ := fun t => Ψ t / 2 with hu
  have humeas : Measurable u := hΨ.div_const 2
  have hu0 : ∀ t, 0 ≤ u t := fun t => by simp only [hu]; linarith [hΨ0 t]
  have huM : ∀ t, u t ≤ M / 2 := fun t => by simp only [hu]; linarith [hΨM t]
  have hM20 : (0 : ℝ) ≤ M / 2 := by linarith
  have hM21 : M / 2 < 1 := by linarith
  -- the pointwise normalisation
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
  have hobs := observation_sharp humeas hAB hM20 hM21 hu0 huM hlevel hsub
  nlinarith [hobs, Real.log_nonneg (by norm_num : (1 : ℝ) ≤ 2)]

/-! ### The change of variables on one arc -/

theorem integral_comp_affine {G : ℝ → ℝ} {c : ℝ} (hc : c ≠ 0) (d α β : ℝ) :
    (∫ θ in α..β, G (c * θ + d)) = c⁻¹ * ∫ t in (c * α + d)..(c * β + d), G t := by
  rw [intervalIntegral.integral_comp_mul_add (f := G) hc d, smul_eq_mul]

/-- **The per-arc estimate, read in the circle variable.** On an arc where the argument is the
affine map `θ ↦ cθ + d` with `c > 0`, the arc integral is bounded below by
`c⁻¹ · (length of the image interval − π) · log 2`. -/
theorem arc_estimate_theta {Φ Ψ : ℝ → ℝ} {c d α β M : ℝ} {a b : ℝ → ℝ}
    (hc : 0 < c) (hαβ : α ≤ β)
    (hΨ : Measurable Ψ) (hM0 : 0 ≤ M) (hM1 : M < 2)
    (hΨ0 : ∀ t, 0 ≤ Ψ t) (hΨM : ∀ t, Ψ t ≤ M)
    (hlevel : ∀ s ∈ Set.Ioo (0 : ℝ) (M / 2), {t | s < Ψ t / 2} = Set.Ioo (a s) (b s))
    (hsub : ∀ s ∈ Set.Ioo (0 : ℝ) (M / 2),
      c * α + d ≤ a s ∧ a s ≤ b s ∧ b s ≤ c * β + d)
    (hΦ : ∀ θ, Φ θ = Ψ (c * θ + d)) :
    c⁻¹ * ((c * (β - α) - π) * Real.log 2)
      ≤ ∫ θ in α..β, Real.log ‖(2 : ℂ) - (Φ θ : ℂ)
          * Complex.exp (((c * θ + d : ℝ) : ℂ) * Complex.I)‖ := by
  have hAB : c * α + d ≤ c * β + d := by nlinarith
  have hkey := arc_estimate hΨ hAB hM0 hM1 hΨ0 hΨM hlevel hsub
  have hsub' : (∫ θ in α..β, Real.log ‖(2 : ℂ) - (Φ θ : ℂ)
        * Complex.exp (((c * θ + d : ℝ) : ℂ) * Complex.I)‖)
      = c⁻¹ * ∫ t in (c * α + d)..(c * β + d),
          Real.log ‖(2 : ℂ) - (Ψ t : ℂ) * Complex.exp ((t : ℂ) * Complex.I)‖ := by
    rw [← integral_comp_affine (G := fun t => Real.log ‖(2 : ℂ) - (Ψ t : ℂ)
      * Complex.exp ((t : ℂ) * Complex.I)‖) (ne_of_gt hc) d α β]
    exact intervalIntegral.integral_congr fun θ _ => by rw [hΦ θ]
  rw [hsub']
  have hlen : c * β + d - (c * α + d) = c * (β - α) := by ring
  rw [hlen] at hkey
  exact mul_le_mul_of_nonneg_left hkey (by positivity)

/-! ### Summing the arcs

The arithmetic that makes fedja's argument close: each arc of length `Δₖ` maps to an interval of
length `(n/2)Δₖ`, and contributes at least `(2/n)·((n/2)Δₖ − π)·log 2`. Summing over the `n` arcs,
the lengths telescope to `2π`, so the total is

  `(2/n)·((n/2)·2π − nπ)·log 2 = 0` .

Exactly zero — which is why the constant `2` in Konyagin–Lev has no slack.
-/

theorem sum_arc_bounds {m n : ℕ} (hn : 0 < n) (hmn : m ≤ n) (τ : ℕ → ℝ) (F : ℝ → ℝ)
    (htotal : τ m - τ 0 = 2 * π)
    (hint : ∀ k < m, IntervalIntegrable F volume (τ k) (τ (k + 1)))
    (harc : ∀ k < m, 2 / (n : ℝ) * (((n : ℝ) / 2) * (τ (k + 1) - τ k) - π) * Real.log 2
              ≤ ∫ θ in (τ k)..(τ (k + 1)), F θ) :
    0 ≤ ∫ θ in (τ 0)..(τ m), F θ := by
  have hnR : (0 : ℝ) < (n : ℝ) := by exact_mod_cast hn
  have hmR : (m : ℝ) ≤ (n : ℝ) := by exact_mod_cast hmn
  rw [← intervalIntegral.sum_integral_adjacent_intervals hint]
  have hteles : ∑ k ∈ Finset.range m, (τ (k + 1) - τ k) = τ m - τ 0 := Finset.sum_range_sub τ m
  have hexp : ∀ k : ℕ, 2 / (n : ℝ) * (((n : ℝ) / 2) * (τ (k + 1) - τ k) - π) * Real.log 2
      = Real.log 2 * (τ (k + 1) - τ k) - 2 * π * Real.log 2 / (n : ℝ) := by
    intro k
    field_simp
  have hsum : 0 ≤ ∑ k ∈ Finset.range m,
      (2 / (n : ℝ) * (((n : ℝ) / 2) * (τ (k + 1) - τ k) - π) * Real.log 2) := by
    rw [Finset.sum_congr rfl fun k _ => hexp k, Finset.sum_sub_distrib, ← Finset.mul_sum,
      hteles, htotal, Finset.sum_const, Finset.card_range, nsmul_eq_mul]
    have hlog : 0 ≤ Real.log 2 := Real.log_nonneg (by norm_num)
    have hkey : Real.log 2 * (2 * π) - (m : ℝ) * (2 * π * Real.log 2 / (n : ℝ))
        = 2 * π * Real.log 2 * (1 - (m : ℝ) / (n : ℝ)) := by
      field_simp
    rw [hkey]
    have hfrac : (m : ℝ) / (n : ℝ) ≤ 1 := by
      rw [div_le_one hnR]
      exact hmR
    have hpi : 0 < π := Real.pi_pos
    have h1 : (0 : ℝ) ≤ 2 * π * Real.log 2 :=
      mul_nonneg (by linarith) hlog
    have h2 : (0 : ℝ) ≤ 1 - (m : ℝ) / (n : ℝ) := by linarith
    exact mul_nonneg h1 h2
  calc (0 : ℝ)
      ≤ ∑ k ∈ Finset.range m,
          (2 / (n : ℝ) * (((n : ℝ) / 2) * (τ (k + 1) - τ k) - π) * Real.log 2) := hsum
    _ ≤ ∑ k ∈ Finset.range m, ∫ θ in (τ k)..(τ (k + 1)), F θ :=
        Finset.sum_le_sum fun k hk => harc k (Finset.mem_range.mp hk)

end LeanEval.Transplant
