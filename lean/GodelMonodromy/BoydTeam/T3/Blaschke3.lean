import GodelMonodromy.BoydTeam.T3.Blaschke2
import GodelMonodromy.BoydTeam.T2.SchurInterface

/-!
# T3: Lemma S. The truncated Schur chain of a finite Blaschke product (AI-only, unrefereed, 12 Dec 2026)

`u` real, degree `N`, all complex roots in the open unit disc, `u(0) ≠ 0`.  The Blaschke product
`c = u/ũ` (`ũ = X^N u(1/X)`) as a formal power series, its Schur iterates `c_j = u_j/ũ_j` (`u_j = chain u j`) and
its log-derivative coefficients `I_n` (`z c' = c Σ I_n z^n`) form, for every `m ≤ N`, a depth-`m` truncated Schur
chain in T2's sense (`BoydTeam.T2.SchurTrunc m`) whose parameters satisfy `|γ_j| ≤ 1` (`j ≤ N`), `|γ_j| < 1`
(`j < N`).  This is BOYD-F345 Lemma S for `c_in`, `c_out` (each is such a quotient), without analysis: the
inequality `|ũ(z)| ≤ |u(z)|` for `|z| ≥ 1` and the Schur–Cohn step on polynomials suffice.
-/

namespace BoydTeam.T3.Blaschke

open PowerSeries

/-- The power series `p/p̃`. -/
noncomputable def ser (p : Polynomial ℝ) : ℝ⟦X⟧ := (p : ℝ⟦X⟧) * ((refl p : Polynomial ℝ) : ℝ⟦X⟧)⁻¹

theorem constantCoeff_refl (p : Polynomial ℝ) : constantCoeff ((refl p : Polynomial ℝ) : ℝ⟦X⟧) = p.leadingCoeff := by
  rw [Polynomial.constantCoeff_coe, refl_coeff_zero]

theorem ser_mul_refl {p : Polynomial ℝ} (hp : p ≠ 0) : ser p * ((refl p : Polynomial ℝ) : ℝ⟦X⟧) = p := by
  rw [ser, mul_assoc, PowerSeries.inv_mul_cancel _ (by rw [constantCoeff_refl]; exact Polynomial.leadingCoeff_ne_zero.mpr hp),
    mul_one]

theorem constantCoeff_ser {p : Polynomial ℝ} : constantCoeff (ser p) = gam p := by
  rw [ser, map_mul, PowerSeries.constantCoeff_inv, constantCoeff_refl, Polynomial.constantCoeff_coe, gam,
    div_eq_mul_inv]

/-- **One Schur step on series:** `c (1 + γ z c') = γ + z c'` for `c = u/ũ`, `c' = u'/ũ'`. -/
theorem ser_step {p : Polynomial ℝ} (hp : RootsIn p) (hn : 1 ≤ p.natDegree) :
    ser p * (1 + C (gam p) * X * ser (step p)) = C (gam p) + X * ser (step p) := by
  set A : ℝ⟦X⟧ := (p : ℝ⟦X⟧)
  set B : ℝ⟦X⟧ := ((refl p : Polynomial ℝ) : ℝ⟦X⟧)
  set A' : ℝ⟦X⟧ := ((step p : Polynomial ℝ) : ℝ⟦X⟧)
  set B' : ℝ⟦X⟧ := ((refl (step p) : Polynomial ℝ) : ℝ⟦X⟧)
  set g : ℝ⟦X⟧ := C (gam p)
  have hp' : RootsIn (step p) := rootsIn_step hp hn
  have hc : ser p * B = A := ser_mul_refl hp.ne_zero
  have hc' : ser (step p) * B' = A' := ser_mul_refl hp'.ne_zero
  have hB' : B' = B - g * A := by
    simp only [B', B, g, A, reflect_step hp hn, Polynomial.coe_sub, Polynomial.coe_mul, Polynomial.coe_C]
  have hX : X * A' = A - g * B := by
    have := congrArg (fun q : Polynomial ℝ => (q : ℝ⟦X⟧)) (X_mul_step p hp.ne_zero)
    simpa only [Polynomial.coe_mul, Polynomial.coe_X, Polynomial.coe_sub, Polynomial.coe_C] using this
  have hB0 : B ≠ 0 := by
    intro h; have := congrArg constantCoeff h
    rw [constantCoeff_refl, map_zero] at this; exact Polynomial.leadingCoeff_ne_zero.mpr hp.ne_zero this
  have hB0' : B' ≠ 0 := by
    intro h; have := congrArg constantCoeff h
    rw [constantCoeff_refl, map_zero] at this; exact Polynomial.leadingCoeff_ne_zero.mpr hp'.ne_zero this
  have key : (ser p * (1 + g * X * ser (step p)) - (g + X * ser (step p))) * (B * B') = 0 := by
    linear_combination (B' + g * X * ser (step p) * B') * hc + (g * X * A - X * B) * hc'
      + (A - g * B) * hB' + (g * A - B) * hX
  rcases mul_eq_zero.mp key with h | h
  · exact sub_eq_zero.mp h
  · exact absurd h (mul_ne_zero hB0 hB0')

/-- The `j`-th Schur iterate `c_j` of `u/ũ`. -/
noncomputable def cS (u : Polynomial ℝ) (j : ℕ) : ℝ⟦X⟧ := ser (chain u j)

/-- Log-derivative series `z c'/c` of `c_0 = u/ũ`. -/
noncomputable def logD (u : Polynomial ℝ) : ℝ⟦X⟧ := X * derivative (R := ℝ) (cS u 0) * (cS u 0)⁻¹

theorem coeff_succ_ser_step {p : Polynomial ℝ} (hp : RootsIn p) (hn : 1 ≤ p.natDegree) (n : ℕ) :
    coeff (n + 1) (ser p) + gam p * ∑ i ∈ Finset.range (n + 1), coeff i (ser p) * coeff (n - i) (ser (step p))
      = coeff n (ser (step p)) := by
  have h := congrArg (coeff (n + 1)) (ser_step hp hn)
  have e1 : ser p * (1 + C (gam p) * X * ser (step p)) = ser p + C (gam p) * (X * (ser p * ser (step p))) := by
    ring
  rw [e1, map_add, coeff_C_mul, coeff_succ_X_mul, coeff_mul, map_add, coeff_C, coeff_succ_X_mul,
    Finset.Nat.sum_antidiagonal_eq_sum_range_succ_mk] at h
  simpa using h

/-- **Lemma S (Blaschke form).**  The Schur data of `u/ũ`, as a depth-`m` truncated Schur chain, `m ≤ deg u`. -/
noncomputable def toTrunc (u : Polynomial ℝ) (hu : RootsIn u) (h0 : u.coeff 0 ≠ 0) (m : ℕ)
    (hm : m ≤ u.natDegree) :
    BoydTeam.T2.SchurTrunc m where
  γ j := gam (chain u j)
  f j n := coeff n (cS u j)
  I n := coeff n (logD u)
  hf0 j _ := by
    rw [coeff_zero_eq_constantCoeff_apply, cS, constantCoeff_ser]
  hstep j n hj := by
    obtain ⟨h1, h2⟩ := chain_spec hu j (by omega)
    have := coeff_succ_ser_step h1 (by omega) n
    simpa [cS, chain_succ] using this
  hlog n _ := by
    have hc0 : constantCoeff (cS u 0) ≠ 0 := by
      rw [cS, constantCoeff_ser, chain, gam]
      exact div_ne_zero h0 (Polynomial.leadingCoeff_ne_zero.mpr hu.ne_zero)
    have hL : X * derivative (R := ℝ) (cS u 0) = logD u * cS u 0 := by
      rw [logD, mul_assoc, PowerSeries.inv_mul_cancel _ hc0, mul_one]
    have h := congrArg (coeff (n + 1)) hL
    rw [coeff_succ_X_mul, coeff_derivative, coeff_mul, Finset.Nat.sum_antidiagonal_eq_sum_range_succ_mk,
      Finset.sum_range_succ'] at h
    have hz : coeff 0 (logD u) = 0 := by rw [logD, mul_assoc, coeff_zero_X_mul]
    simp only [hz, zero_mul, add_zero, Nat.add_sub_add_right] at h
    show ((n : ℝ) + 1) * coeff (n + 1) (cS u 0) =
      ∑ i ∈ Finset.range (n + 1), coeff (i + 1) (logD u) * coeff (n - i) (cS u 0)
    linear_combination h

/-- Lemma S, bounds: `|γ_j| ≤ 1` for `j ≤ deg u` (`= 1` at `j = deg u`). -/
theorem toTrunc_abs_le (u : Polynomial ℝ) (hu : RootsIn u) (h0 : u.coeff 0 ≠ 0) (m : ℕ) (hm : m ≤ u.natDegree)
    (j : ℕ) (hj : j ≤ u.natDegree) : |(toTrunc u hu h0 m hm).γ j| ≤ 1 :=
  abs_gam_chain_le hu hj

/-- Lemma S, strict bounds: `|γ_j| < 1` for `j < deg u`. -/
theorem toTrunc_abs_lt (u : Polynomial ℝ) (hu : RootsIn u) (h0 : u.coeff 0 ≠ 0) (m : ℕ) (hm : m ≤ u.natDegree)
    (j : ℕ) (hj : j < u.natDegree) : |(toTrunc u hu h0 m hm).γ j| < 1 :=
  abs_gam_chain_lt hu hj

end BoydTeam.T3.Blaschke
