/-
Lean agent A (AI-written, 12 Dec 2026, unrefereed).
The analytic core of the certificate lemma (BOYD-F.md Lemma 5 / 10.1 step 3), in strip coordinates w = log z:
the maximum principle on the annulus  e^a ≤ |z| ≤ e^b  for  log|F(z)| + (harmonic) + β log|z|  becomes
  `strip_bound`: an entire H with ‖H‖ 2πi-periodic, ‖H‖ ≤ 1 on Re w = a and on Re w = b, has ‖H‖ ≤ 1 on the strip.
Proof: ‖H‖ is bounded on the strip (periodicity + compactness of a period rectangle), then Mathlib's
Phragmén–Lindelöf principle in a vertical strip (`PhragmenLindelof.vertical_strip`).
-/
import Mathlib.Analysis.Complex.PhragmenLindelof
import Mathlib.Analysis.Complex.ReImTopology

namespace BoydF345A.StripMax

open Complex Set Filter Asymptotics

/-- iterate the period: ‖H (w + k·2πi)‖ = ‖H w‖ for every integer k -/
theorem norm_periodic_int (H : ℂ → ℂ) (hper : ∀ w, ‖H (w + 2 * Real.pi * I)‖ = ‖H w‖) (k : ℤ) (w : ℂ) :
    ‖H (w + k * (2 * Real.pi * I))‖ = ‖H w‖ := by
  induction k using Int.induction_on generalizing w with
  | zero => simp
  | succ n ih =>
    have e : w + (((n : ℤ) + 1 : ℤ) : ℂ) * (2 * Real.pi * I)
        = (w + ((n : ℤ) : ℂ) * (2 * Real.pi * I)) + 2 * Real.pi * I := by push_cast; ring
    rw [e, hper, ih]
  | pred n ih =>
    have e : w + ((-(n : ℤ) - 1 : ℤ) : ℂ) * (2 * Real.pi * I) + 2 * Real.pi * I
        = w + ((-(n : ℤ) : ℤ) : ℂ) * (2 * Real.pi * I) := by push_cast; ring
    calc ‖H (w + ((-(n : ℤ) - 1 : ℤ) : ℂ) * (2 * Real.pi * I))‖
        = ‖H (w + ((-(n : ℤ) - 1 : ℤ) : ℂ) * (2 * Real.pi * I) + 2 * Real.pi * I)‖ := (hper _).symm
      _ = ‖H w‖ := by rw [e, ih]

/-- an entire function with 2πi-periodic norm is bounded on every closed vertical strip -/
theorem bounded_on_strip (H : ℂ → ℂ) (hH : Continuous H) (hper : ∀ w, ‖H (w + 2 * Real.pi * I)‖ = ‖H w‖)
    (a b : ℝ) : ∃ M, ∀ w : ℂ, a ≤ w.re → w.re ≤ b → ‖H w‖ ≤ M := by
  have hK : IsCompact (Icc a b ×ℂ Icc 0 (2 * Real.pi)) := isCompact_Icc.reProdIm isCompact_Icc
  obtain ⟨M, hM⟩ := hK.exists_bound_of_continuousOn hH.continuousOn
  refine ⟨M, fun w ha hb => ?_⟩
  have hpi : 0 < 2 * Real.pi := by positivity
  set k : ℤ := ⌊w.im / (2 * Real.pi)⌋
  set w' : ℂ := w + ((-k : ℤ) : ℂ) * (2 * Real.pi * I)
  have hw' : ‖H w'‖ = ‖H w‖ := norm_periodic_int H hper (-k) w
  rw [← hw']
  apply hM
  have hre : w'.re = w.re := by simp [w']
  have him : w'.im = w.im - k * (2 * Real.pi) := by simp [w']; ring
  refine ⟨?_, ?_⟩
  · simp only [Set.mem_preimage, Set.mem_Icc]; rw [hre]; exact ⟨ha, hb⟩
  · simp only [Set.mem_preimage, Set.mem_Icc]; rw [him]
    have h1 := Int.floor_le (w.im / (2 * Real.pi))
    have h2 := Int.lt_floor_add_one (w.im / (2 * Real.pi))
    have e1 : (k : ℝ) * (2 * Real.pi) ≤ w.im := by
      have := mul_le_mul_of_nonneg_right h1 hpi.le; rwa [div_mul_cancel₀ _ hpi.ne'] at this
    have e2 : w.im < ((k : ℝ) + 1) * (2 * Real.pi) := by
      have := mul_lt_mul_of_pos_right h2 hpi; rwa [div_mul_cancel₀ _ hpi.ne'] at this
    constructor <;> nlinarith

/-- **Maximum principle on a strip for an entire function with 2πi-periodic norm.** -/
theorem strip_bound (H : ℂ → ℂ) (a b : ℝ) (hab : a < b) (hH : Differentiable ℂ H)
    (hper : ∀ w, ‖H (w + 2 * Real.pi * I)‖ = ‖H w‖)
    (ha : ∀ w : ℂ, w.re = a → ‖H w‖ ≤ 1) (hb : ∀ w : ℂ, w.re = b → ‖H w‖ ≤ 1)
    (w : ℂ) (hwa : a ≤ w.re) (hwb : w.re ≤ b) : ‖H w‖ ≤ 1 := by
  obtain ⟨M, hM⟩ := bounded_on_strip H hH.continuous hper a b
  apply PhragmenLindelof.vertical_strip (hH.diffContOnCl) _ ha hb hwa hwb
  refine ⟨0, by have : 0 < b - a := by linarith
                exact div_pos Real.pi_pos this, 0, ?_⟩
  apply IsBigO.of_bound (max M 0)
  rw [eventually_inf_principal]
  apply Eventually.of_forall
  intro z hz
  simp only [zero_mul, Real.exp_zero, norm_one, mul_one]
  exact le_trans (hM z (le_of_lt hz.1) (le_of_lt hz.2)) (le_max_left _ _)

end BoydF345A.StripMax
