import Mathlib
import GodelMonodromy.BoydTeam.T1.SchurChain
import GodelMonodromy.BoydTeam.T2.SchurInterface

/-!
# T1: truncated Schur chains (T2's `SchurTrunc`) of rational Schur functions

AI-only (Lean team member T1, 12 Dec 2026), unrefereed.  New file; edits nothing.

**Lemma S (Schur parametrisation), in Lean.**  Let `D ∈ ℝ[X]` have degree `≤ n` and no complex root in the closed
unit disc, `ε = ±1`, and let `c = ε · reflect_n(D) / D ∈ ℝ⟦X⟧` (a real finite Blaschke product, e.g. `c_in` with
`D = reverse p_in` or `c_out` with `D = P_out`).  Then for every depth `N`:
* `toTrunc c N : BoydTeam.T2.SchurTrunc N` is the depth-`N` Schur chain of `c`: `f 0 n` = coefficients of `c`
  (`toTrunc_f0`), `I n` = coefficients of `z c'/c` (`toTrunc_I`), `γ 0 = c(0)` (`toTrunc_γ0`);
* every Schur parameter satisfies `|γ_j| ≤ 1` (`toTrunc_abs_γ`);
* two such functions that agree mod `z^N` share `γ_0 … γ_{N-1}` (`gam_eq_of_dvd` in `SchurChain`);
* `Ico_mul`: the log-derivative coefficients of a product are the sums (for `S_m = I_m(c_in) − I_m(c_out)`).
-/

namespace BoydTeam.T1

open Polynomial

noncomputable section

/-- `c · D = ε · reflect_n D` with `D` root-free on the closed disc and `|ε| = 1` gives `Schurish c`
(also for `n = 0`, where `c = ε`). -/
theorem schurish_of_ratForm {c : PowerSeries ℝ} {D : ℝ[X]} {n : ℕ} {ε : ℝ} (hD : NoDiscRoot D)
    (hdeg : D.natDegree ≤ n) (hε : |ε| = 1)
    (hc : c * (D : PowerSeries ℝ) = PowerSeries.C ε * ((reflect n D : ℝ[X]) : PowerSeries ℝ)) :
    Schurish c := by
  rcases Nat.eq_zero_or_pos n with rfl | hn
  · left
    have hpC : D = C (D.coeff 0) := eq_C_of_natDegree_le_zero hdeg
    have ha : D.coeff 0 ≠ 0 := hD.coeff_zero_ne
    rw [hpC, reflect_C, pow_zero, mul_one, Polynomial.coe_C] at hc
    refine ⟨ε, hε.le, ?_⟩
    refine mul_right_cancel₀ (fun h0 => ha ?_) hc
    simpa using congrArg PowerSeries.constantCoeff h0
  · exact Or.inr ⟨n, hn, D, ε, hε, hdeg, hD, hc⟩

/-- The depth-`N` Schur chain of a `Schurish` power series with `c(0) ≠ 0`, as T2's `SchurTrunc N`. -/
def toTrunc (c : PowerSeries ℝ) (N : ℕ) (hc : Schurish c) (h0 : PowerSeries.constantCoeff c ≠ 0) :
    BoydTeam.T2.SchurTrunc N where
  γ := gam c
  f := fco c
  I := Ico c
  hf0 := fun j _ => fco_zero c j
  hstep := fun j n _ => chain_step hc j n
  hlog := fun n _ => chain_log h0 n

theorem toTrunc_γ {c : PowerSeries ℝ} {N : ℕ} {hc : Schurish c} {h0 : PowerSeries.constantCoeff c ≠ 0}
    (j : ℕ) : (toTrunc c N hc h0).γ j = gam c j := rfl

theorem toTrunc_I {c : PowerSeries ℝ} {N : ℕ} {hc : Schurish c} {h0 : PowerSeries.constantCoeff c ≠ 0}
    (n : ℕ) : (toTrunc c N hc h0).I n = Ico c n := rfl

theorem toTrunc_f0 {c : PowerSeries ℝ} {N : ℕ} {hc : Schurish c} {h0 : PowerSeries.constantCoeff c ≠ 0}
    (n : ℕ) : (toTrunc c N hc h0).f 0 n = PowerSeries.coeff n c := rfl

theorem toTrunc_γ0 {c : PowerSeries ℝ} {N : ℕ} {hc : Schurish c} {h0 : PowerSeries.constantCoeff c ≠ 0} :
    (toTrunc c N hc h0).γ 0 = PowerSeries.constantCoeff c := rfl

/-- **Schur's theorem for the chain**: every parameter lies in `[-1, 1]`. -/
theorem toTrunc_abs_γ {c : PowerSeries ℝ} {N : ℕ} {hc : Schurish c} {h0 : PowerSeries.constantCoeff c ≠ 0}
    (j : ℕ) : |(toTrunc c N hc h0).γ j| ≤ 1 := abs_gam_le hc j

/-- Sharing: `c ≡ c' mod z^N` ⟹ equal parameters below `N`. -/
theorem toTrunc_share {c c' : PowerSeries ℝ} {N M M' : ℕ} {hc : Schurish c} {hc' : Schurish c'}
    {h0 : PowerSeries.constantCoeff c ≠ 0} {h0' : PowerSeries.constantCoeff c' ≠ 0}
    (hd : (PowerSeries.X : PowerSeries ℝ) ^ N ∣ c - c') {j : ℕ} (hj : j < N) :
    (toTrunc c M hc h0).γ j = (toTrunc c' M' hc' h0').γ j := gam_eq_of_dvd hd hj

/-! ## Log-derivative of a product -/

theorem Dz_mul (φ ψ : PowerSeries ℝ) : Dz (φ * ψ) = Dz φ * ψ + φ * Dz ψ := by
  ext n
  simp only [Dz, PowerSeries.coeff_mk, map_add, PowerSeries.coeff_mul, Finset.mul_sum]
  rw [← Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro p hp
  have hp0 : p.1 + p.2 = n := Finset.HasAntidiagonal.mem_antidiagonal.mp hp
  have hp' : (p.1 : ℝ) + p.2 = n := by exact_mod_cast hp0
  rw [← hp']
  ring

/-- `I(φψ) = I(φ) + I(ψ)` (coefficients of `z (φψ)'/(φψ)`). -/
theorem Ico_mul {φ ψ : PowerSeries ℝ} (hφ : PowerSeries.constantCoeff φ ≠ 0)
    (hψ : PowerSeries.constantCoeff ψ ≠ 0) (n : ℕ) : Ico (φ * ψ) n = Ico φ n + Ico ψ n := by
  unfold Ico
  rw [← map_add]
  congr 1
  rw [Dz_mul, PowerSeries.mul_inv_rev]
  have e1 : φ * φ⁻¹ = 1 := PowerSeries.mul_inv_cancel _ hφ
  have e2 : ψ * ψ⁻¹ = 1 := PowerSeries.mul_inv_cancel _ hψ
  calc (Dz φ * ψ + φ * Dz ψ) * (ψ⁻¹ * φ⁻¹)
      = Dz φ * φ⁻¹ * (ψ * ψ⁻¹) + Dz ψ * ψ⁻¹ * (φ * φ⁻¹) := by ring
    _ = _ := by rw [e1, e2, mul_one, mul_one]

end

end BoydTeam.T1

#print axioms BoydTeam.T1.toTrunc
#print axioms BoydTeam.T1.toTrunc_abs_γ
#print axioms BoydTeam.T1.Ico_mul
