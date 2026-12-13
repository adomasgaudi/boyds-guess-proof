/-
T6 (AI-only, unrefereed, 12 Dec 2026).  The real-analysis facts behind one cell of the certificate checker.

For a root of unity `e^{iα}` and `z = ρ e^{iθ}`:  `|z - e^{iα}|² = fac ρ θ α = ρ² + 1 - 2ρ cos(θ - α)`.
At the cell centre `θm` put `C = cos(θm - α)`, `S = sin(θm - α)`, `fm = fac ρ θm α`, and `δ = θ - θm`.  Then
  `fac ρ θ α = fm + 2ρ C (1 - cos δ) + 2ρ S sin δ`                                   (`fac_expand`)
and hence, with `|δ| ≤ h`,
  `log (fac θ) ≤ log fm + (2ρS/fm) sin δ + (2ρ|C|/fm) δ²/2`        if fm > 0      (`log_fac_good`)
  `fac θ ≤ fm + 2ρ|S| h + 2ρ h²`                                                  (`fac_le_bad`)
and the sine/cosine estimates used to collect the first-order terms of a whole cell.
-/
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Analysis.SpecialFunctions.Log.Basic

namespace BoydTeam.T6

open Real

noncomputable def fac (ρ θ α : ℝ) : ℝ := ρ ^ 2 + 1 - 2 * ρ * cos (θ - α)

theorem fac_expand (ρ θm δ α : ℝ) :
    fac ρ (θm + δ) α = fac ρ θm α + 2 * ρ * cos (θm - α) * (1 - cos δ) + 2 * ρ * sin (θm - α) * sin δ := by
  unfold fac
  have : θm + δ - α = (θm - α) + δ := by ring
  rw [this, cos_add]; ring

theorem one_sub_cos_le (δ : ℝ) : 0 ≤ 1 - cos δ ∧ 1 - cos δ ≤ δ ^ 2 / 2 := by
  refine ⟨by linarith [cos_le_one δ], ?_⟩
  have := one_sub_sq_div_two_le_cos (x := δ); linarith

theorem log_fac_good {ρ θm δ α : ℝ} (hρ : 0 ≤ ρ) (hm : 0 < fac ρ θm α) (hθ : 0 < fac ρ (θm + δ) α) :
    log (fac ρ (θm + δ) α) ≤ log (fac ρ θm α) + (2 * ρ * sin (θm - α) / fac ρ θm α) * sin δ
      + (2 * ρ * |cos (θm - α)| / fac ρ θm α) * (δ ^ 2 / 2) := by
  set fm := fac ρ θm α
  have hl : log (fac ρ (θm + δ) α) - log fm ≤ fac ρ (θm + δ) α / fm - 1 := by
    rw [← log_div hθ.ne' hm.ne']; exact log_le_sub_one_of_pos (div_pos hθ hm)
  rw [fac_expand] at hl ⊢
  obtain ⟨c1, c2⟩ := one_sub_cos_le δ
  have hC : 2 * ρ * cos (θm - α) * (1 - cos δ) ≤ 2 * ρ * |cos (θm - α)| * (δ ^ 2 / 2) := by
    have h1 : cos (θm - α) * (1 - cos δ) ≤ |cos (θm - α)| * (δ ^ 2 / 2) := by
      calc cos (θm - α) * (1 - cos δ) ≤ |cos (θm - α)| * (1 - cos δ) :=
            mul_le_mul_of_nonneg_right (le_abs_self _) c1
        _ ≤ |cos (θm - α)| * (δ ^ 2 / 2) := mul_le_mul_of_nonneg_left c2 (abs_nonneg _)
    nlinarith
  have e : (fm + 2 * ρ * cos (θm - α) * (1 - cos δ) + 2 * ρ * sin (θm - α) * sin δ) / fm - 1
      = (2 * ρ * cos (θm - α) * (1 - cos δ)) / fm + (2 * ρ * sin (θm - α) / fm) * sin δ := by
    field_simp; ring
  rw [e] at hl
  have : (2 * ρ * cos (θm - α) * (1 - cos δ)) / fm ≤ (2 * ρ * |cos (θm - α)| / fm) * (δ ^ 2 / 2) := by
    rw [div_mul_eq_mul_div, div_le_div_iff_of_pos_right hm]; linarith
  linarith

theorem fac_le_bad {ρ θm δ α h : ℝ} (hρ : 0 ≤ ρ) (hδ : |δ| ≤ h) :
    fac ρ (θm + δ) α ≤ fac ρ θm α + 2 * ρ * |sin (θm - α)| * h + 2 * ρ * h ^ 2 := by
  rw [fac_expand]
  obtain ⟨c1, c2⟩ := one_sub_cos_le δ
  have hsd : |sin δ| ≤ h := le_trans (abs_sin_le_abs) hδ
  have hδ2 : δ ^ 2 ≤ h ^ 2 := by
    have := sq_le_sq' (abs_le.mp hδ).1 (abs_le.mp hδ).2; exact this
  have a1 : cos (θm - α) * (1 - cos δ) ≤ h ^ 2 := by
    calc cos (θm - α) * (1 - cos δ) ≤ 1 * (1 - cos δ) :=
          mul_le_mul_of_nonneg_right (cos_le_one _) c1
      _ ≤ h ^ 2 := by linarith
  have a2 : sin (θm - α) * sin δ ≤ |sin (θm - α)| * h := by
    calc sin (θm - α) * sin δ ≤ |sin (θm - α) * sin δ| := le_abs_self _
      _ = |sin (θm - α)| * |sin δ| := abs_mul _ _
      _ ≤ |sin (θm - α)| * h := mul_le_mul_of_nonneg_left hsd (abs_nonneg _)
  nlinarith

theorem abs_sin_sub_le (x : ℝ) : |sin x - x| ≤ |x| ^ 3 / 6 := by
  rcases le_total 0 x with hx | hx
  · rw [abs_of_nonneg hx, abs_of_nonpos (by linarith [sin_le hx])]
    linarith [sin_ge_sub_cube hx]
  · have hx' : 0 ≤ -x := by linarith
    have a := sin_le hx'
    have b := sin_ge_sub_cube hx'
    rw [sin_neg] at a b
    rw [abs_of_nonpos hx, abs_of_nonneg (by linarith)]
    nlinarith

/-- First-order terms of a cell, with `sin δ` and `sin (nδ)`. -/
theorem lin_terms (g H δ h : ℝ) (n : ℕ) (hδ : |δ| ≤ h) :
    g * sin δ + H * sin (n * δ) ≤ |g + n * H| * h + (|g| + n ^ 3 * |H|) * (h ^ 3 / 6) := by
  have hh : 0 ≤ h := le_trans (abs_nonneg _) hδ
  have s1 := abs_sin_sub_le δ
  have s2 := abs_sin_sub_le (n * δ)
  have e : g * sin δ + H * sin (n * δ) = (g + n * H) * δ + g * (sin δ - δ) + H * (sin (n * δ) - n * δ) := by ring
  rw [e]
  have hd3 : |δ| ^ 3 ≤ h ^ 3 := pow_le_pow_left₀ (abs_nonneg _) hδ 3
  have t1 : (g + n * H) * δ ≤ |g + n * H| * h := by
    calc (g + n * H) * δ ≤ |(g + n * H) * δ| := le_abs_self _
      _ = |g + n * H| * |δ| := abs_mul _ _
      _ ≤ |g + n * H| * h := mul_le_mul_of_nonneg_left hδ (abs_nonneg _)
  have t2 : g * (sin δ - δ) ≤ |g| * (h ^ 3 / 6) := by
    calc g * (sin δ - δ) ≤ |g * (sin δ - δ)| := le_abs_self _
      _ = |g| * |sin δ - δ| := abs_mul _ _
      _ ≤ |g| * (h ^ 3 / 6) := mul_le_mul_of_nonneg_left (le_trans s1 (by linarith)) (abs_nonneg _)
  have t3 : H * (sin (n * δ) - n * δ) ≤ n ^ 3 * |H| * (h ^ 3 / 6) := by
    have : |(n : ℝ) * δ| ^ 3 = n ^ 3 * |δ| ^ 3 := by rw [abs_mul, Nat.abs_cast, mul_pow]
    calc H * (sin (n * δ) - n * δ) ≤ |H * (sin (n * δ) - n * δ)| := le_abs_self _
      _ = |H| * |sin (n * δ) - n * δ| := abs_mul _ _
      _ ≤ |H| * (n ^ 3 * (h ^ 3 / 6)) := by
          apply mul_le_mul_of_nonneg_left _ (abs_nonneg _)
          rw [this] at s2
          have : (n : ℝ) ^ 3 * |δ| ^ 3 / 6 ≤ n ^ 3 * (h ^ 3 / 6) := by
            have hn : (0 : ℝ) ≤ n ^ 3 := by positivity
            nlinarith
          linarith
      _ = n ^ 3 * |H| * (h ^ 3 / 6) := by ring
  nlinarith

/-- The `C1` extra term: `κ sig cos(n(θm+δ)) ≤ κ sig cn + κ |cn| n² δ²/2 - κ sig sn sin(nδ)`. -/
theorem extra_bound (κ sig θm δ : ℝ) (n : ℕ) (hκ : 0 ≤ κ) (hsig : |sig| = 1) :
    κ * (sig * cos (n * (θm + δ))) ≤ κ * sig * cos (n * θm) + κ * |cos (n * θm)| * (n ^ 2 * (δ ^ 2 / 2))
      - κ * sig * sin (n * θm) * sin (n * δ) := by
  have e : (n : ℝ) * (θm + δ) = n * θm + n * δ := by ring
  rw [e, cos_add]
  obtain ⟨c1, c2⟩ := one_sub_cos_le (n * δ)
  have h2 : sig * cos (n * θm) * cos (n * δ) ≤ sig * cos (n * θm) + |cos (n * θm)| * ((n * δ) ^ 2 / 2) := by
    have : sig * cos (n * θm) * cos (n * δ) = sig * cos (n * θm) - sig * cos (n * θm) * (1 - cos (n * δ)) := by ring
    rw [this]
    have hs : -(sig * cos (n * θm)) ≤ |cos (n * θm)| := by
      calc -(sig * cos (n * θm)) ≤ |sig * cos (n * θm)| := neg_le_abs _
        _ = |cos (n * θm)| := by rw [abs_mul, hsig, one_mul]
    have : -(sig * cos (n * θm) * (1 - cos (n * δ))) ≤ |cos (n * θm)| * ((n * δ) ^ 2 / 2) := by
      calc -(sig * cos (n * θm) * (1 - cos (n * δ))) = -(sig * cos (n * θm)) * (1 - cos (n * δ)) := by ring
        _ ≤ |cos (n * θm)| * (1 - cos (n * δ)) := mul_le_mul_of_nonneg_right hs c1
        _ ≤ |cos (n * θm)| * ((n * δ) ^ 2 / 2) := mul_le_mul_of_nonneg_left c2 (abs_nonneg _)
    linarith
  have h3 : κ * (sig * cos (n * θm) * cos (n * δ)) ≤ κ * (sig * cos (n * θm) + |cos (n * θm)| * ((n * δ) ^ 2 / 2)) :=
    mul_le_mul_of_nonneg_left h2 hκ
  have e2 : ((n : ℝ) * δ) ^ 2 / 2 = n ^ 2 * (δ ^ 2 / 2) := by ring
  rw [e2] at h3
  nlinarith

end BoydTeam.T6
