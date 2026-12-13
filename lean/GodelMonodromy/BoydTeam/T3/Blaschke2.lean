import GodelMonodromy.BoydTeam.T3.Blaschke1

/-!
# T3: the Schur step on Blaschke products, polynomial form (AI-only, unrefereed, 12 Dec 2026)

`u` real, degree `n ≥ 1`, roots in the open disc, `ũ = reflect n u`, `γ = u(0)/lead(u)` (`= u(0)/ũ(0)`).
The Schur step `c ↦ (c - γ)/(z (1 - γ c))` on `c = u/ũ` is `u' = (u - γ ũ)/z`, `ũ' = ũ - γ u`:
* `abs_gam_lt`: `|γ| < 1`;
* `natDegree_step`: `deg u' = n - 1`;
* `rootsIn_step`: the roots of `u'` lie in the open disc (Schur–Cohn, from `norm_reflect_le`);
* `reflect_step`: `reflect (n-1) u' = ũ - γ u`;
* `X_mul_step`: `X u' = u - γ ũ`.
Iterating: `chain u j`, parameters `gam (chain u j)`; `chain_spec`: for `j ≤ deg u` the `j`-th iterate has degree
`deg u - j` and roots in the disc, so `|γ_j| < 1` for `j < deg u` and `γ_(deg u) = 1`.
-/

namespace BoydTeam.T3.Blaschke

open Polynomial

/-- Schur parameter of `u/ũ` at `0`. -/
noncomputable def gam (u : ℝ[X]) : ℝ := u.coeff 0 / u.leadingCoeff

/-- The reflected polynomial `ũ = X^n u(1/X)`, `n = deg u`. -/
noncomputable def refl (u : ℝ[X]) : ℝ[X] := reflect u.natDegree u

/-- One Schur step: `(u - γ ũ)/X`. -/
noncomputable def step (u : ℝ[X]) : ℝ[X] := divX (u - C (gam u) * refl u)

/-- The Schur chain of polynomials. -/
noncomputable def chain (u : ℝ[X]) : ℕ → ℝ[X]
  | 0 => u
  | j + 1 => step (chain u j)

theorem refl_coeff_zero (u : ℝ[X]) : (refl u).coeff 0 = u.leadingCoeff := by
  rw [refl, coeff_reflect, revAt_le (Nat.zero_le _), Nat.sub_zero]
  rfl

theorem refl_coeff_top (u : ℝ[X]) : (refl u).coeff u.natDegree = u.coeff 0 := by
  simp [refl, coeff_reflect, revAt_le (le_refl _)]

theorem abs_gam_lt {u : ℝ[X]} (hu : RootsIn u) (hn : 1 ≤ u.natDegree) : |gam u| < 1 := by
  have h := abs_coeff_zero_lt hu hn
  have hl : 0 < |u.leadingCoeff| := abs_pos.mpr (leadingCoeff_ne_zero.mpr hu.ne_zero)
  rw [gam, abs_div, div_lt_one hl]
  exact h

theorem coeff_zero_sub (u : ℝ[X]) (hu : u ≠ 0) : (u - C (gam u) * refl u).coeff 0 = 0 := by
  rw [coeff_sub, coeff_C_mul, refl_coeff_zero, gam]
  have : u.leadingCoeff ≠ 0 := leadingCoeff_ne_zero.mpr hu
  field_simp
  ring

theorem X_mul_step (u : ℝ[X]) (hu : u ≠ 0) : X * step u = u - C (gam u) * refl u := by
  have h := X_mul_divX_add (u - C (gam u) * refl u)
  rw [coeff_zero_sub u hu, C_0, add_zero] at h
  exact h

theorem natDegree_sub_eq {u : ℝ[X]} (hu : RootsIn u) (hn : 1 ≤ u.natDegree) :
    (u - C (gam u) * refl u).natDegree = u.natDegree := by
  apply natDegree_eq_of_le_of_coeff_ne_zero
  · apply (natDegree_sub_le _ _).trans
    apply max_le le_rfl
    apply (natDegree_C_mul_le _ _).trans
    exact natDegree_reflect_le.trans (max_le le_rfl le_rfl)
  · rw [coeff_sub, coeff_C_mul, refl_coeff_top]
    have hl : u.leadingCoeff ≠ 0 := leadingCoeff_ne_zero.mpr hu.ne_zero
    have hg := abs_gam_lt hu hn
    have h1 : u.coeff u.natDegree - gam u * u.coeff 0 = u.leadingCoeff * (1 - gam u ^ 2) := by
      show u.leadingCoeff - _ = _
      rw [gam]; field_simp
    rw [h1]
    apply mul_ne_zero hl
    have : gam u ^ 2 < 1 := by
      have := sq_abs (gam u)
      nlinarith [abs_nonneg (gam u)]
    linarith

theorem natDegree_step {u : ℝ[X]} (hu : RootsIn u) (hn : 1 ≤ u.natDegree) :
    (step u).natDegree = u.natDegree - 1 := by
  rw [step, natDegree_divX_eq_natDegree_tsub_one, natDegree_sub_eq hu hn]

/-- **Schur–Cohn step.**  The roots of `(u - γ ũ)/X` lie in the open disc. -/
theorem rootsIn_step {u : ℝ[X]} (hu : RootsIn u) (hn : 1 ≤ u.natDegree) : RootsIn (step u) := by
  intro z hz
  by_contra hge
  push Not at hge
  have hX := congrArg (aeval z) (X_mul_step u hu.ne_zero)
  rw [map_mul, hz, mul_zero, map_sub, map_mul, aeval_C] at hX
  have hux : aeval z u = (algebraMap ℝ ℂ (gam u)) * aeval z (refl u) := by
    linear_combination -hX
  have hle := norm_reflect_le hu z hge
  have hg := abs_gam_lt hu hn
  have h1 : ‖aeval z u‖ ≤ |gam u| * ‖aeval z u‖ := by
    calc ‖aeval z u‖ = |gam u| * ‖aeval z (refl u)‖ := by
          rw [hux, norm_mul]; simp
      _ ≤ |gam u| * ‖aeval z u‖ := mul_le_mul_of_nonneg_left hle (abs_nonneg _)
  have h0 : ‖aeval z u‖ = 0 := by
    nlinarith [norm_nonneg (aeval z u)]
  have := hu z (norm_eq_zero.mp h0)
  linarith

/-- `reflect (n-1) u' = ũ - γ u`. -/
theorem reflect_step {u : ℝ[X]} (hu : RootsIn u) (hn : 1 ≤ u.natDegree) :
    refl (step u) = refl u - C (gam u) * u := by
  have hd := natDegree_step hu hn
  have hm : reflect (1 + (u.natDegree - 1)) (X * step u) = reflect 1 X * reflect (u.natDegree - 1) (step u) :=
    reflect_mul X (step u) natDegree_X_le hd.le
  rw [reflect_one_X, one_mul, show 1 + (u.natDegree - 1) = u.natDegree by omega, X_mul_step u hu.ne_zero,
    reflect_sub, reflect_C_mul] at hm
  rw [refl, hd, ← hm, refl, reflect_reflect]

theorem chain_succ (u : ℝ[X]) (j : ℕ) : chain u (j + 1) = step (chain u j) := rfl

/-- Invariant of the chain: for `j ≤ deg u`, `chain u j` has degree `deg u - j` and roots in the disc. -/
theorem chain_spec {u : ℝ[X]} (hu : RootsIn u) :
    ∀ j, j ≤ u.natDegree → RootsIn (chain u j) ∧ (chain u j).natDegree = u.natDegree - j := by
  intro j
  induction j with
  | zero => intro _; exact ⟨hu, by simp [chain]⟩
  | succ j ih =>
    intro hj
    obtain ⟨h1, h2⟩ := ih (by omega)
    have hn : 1 ≤ (chain u j).natDegree := by omega
    refine ⟨rootsIn_step h1 hn, ?_⟩
    rw [chain_succ, natDegree_step h1 hn, h2]
    omega

/-- `|γ_j| < 1` for `j < deg u`. -/
theorem abs_gam_chain_lt {u : ℝ[X]} (hu : RootsIn u) {j : ℕ} (hj : j < u.natDegree) :
    |gam (chain u j)| < 1 := by
  obtain ⟨h1, h2⟩ := chain_spec hu j hj.le
  exact abs_gam_lt h1 (by omega)

/-- `γ_(deg u) = 1`. -/
theorem gam_chain_top {u : ℝ[X]} (hu : RootsIn u) : gam (chain u u.natDegree) = 1 := by
  obtain ⟨h1, h2⟩ := chain_spec hu u.natDegree le_rfl
  rw [Nat.sub_self] at h2
  have hl : (chain u u.natDegree).leadingCoeff ≠ 0 := leadingCoeff_ne_zero.mpr h1.ne_zero
  have he : (chain u u.natDegree).leadingCoeff = (chain u u.natDegree).coeff 0 := by
    show (chain u u.natDegree).coeff (chain u u.natDegree).natDegree = _
    rw [h2]
  rw [gam, he]
  exact div_self (he ▸ hl)

/-- `|γ_j| ≤ 1` for `j ≤ deg u`. -/
theorem abs_gam_chain_le {u : ℝ[X]} (hu : RootsIn u) {j : ℕ} (hj : j ≤ u.natDegree) :
    |gam (chain u j)| ≤ 1 := by
  rcases hj.lt_or_eq with h | h
  · exact (abs_gam_chain_lt hu h).le
  · subst h; rw [gam_chain_top hu]; simp

end BoydTeam.T3.Blaschke
