import Mathlib
import GodelMonodromy.Defs.ProductLiar

/-!
# Challenge (statements only): the doubled liar in product semantics

Frozen statements. Every proof here is `sorry` on purpose; the proofs live in
`GodelMonodromy/ProductLiar.lean` and `lake comparator` checks that each proof there has
exactly the type written here (see `comparator.json`). Definitions come from
`GodelMonodromy/Defs/ProductLiar.lean`.
Do not edit during a proving session: `scripts/check_frozen.sh` compares hashes.

Plain-language reading (σ ≡ ¬(coin_p ⊗ Tσ ⊗ Tσ), one revision step `x ↦ 1 - p x²`):
-/

namespace GodelMonodromy.ProductLiar

open Filter Topology Set

/-- With `z = -p x`, one revision step becomes `z ↦ z² + c` with `c = -p`
(the real Mandelbrot family). -/
theorem conj (p x : ℝ) : -p * f p x = (-p * x) ^ 2 + (-p) := by sorry

/-- Two revision steps minus the identity factor as `-(A)·(B)`. -/
theorem two_step (p x : ℝ) : g p x - x = -(A p x) * (B p x) := by sorry

/-- The static values of `σ` (fixed points of one step) are exactly the zeros of `A`. -/
theorem f_fixed_iff (p x : ℝ) : f p x = x ↔ A p x = 0 := by sorry

/-- At `p = 1`, false goes to true and true goes to false: the Boolean liar cycle. -/
theorem boolean_cycle : f 1 0 = 1 ∧ f 1 1 = 0 := by sorry

/-- For `0 ≤ p ≤ 1` and any start `x₀ ∈ [0,1]`, the even revision stages converge to some
`L ∈ [0,1]` that is fixed by two steps (so `A L · B L = 0`). -/
theorem even_converge {p x₀ : ℝ} (hp0 : 0 ≤ p) (hp1 : p ≤ 1) (hx : x₀ ∈ Icc (0:ℝ) 1) :
    ∃ L ∈ Icc (0:ℝ) 1, Tendsto (ev p x₀) atTop (𝓝 L) ∧ g p L = L ∧ A p L * B p L = 0 := by
  sorry

/-- For `0 ≤ p ≤ 3/4`, the even stages converge to a static value of `σ`
(a fixed point of one step), from every start in `[0,1]`. -/
theorem below_threshold {p x₀ : ℝ} (hp0 : 0 ≤ p) (hp : p ≤ 3/4) (hx : x₀ ∈ Icc (0:ℝ) 1) :
    ∃ L ∈ Icc (0:ℝ) 1, Tendsto (ev p x₀) atTop (𝓝 L) ∧ f p L = L := by
  sorry

/-- For `3/4 < p ≤ 1` and any start in `[0,1]` that is not itself static, the even stages
converge to a point `L` of a genuine 2-cycle: `B L = 0`, `L` is not static, `f L ≠ L`,
and `f (f L) = L`. So `σ` oscillates forever. -/
theorem above_threshold {p x₀ : ℝ} (hp : 3/4 < p) (hp1 : p ≤ 1) (hx : x₀ ∈ Icc (0:ℝ) 1)
    (hx₀ : A p x₀ ≠ 0) :
    ∃ L ∈ Icc (0:ℝ) 1, Tendsto (ev p x₀) atTop (𝓝 L) ∧ B p L = 0 ∧ A p L ≠ 0 ∧ f p L ≠ L ∧
      f p (f p L) = L := by
  sorry

/-- At `p = 1`, from any start `x₀ ∈ [0,1]` with `x₀² + x₀ < 1` (below `1/φ`), the even stages
tend to `0` (false) and the odd stages to `1` (true). -/
theorem classical_liar_low {x₀ : ℝ} (hx : x₀ ∈ Icc (0:ℝ) 1) (hlow : x₀ ^ 2 + x₀ < 1) :
    Tendsto (ev 1 x₀) atTop (𝓝 0) ∧ Tendsto (f 1 ∘ ev 1 x₀) atTop (𝓝 1) := by
  sorry

/-- At `p = 1`, from any start `x₀ ∈ [0,1]` with `x₀² + x₀ > 1` (above `1/φ`), the even stages
tend to `1` (true) and the odd stages to `0` (false). -/
theorem classical_liar_high {x₀ : ℝ} (hx : x₀ ∈ Icc (0:ℝ) 1) (hhigh : 1 < x₀ ^ 2 + x₀) :
    Tendsto (ev 1 x₀) atTop (𝓝 1) ∧ Tendsto (f 1 ∘ ev 1 x₀) atTop (𝓝 0) := by
  sorry

end GodelMonodromy.ProductLiar
