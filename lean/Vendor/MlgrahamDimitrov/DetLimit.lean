-- Vendored from github.com/mlgraham/lean-eval-dimitrov-submission, commit 661e66a9 (2026-08-27),
-- file dimitrov/Submission/DetLimit.lean. Apache License 2.0 (see LICENSE in this folder).
-- Changes: import paths Submission.* -> Vendor.MlgrahamDimitrov.*; port fixes for Lean 4.36 are marked PORT.
import Mathlib

/-!
# The determinant bound eventually drops below one

`DetDecay.norm_det_sq_le_closed` gives `‖det‖² ≤ (k·C²)^k · ρ^{k(k−1)}`. The exponent `k(k−1)` is
quadratic while the prefactor is only exponential, so for `ρ < 1` the bound tends to `0`. Written
with `k = n+1` the whole expression is a single `n+1`-st power,

  `((n+1)·C²·ρⁿ)^{n+1}` ,

whose base tends to `0`; so the bound is eventually `< 1`, which is what contradicts `1 ≤ |det|`
for an integer Hankel determinant.
-/

open Filter
open scoped Topology

namespace LeanEval.DetLimit

theorem tendsto_base {C ρ : ℝ} (hρ0 : 0 ≤ ρ) (hρ1 : ρ < 1) :
    Filter.Tendsto (fun n : ℕ => (((n : ℝ) + 1) * C ^ 2) * ρ ^ n) atTop (𝓝 0) := by
  have h1 : Filter.Tendsto (fun n : ℕ => (n : ℝ) * ρ ^ n) atTop (𝓝 0) :=
    tendsto_self_mul_const_pow_of_lt_one hρ0 hρ1
  have h2 : Filter.Tendsto (fun n : ℕ => ρ ^ n) atTop (𝓝 0) :=
    tendsto_pow_atTop_nhds_zero_of_lt_one hρ0 hρ1
  have h3 : Filter.Tendsto (fun n : ℕ => ((n : ℝ) * ρ ^ n + ρ ^ n)) atTop (𝓝 (0 + 0)) := h1.add h2
  rw [add_zero] at h3
  have h4 := h3.const_mul (C ^ 2)
  rw [mul_zero] at h4
  refine h4.congr fun n => ?_
  ring

/-- **The bound is eventually below one.** -/
theorem eventually_lt_one {C ρ : ℝ} (hρ0 : 0 ≤ ρ) (hρ1 : ρ < 1) (hC : 0 ≤ C) :
    ∃ n₀ : ℕ, ∀ n ≥ n₀,
      ((((n : ℕ) + 1 : ℕ) : ℝ) * C ^ 2) ^ (n + 1) * ρ ^ ((n + 1) * n) < 1 := by
  have hbase := tendsto_base (C := C) hρ0 hρ1
  have hev : ∀ᶠ (n : ℕ) in atTop, (((n : ℝ) + 1) * C ^ 2) * ρ ^ n < 1 := by
    have := hbase.eventually (eventually_lt_nhds (by norm_num : (0 : ℝ) < 1))
    exact this
  obtain ⟨n₀, hn₀⟩ := eventually_atTop.mp hev
  refine ⟨n₀, fun n hn => ?_⟩
  have hb0 : 0 ≤ (((n : ℝ) + 1) * C ^ 2) * ρ ^ n := by positivity
  have hb1 : (((n : ℝ) + 1) * C ^ 2) * ρ ^ n < 1 := hn₀ n hn
  have hpow : ((((n : ℝ) + 1) * C ^ 2) * ρ ^ n) ^ (n + 1) < 1 :=
    pow_lt_one₀ hb0 hb1 (Nat.succ_ne_zero n)
  have hrw : ((((n : ℝ) + 1) * C ^ 2) * ρ ^ n) ^ (n + 1)
      = ((((n : ℕ) + 1 : ℕ) : ℝ) * C ^ 2) ^ (n + 1) * ρ ^ ((n + 1) * n) := by
    rw [mul_pow, ← pow_mul]
    push_cast
    ring_nf
  rw [hrw] at hpow
  exact hpow

end LeanEval.DetLimit
