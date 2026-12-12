import Mathlib

/-!
# Definitions for the doubled liar in product semantics (no theorems here)

Sentence `σ ≡ ¬(coin_p ⊗ Tσ ⊗ Tσ)`, read with strong conjunction `x ⊗ y = x * y`,
negation `1 - x` and a constant `coin_p` of value `p`. See `explore/MANDELBROT-LIAR.md`.

This file is shared by the statement file `Challenge/ProductLiar.lean` and the proof file
`GodelMonodromy/ProductLiar.lean`, so both talk about literally the same objects.
A human auditor should read every line of it.
-/

namespace GodelMonodromy.ProductLiar

/-- One revision step of the doubled liar with bias `p`: the new value of `σ` is
`1 - p x²` when the old value is `x`. -/
def f (p x : ℝ) : ℝ := 1 - p * x ^ 2

/-- Two revision steps: `g p x = f p (f p x)`. -/
def g (p : ℝ) (x : ℝ) : ℝ := f p (f p x)

/-- `A p x = p x² + x - 1`. Its zeros are exactly the fixed points of `f p`
(the static, "consistent" values of `σ`). -/
def A (p x : ℝ) : ℝ := p * x ^ 2 + x - 1

/-- `B p x = p² x² - p x + 1 - p`. Its zeros are the two points of the 2-cycle of `f p`
(real only when `p ≥ 3/4`). -/
def B (p x : ℝ) : ℝ := p ^ 2 * x ^ 2 - p * x + 1 - p

/-- The even revision stages starting from `x₀`: `ev p x₀ n = g p` applied `n` times to `x₀`,
i.e. the value of `σ` after `2n` revision steps. -/
def ev (p x₀ : ℝ) (n : ℕ) : ℝ := (g p)^[n] x₀

end GodelMonodromy.ProductLiar
