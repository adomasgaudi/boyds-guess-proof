import GodelMonodromy.BoydClean.Rows.Search.Newton
import GodelMonodromy.BoydClean.Schur.Toeplitz
import GodelMonodromy.BoydClean.Basic.Theta

namespace BoydClean

open Polynomial Finset

noncomputable section

def scaledSums (ρ : ℝ) (s : ℕ → ℤ) (k : ℕ) : ℝ := ρ ^ k * (s k : ℝ)

def IntPrune (ρ : ℝ) (s : ℕ → ℤ) : Prop :=
  ∀ (m : ℕ) (U : Fin m → ℝ), 0 ≤ toeplitzForm (scaledSums ρ s) U U ∧
    |hankelForm (scaledSums ρ s) U| ≤ toeplitzForm (scaledSums ρ s) U U

def StartupOK (ρ : ℝ) (d : ℕ) : Prop := 0 < ρ ∧ plastic ^ 3 ≤ (1 / ρ) ^ (2 * d)

theorem norm_mul_le_one_of_startup {ρ : ℝ} {d : ℕ} (hs : StartupOK ρ d) (hd : 0 < d) {z : ℂ}
    (hz : ‖z‖ ^ (2 * d) ≤ plastic ^ 3) : ‖(ρ : ℂ) * z‖ ≤ 1 := by
  obtain ⟨hρ, hR⟩ := hs
  rw [norm_mul, Complex.norm_real, Real.norm_eq_abs, abs_of_pos hρ]
  have hle : ‖z‖ ≤ 1 / ρ :=
    (pow_le_pow_iff_left₀ (norm_nonneg z) (by positivity) (by omega : 2 * d ≠ 0)).mp
        (le_trans hz hR)
  calc ρ * ‖z‖ ≤ ρ * (1 / ρ) := mul_le_mul_of_nonneg_left hle hρ.le
    _ = 1 := by field_simp

theorem scaledSums_intPowerSum (ρ : ℝ) {T : ℤ[X]} (hm : T.Monic) :
    scaledSums ρ (intPowerSum T hm) = powerSumRe (rts T).toEnumFinset (fun r => (ρ : ℂ) * r.1) := by
  funext k
  have h := intPowerSum_spec hm k
  rw [scaledSums, powerSumRe]
  simp only [mul_pow, ← mul_sum, ← Complex.ofReal_pow, Complex.re_ofReal_mul]
  congr 1
  have e : ((rts T).toEnumFinset.val.map fun i => i.1 ^ k) = (rts T).map (· ^ k) := by
    conv_rhs => rw [← Multiset.map_toEnumFinset_fst (rts T)]
    rw [Multiset.map_map]; rfl
  rw [Finset.sum_eq_multiset_sum, e, ← powerSum, ← h, Complex.intCast_re]

theorem intPrune_of_disc {ρ : ℝ} {T : ℤ[X]} (hm : T.Monic) (hd : 0 < T.natDegree)
    (hs : StartupOK ρ T.natDegree) (hz : ∀ β ∈ rts T, ‖β‖ ^ (2 * T.natDegree) ≤ plastic ^ 3) :
    IntPrune ρ (intPowerSum T hm) := by
  intro m U
  have hw : ∀ r ∈ (rts T).toEnumFinset, ‖(ρ : ℂ) * r.1‖ ≤ 1 := fun r hr =>
    norm_mul_le_one_of_startup hs hd (hz r.1 (Multiset.mem_of_mem_toEnumFinset hr))
  rw [scaledSums_intPowerSum ρ hm]
  exact ⟨toeplitz_psd _ _ hw U, abs_hankelForm_le_toeplitzForm _ _ hw U⟩

end

end BoydClean
