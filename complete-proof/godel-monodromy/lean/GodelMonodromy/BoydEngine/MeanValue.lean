/-
Lean agent B (AI-written, 12 Dec 2026, unrefereed).  The mean-value form used by `unified/engine.py`
(`mean_value_up`) and by `schur_rig3.enclose`:

    f(v) ≤ f(mid) + ∑ᵢ Gᵢ |vᵢ − midᵢ|        for every v in the box,

whenever f is differentiable on the box and every partial derivative is bounded in absolute value by Gᵢ on the
whole box.  In the code, Gᵢ is the magnitude of the Arb ball `grad_i(B)` produced by forward-mode differentiation
over the box, and |vᵢ − midᵢ| ≤ rᵢ, the box radius; `m + g * arb(0, r)` encloses f(mid) + gᵢ [−rᵢ, rᵢ].
What remains a hypothesis is only that the ball arithmetic encloses (value at mid, partial derivatives on the box):
`ArbEnclosure` in LEAN-B.md.
-/
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Analysis.Calculus.FDeriv.Comp
import Mathlib.Analysis.Calculus.FDeriv.Add
import Mathlib.Analysis.Calculus.FDeriv.Mul
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

namespace BoydEngine.MeanValue

open Finset

variable {n : ℕ}

/-- **Mean-value form.**  `box` is any convex set (the engine's boxes are products of closed intervals). -/
theorem mean_value_up (f : (Fin n → ℝ) → ℝ) (f' : (Fin n → ℝ) → (Fin n → ℝ) →L[ℝ] ℝ) (box : Set (Fin n → ℝ))
    (hconv : Convex ℝ box) (hf : ∀ p ∈ box, HasFDerivAt f (f' p) p) (G : Fin n → ℝ)
    (hG : ∀ p ∈ box, ∀ i, |f' p (Pi.single i 1)| ≤ G i)
    (mid v : Fin n → ℝ) (hmid : mid ∈ box) (hv : v ∈ box) :
    f v ≤ f mid + ∑ i, G i * |v i - mid i| := by
  -- g t = f (mid + t (v − mid)) on [0, 1]
  set w : Fin n → ℝ := v - mid with hw
  let γ : ℝ → (Fin n → ℝ) := fun t => mid + t • w
  have hγmem : ∀ t ∈ Set.Icc (0 : ℝ) 1, γ t ∈ box := by
    intro t ht
    have : γ t = (1 - t) • mid + t • v := by
      funext i; simp only [γ, hw, Pi.add_apply, Pi.smul_apply, Pi.sub_apply, smul_eq_mul]; ring
    rw [this]; exact hconv hmid hv (by linarith [ht.2]) ht.1 (by ring)
  have hγd : ∀ t, HasDerivAt γ w t := by
    intro t
    have := ((hasDerivAt_id t).smul_const w)
    simpa [γ] using this.const_add mid
  have hgd : ∀ t ∈ Set.Icc (0 : ℝ) 1, HasDerivAt (f ∘ γ) (f' (γ t) w) t := by
    intro t ht
    exact (hf (γ t) (hγmem t ht)).comp_hasDerivAt t (hγd t)
  -- the derivative is bounded by ∑ Gᵢ |wᵢ|
  have hbound : ∀ t ∈ Set.Icc (0 : ℝ) 1, f' (γ t) w ≤ ∑ i, G i * |w i| := by
    intro t ht
    have hwdec : w = ∑ i, w i • (Pi.single i (1 : ℝ) : Fin n → ℝ) := by
      funext j; simp [Finset.sum_apply, Pi.single_apply]
    have : f' (γ t) w = ∑ i, w i * f' (γ t) (Pi.single i 1) := by
      conv_lhs => rw [hwdec]
      rw [map_sum]; apply sum_congr rfl; intro i _; rw [map_smul, smul_eq_mul]
    rw [this]
    apply sum_le_sum; intro i _
    calc w i * f' (γ t) (Pi.single i 1) ≤ |w i * f' (γ t) (Pi.single i 1)| := le_abs_self _
      _ = |w i| * |f' (γ t) (Pi.single i 1)| := abs_mul _ _
      _ ≤ |w i| * G i := mul_le_mul_of_nonneg_left (hG _ (hγmem t ht) i) (abs_nonneg _)
      _ = G i * |w i| := mul_comm _ _
  -- mean value inequality on [0, 1]
  have hcont : ContinuousOn (f ∘ γ) (Set.Icc 0 1) := fun t ht => (hgd t ht).continuousAt.continuousWithinAt
  have hderiv : ∀ t ∈ Set.Ico (0 : ℝ) 1, HasDerivWithinAt (f ∘ γ) (f' (γ t) w) (Set.Ici t) t :=
    fun t ht => (hgd t (Set.Ico_subset_Icc_self ht)).hasDerivWithinAt
  have hBd : ∀ t : ℝ, HasDerivAt (fun t => (f ∘ γ) 0 + t * ∑ i, G i * |w i|) (∑ i, G i * |w i|) t := by
    intro t
    simpa using ((hasDerivAt_id t).mul_const (∑ i, G i * |w i|)).const_add ((f ∘ γ) 0)
  have key := image_le_of_deriv_right_le_deriv_boundary (a := 0) (b := 1) (f := f ∘ γ)
    (B := fun t => (f ∘ γ) 0 + t * ∑ i, G i * |w i|) (B' := fun _ => ∑ i, G i * |w i|)
    hcont hderiv (by simp) (fun t _ => (hBd t).continuousAt.continuousWithinAt)
    (fun t _ => (hBd t).hasDerivWithinAt)
    (fun t ht => hbound t (Set.Ico_subset_Icc_self ht))
  have h1 := key (Set.right_mem_Icc.mpr zero_le_one)
  have hγ1 : γ 1 = v := by funext i; simp [γ, hw]
  have hγ0 : γ 0 = mid := by funext i; simp [γ]
  simp only [Function.comp_apply, hγ1, hγ0, one_mul] at h1
  exact h1

end BoydEngine.MeanValue
