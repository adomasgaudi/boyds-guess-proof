import Mathlib
import GodelMonodromy.BoydTeam.T1.SchurCohn

/-!
# T1: the Schur algorithm on formal power series, for rational Schur functions

AI-only (Lean team member T1, 12 Dec 2026), unrefereed.  New file; edits nothing.

For a real formal power series `c` with `γ = c(0)`, one **Schur step** is
`c₁ = (c − γ) / (z (1 − γ c))` (and `c₁ = 0` if `γ² = 1`).  Iterating gives the Schur iterates `c_j`
(`iter c j`) and the **Schur parameters** `γ_j = c_j(0)`.

`Schurish c`: `c` is a constant `κ` with `|κ| ≤ 1`, or `c = ε p^♮/p` with `p ∈ ℝ[X]` of degree `≤ n`, `n ≥ 1`,
no root in the closed unit disc, `ε = ±1`, `p^♮ = reflect n p` (a finite Blaschke product, as a power series).
* `schurish_step`: one step keeps `Schurish` (Schur–Cohn: the new denominator is `p − γ ε p^♮`, of degree `≤ n − 1`);
* `schurish_abs_le`: `|γ| ≤ 1`, and `γ² = 1` only for a constant;
* hence **all Schur parameters lie in `[-1, 1]`** (`abs_gam_le`), and the coefficient identities of the Schur
  recursion hold for all `j, n` (`chain_step`, the exact shape of `SchurTrunc.hstep` of T2);
* `chain_log`: the log-derivative coefficients `I_n` (`z c'/c = Σ I_n z^n`) satisfy `SchurTrunc.hlog`;
* `gam_eq_of_dvd`: if `c ≡ c' mod z^N` then `γ_j(c) = γ_j(c')` for `j < N` (parameters are local).
-/

namespace BoydTeam.T1

open Polynomial

noncomputable section

/-! ## 0. Notation -/

/-- `γ = c(0)`. -/
def g0 (c : PowerSeries ℝ) : ℝ := PowerSeries.constantCoeff c

/-- `(c − c(0))/z`. -/
def shift (g : PowerSeries ℝ) : PowerSeries ℝ := PowerSeries.mk fun n => PowerSeries.coeff (n + 1) g

theorem X_mul_shift {g : PowerSeries ℝ} (h : PowerSeries.constantCoeff g = 0) :
    PowerSeries.X * shift g = g := by
  ext n
  rcases n with _ | n
  · rw [PowerSeries.coeff_zero_X_mul, PowerSeries.coeff_zero_eq_constantCoeff_apply, h]
  · rw [PowerSeries.coeff_succ_X_mul, shift, PowerSeries.coeff_mk]

theorem shift_zero : shift 0 = 0 := by
  ext n; simp [shift]

/-- One Schur step. -/
def step (c : PowerSeries ℝ) : PowerSeries ℝ :=
  if g0 c ^ 2 = 1 then 0
  else shift (c - PowerSeries.C (g0 c)) * (1 - PowerSeries.C (g0 c) * c)⁻¹

theorem constantCoeff_one_sub {c : PowerSeries ℝ} :
    PowerSeries.constantCoeff (1 - PowerSeries.C (g0 c) * c) = 1 - g0 c ^ 2 := by
  simp [g0, sq]

theorem step_eq {c : PowerSeries ℝ} (h : g0 c ^ 2 ≠ 1) :
    PowerSeries.X * step c * (1 - PowerSeries.C (g0 c) * c) = c - PowerSeries.C (g0 c) := by
  have hA : PowerSeries.constantCoeff (1 - PowerSeries.C (g0 c) * c) ≠ 0 := by
    rw [constantCoeff_one_sub]; intro h'; exact h (by linarith)
  have h0 : PowerSeries.constantCoeff (c - PowerSeries.C (g0 c)) = 0 := by simp [g0]
  rw [step, if_neg h, ← mul_assoc, mul_assoc _ _ (1 - _), PowerSeries.inv_mul_cancel _ hA, mul_one,
    X_mul_shift h0]

/-- The Schur iterates `c_j`. -/
def iter (c : PowerSeries ℝ) (j : ℕ) : PowerSeries ℝ := step^[j] c

theorem iter_zero (c : PowerSeries ℝ) : iter c 0 = c := rfl

theorem iter_succ (c : PowerSeries ℝ) (j : ℕ) : iter c (j + 1) = step (iter c j) :=
  Function.iterate_succ_apply' step j c

/-- The Schur parameters `γ_j`. -/
def gam (c : PowerSeries ℝ) (j : ℕ) : ℝ := g0 (iter c j)

/-- The coefficients `f_j(n)` of the iterates. -/
def fco (c : PowerSeries ℝ) (j n : ℕ) : ℝ := PowerSeries.coeff n (iter c j)

theorem fco_zero (c : PowerSeries ℝ) (j : ℕ) : fco c j 0 = gam c j := by
  rw [fco, gam, g0, PowerSeries.coeff_zero_eq_constantCoeff_apply]

/-! ## 1. Rational Schur functions -/

/-- `c · p = ε · reflect n p` with `p` of degree `≤ n` without roots in the closed disc, `|ε| = 1`. -/
def RatForm (c : PowerSeries ℝ) (n : ℕ) : Prop :=
  ∃ (p : ℝ[X]) (ε : ℝ), |ε| = 1 ∧ p.natDegree ≤ n ∧ NoDiscRoot p ∧
    c * (p : PowerSeries ℝ) = PowerSeries.C ε * ((reflect n p : ℝ[X]) : PowerSeries ℝ)

/-- A constant of modulus `≤ 1`, or a rational Schur function of degree `n ≥ 1` in the form above. -/
def Schurish (c : PowerSeries ℝ) : Prop :=
  (∃ κ : ℝ, |κ| ≤ 1 ∧ c = PowerSeries.C κ) ∨ ∃ n, 1 ≤ n ∧ RatForm c n

theorem eps_sq {ε : ℝ} (h : |ε| = 1) : ε * ε = 1 := by
  rw [← abs_mul_abs_self, h, one_mul]

theorem g0_C (κ : ℝ) : g0 (PowerSeries.C κ) = κ := by simp [g0]

/-- Constant coefficient of `c · p = ε p^♮`: `γ p_0 = ε p_n`. -/
theorem ratForm_coeff0 {c : PowerSeries ℝ} {n : ℕ} {p : ℝ[X]} {ε : ℝ}
    (h : c * (p : PowerSeries ℝ) = PowerSeries.C ε * ((reflect n p : ℝ[X]) : PowerSeries ℝ)) :
    g0 c * p.coeff 0 = ε * p.coeff n := by
  have := congrArg PowerSeries.constantCoeff h
  rw [map_mul, map_mul, Polynomial.constantCoeff_coe, Polynomial.constantCoeff_coe,
    PowerSeries.constantCoeff_C, coeff_reflect, revAt_le (Nat.zero_le n), Nat.sub_zero] at this
  exact this

theorem ratForm_abs_lt {c : PowerSeries ℝ} {n : ℕ} (hn : 1 ≤ n) (h : RatForm c n) : |g0 c| < 1 := by
  obtain ⟨p, ε, hε, hdeg, hnd, hc⟩ := h
  have e := ratForm_coeff0 hc
  have hlt := coeff_N_lt hnd hdeg hn
  have hp0 : 0 < |p.coeff 0| := abs_pos.mpr hnd.coeff_zero_ne
  have e2 := congrArg abs e
  rw [abs_mul, abs_mul, hε, one_mul] at e2
  by_contra hge
  push Not at hge
  have : |p.coeff 0| ≤ |g0 c| * |p.coeff 0| := by nlinarith
  linarith

theorem schurish_abs_le {c : PowerSeries ℝ} (h : Schurish c) :
    |g0 c| ≤ 1 ∧ (g0 c ^ 2 = 1 → c = PowerSeries.C (g0 c)) := by
  rcases h with ⟨κ, hκ, rfl⟩ | ⟨n, hn, hr⟩
  · rw [g0_C]; exact ⟨hκ, fun _ => rfl⟩
  · have hlt := ratForm_abs_lt hn hr
    refine ⟨hlt.le, fun h2 => ?_⟩
    exfalso
    have : g0 c ^ 2 < 1 := by
      rw [← sq_abs]; nlinarith [abs_nonneg (g0 c)]
    linarith

/-! ## 2. One step keeps the form -/

theorem reflect_reflect (n : ℕ) (p : ℝ[X]) : reflect n (reflect n p) = p := by
  ext i; rw [coeff_reflect, coeff_reflect, revAt_invol]

theorem revAt_gt {N i : ℕ} (h : N < i) : revAt N i = i := revAt_eq_self_of_lt h

theorem reflect_succ {q : ℝ[X]} {n : ℕ} (hn : 1 ≤ n) (hq : ∀ i, n ≤ i → q.coeff i = 0) :
    reflect n q = X * reflect (n - 1) q := by
  ext i
  rcases i with _ | i
  · rw [coeff_reflect, revAt_le (Nat.zero_le n), Nat.sub_zero, hq n le_rfl, coeff_X_mul_zero]
  · rw [coeff_reflect, coeff_X_mul, coeff_reflect]
    by_cases hi : i + 1 ≤ n
    · rw [revAt_le hi, revAt_le (by omega)]
      congr 1; omega
    · rw [revAt_gt (by omega), revAt_gt (by omega), hq _ (by omega), hq _ (by omega)]

theorem schurish_step {c : PowerSeries ℝ} (h : Schurish c) : Schurish (step c) := by
  rcases h with ⟨κ, hκ, rfl⟩ | ⟨n, hn, p, ε, hε, hdeg, hnd, hc⟩
  · left
    by_cases h2 : g0 (PowerSeries.C κ) ^ 2 = 1
    · exact ⟨0, by simp, by rw [step, if_pos h2, map_zero]⟩
    · refine ⟨0, by simp, ?_⟩
      rw [step, if_neg h2, g0_C, sub_self, shift_zero, zero_mul, map_zero]
  · set γ := g0 c with hγdef
    have hlt : |γ| < 1 := ratForm_abs_lt hn ⟨p, ε, hε, hdeg, hnd, hc⟩
    have h2 : γ ^ 2 ≠ 1 := by
      intro h2
      have : γ ^ 2 < 1 := by rw [← sq_abs]; nlinarith [abs_nonneg γ]
      linarith
    have hεε := eps_sq hε
    have hc0 := ratForm_coeff0 hc
    set p1 : ℝ[X] := p - C (γ * ε) * reflect n p with hp1
    have hnd1 : NoDiscRoot p1 := noDiscRoot_step hnd hdeg hlt hε
    have hco : ∀ i, n ≤ i → p1.coeff i = 0 := by
      intro i hi
      rw [hp1, coeff_sub, coeff_C_mul, coeff_reflect]
      rcases eq_or_lt_of_le hi with rfl | hi'
      · rw [revAt_le le_rfl, Nat.sub_self]
        have : γ * ε * p.coeff 0 = ε * (γ * p.coeff 0) := by ring
        rw [this, show γ * p.coeff 0 = ε * p.coeff n from hc0, ← mul_assoc, hεε, one_mul, sub_self]
      · rw [revAt_gt hi', coeff_eq_zero_of_natDegree_lt (lt_of_le_of_lt hdeg hi'), mul_zero, sub_zero]
    have hdeg1 : p1.natDegree ≤ n - 1 := by
      rw [natDegree_le_iff_coeff_eq_zero]
      intro i hi
      exact hco i (by
        have : (n - 1 : ℕ) < i := by exact_mod_cast hi
        omega)
    -- the key identity `step c · p1 = ε · reflect (n−1) p1`
    have hstep := step_eq (c := c) h2
    rw [← hγdef] at hstep
    have hrefl1 : reflect n p1 = reflect n p - C (γ * ε) * p := by
      rw [hp1, reflect_sub, reflect_C_mul, reflect_reflect]
    have hX : (PowerSeries.X : PowerSeries ℝ) * (step c * (p1 : PowerSeries ℝ))
        = PowerSeries.X * (PowerSeries.C ε * ((reflect (n - 1) p1 : ℝ[X]) : PowerSeries ℝ)) := by
      have e1 : ((reflect n p1 : ℝ[X]) : PowerSeries ℝ)
          = PowerSeries.X * ((reflect (n - 1) p1 : ℝ[X]) : PowerSeries ℝ) := by
        rw [reflect_succ hn hco, Polynomial.coe_mul, Polynomial.coe_X]
      have e2 : (PowerSeries.C ε) * ((reflect n p1 : ℝ[X]) : PowerSeries ℝ)
          = c * (p : PowerSeries ℝ) - PowerSeries.C γ * (p : PowerSeries ℝ) := by
        rw [hc, hrefl1]
        push_cast
        rw [mul_sub, ← mul_assoc, ← map_mul (PowerSeries.C), show ε * (γ * ε) = γ * (ε * ε) by ring,
          hεε, mul_one]
      have e3 : (p1 : PowerSeries ℝ) = (p : PowerSeries ℝ) - PowerSeries.C γ * (c * (p : PowerSeries ℝ)) := by
        rw [hc, hp1]; push_cast; rw [map_mul]; ring
      calc (PowerSeries.X : PowerSeries ℝ) * (step c * (p1 : PowerSeries ℝ))
          = (PowerSeries.X * step c * (1 - PowerSeries.C γ * c)) * (p : PowerSeries ℝ) := by
            rw [e3]; ring
        _ = (c - PowerSeries.C γ) * (p : PowerSeries ℝ) := by rw [hstep]
        _ = PowerSeries.C ε * ((reflect n p1 : ℝ[X]) : PowerSeries ℝ) := by rw [e2]; ring
        _ = _ := by rw [e1]; ring
    have hid : step c * (p1 : PowerSeries ℝ) = PowerSeries.C ε * ((reflect (n - 1) p1 : ℝ[X]) : PowerSeries ℝ) :=
      mul_left_cancel₀ PowerSeries.X_ne_zero hX
    by_cases hn1 : 2 ≤ n
    · right
      exact ⟨n - 1, by omega, p1, ε, hε, hdeg1, hnd1, hid⟩
    · left
      have hn1' : n = 1 := by omega
      rw [hn1', Nat.sub_self] at hdeg1 hid
      have hpC : p1 = C (p1.coeff 0) := eq_C_of_natDegree_le_zero hdeg1
      have ha : p1.coeff 0 ≠ 0 := hnd1.coeff_zero_ne
      rw [hpC, reflect_C, pow_zero, mul_one, Polynomial.coe_C] at hid
      refine ⟨ε, hε.le, ?_⟩
      refine mul_right_cancel₀ (fun h0 => ha ?_) hid
      simpa using congrArg PowerSeries.constantCoeff h0

/-! ## 3. The chain -/

theorem schurish_iter {c : PowerSeries ℝ} (h : Schurish c) (j : ℕ) : Schurish (iter c j) := by
  induction j with
  | zero => exact h
  | succ j ih => rw [iter_succ]; exact schurish_step ih

/-- **All Schur parameters lie in `[-1, 1]`.** -/
theorem abs_gam_le {c : PowerSeries ℝ} (h : Schurish c) (j : ℕ) : |gam c j| ≤ 1 :=
  (schurish_abs_le (schurish_iter h j)).1

/-- The step identity `z c_{j+1} (1 − γ_j c_j) = c_j − γ_j`, for every `j`. -/
theorem iter_identity {c : PowerSeries ℝ} (h : Schurish c) (j : ℕ) :
    PowerSeries.X * iter c (j + 1) * (1 - PowerSeries.C (gam c j) * iter c j)
      = iter c j - PowerSeries.C (gam c j) := by
  rw [iter_succ, gam]
  by_cases h2 : g0 (iter c j) ^ 2 = 1
  · have hc := (schurish_abs_le (schurish_iter h j)).2 h2
    rw [step, if_pos h2, mul_zero, zero_mul]
    conv_rhs => rw [hc]
    rw [g0_C, sub_self]
  · exact step_eq h2

/-- **Coefficient form** (= `SchurTrunc.hstep`):
`f_j(n+1) + γ_j Σ_{i ≤ n} f_j(i) f_{j+1}(n − i) = f_{j+1}(n)`. -/
theorem chain_step {c : PowerSeries ℝ} (h : Schurish c) (j n : ℕ) :
    fco c j (n + 1) + gam c j * ∑ i ∈ Finset.range (n + 1), fco c j i * fco c (j + 1) (n - i)
      = fco c (j + 1) n := by
  have e := congrArg (PowerSeries.coeff (n + 1)) (iter_identity h j)
  have e2 : PowerSeries.X * iter c (j + 1) * (1 - PowerSeries.C (gam c j) * iter c j)
      = PowerSeries.X * (iter c (j + 1) - PowerSeries.C (gam c j) * (iter c j * iter c (j + 1))) := by ring
  rw [e2, PowerSeries.coeff_succ_X_mul, map_sub, map_sub, PowerSeries.coeff_C_mul, PowerSeries.coeff_mul,
    PowerSeries.coeff_C, if_neg (Nat.succ_ne_zero n), sub_zero,
    Finset.Nat.sum_antidiagonal_eq_sum_range_succ_mk] at e
  simp only [fco]
  linarith

/-! ## 4. Log-derivative coefficients -/

/-- `z φ'`. -/
def Dz (φ : PowerSeries ℝ) : PowerSeries ℝ := PowerSeries.mk fun n => (n : ℝ) * PowerSeries.coeff n φ

/-- `I_n`: `z c'/c = Σ I_n z^n`. -/
def Ico (c : PowerSeries ℝ) (n : ℕ) : ℝ := PowerSeries.coeff n (Dz c * c⁻¹)

/-- **`SchurTrunc.hlog`**: `(n+1) c_{n+1} = Σ_{i ≤ n} I_{i+1} c_{n−i}`. -/
theorem chain_log {c : PowerSeries ℝ} (hc : PowerSeries.constantCoeff c ≠ 0) (n : ℕ) :
    ((n : ℝ) + 1) * fco c 0 (n + 1) = ∑ i ∈ Finset.range (n + 1), Ico c (i + 1) * fco c 0 (n - i) := by
  have hD : Dz c = (Dz c * c⁻¹) * c := by rw [mul_assoc, PowerSeries.inv_mul_cancel _ hc, mul_one]
  have e := congrArg (PowerSeries.coeff (n + 1)) hD
  rw [PowerSeries.coeff_mul, Finset.Nat.sum_antidiagonal_eq_sum_range_succ_mk, Finset.sum_range_succ'] at e
  have hL0 : PowerSeries.coeff 0 (Dz c * c⁻¹) = 0 := by
    rw [PowerSeries.coeff_mul]
    simp [Dz]
  rw [hL0, zero_mul, add_zero] at e
  simp only [Dz, PowerSeries.coeff_mk] at e
  simp only [fco, iter_zero, Ico]
  push_cast at e
  rw [e]
  apply Finset.sum_congr rfl
  intro i hi
  congr 2

/-! ## 5. Parameters depend only on the first coefficients -/

theorem step_dvd {c c' : PowerSeries ℝ} {N : ℕ} (hN : 1 ≤ N)
    (hd : (PowerSeries.X : PowerSeries ℝ) ^ N ∣ c - c') :
    (PowerSeries.X : PowerSeries ℝ) ^ (N - 1) ∣ step c - step c' := by
  have hX1 : (PowerSeries.X : PowerSeries ℝ) ∣ c - c' := (dvd_pow_self _ (by omega)).trans hd
  have hg : g0 c = g0 c' := by
    have := PowerSeries.X_dvd_iff.mp hX1
    rw [map_sub, sub_eq_zero] at this
    exact this
  by_cases h2 : g0 c ^ 2 = 1
  · have h2' : g0 c' ^ 2 = 1 := hg ▸ h2
    rw [step, step, if_pos h2, if_pos h2', sub_zero]; exact dvd_zero _
  · have h2' : g0 c' ^ 2 ≠ 1 := hg ▸ h2
    set γ := g0 c with hγ
    have e1 := step_eq h2
    have e2 := step_eq h2'
    rw [← hg] at e2
    set A := 1 - PowerSeries.C γ * c
    set A' := 1 - PowerSeries.C γ * c'
    have key : PowerSeries.X * (step c - step c') * (A * A')
        = PowerSeries.C (1 - γ ^ 2) * (c - c') := by
      have : PowerSeries.X * (step c - step c') * (A * A')
          = (PowerSeries.X * step c * A) * A' - (PowerSeries.X * step c' * A') * A := by ring
      rw [this, e1, e2]
      simp only [A, A', map_sub, map_one, map_pow]
      ring
    have hu : IsUnit (A * A') := by
      rw [PowerSeries.isUnit_iff_constantCoeff, map_mul]
      have hA : PowerSeries.constantCoeff A = 1 - γ ^ 2 := constantCoeff_one_sub
      have hA' : PowerSeries.constantCoeff A' = 1 - γ ^ 2 := by
        simp only [A']; rw [hg]; exact constantCoeff_one_sub
      rw [hA, hA', isUnit_iff_ne_zero]
      have : 1 - γ ^ 2 ≠ 0 := fun h' => h2 (by linarith)
      exact mul_ne_zero this this
    have h3 : (PowerSeries.X : PowerSeries ℝ) ^ N ∣ PowerSeries.X * (step c - step c') := by
      rw [← hu.dvd_mul_right, key]
      exact Dvd.dvd.mul_left hd _
    rw [show N = (N - 1) + 1 by omega, pow_succ', ] at h3
    exact (mul_dvd_mul_iff_left PowerSeries.X_ne_zero).mp h3

theorem iter_dvd {c c' : PowerSeries ℝ} {N : ℕ} (hd : (PowerSeries.X : PowerSeries ℝ) ^ N ∣ c - c') :
    ∀ j, j ≤ N → (PowerSeries.X : PowerSeries ℝ) ^ (N - j) ∣ iter c j - iter c' j := by
  intro j
  induction j with
  | zero => intro _; simpa [iter_zero] using hd
  | succ j ih =>
    intro hj
    rw [iter_succ, iter_succ, show N - (j + 1) = (N - j) - 1 by omega]
    exact step_dvd (by omega) (ih (by omega))

/-- **Parameters are local**: `c ≡ c' mod z^N` gives `γ_j(c) = γ_j(c')` for `j < N`. -/
theorem gam_eq_of_dvd {c c' : PowerSeries ℝ} {N : ℕ} (hd : (PowerSeries.X : PowerSeries ℝ) ^ N ∣ c - c')
    {j : ℕ} (hj : j < N) : gam c j = gam c' j := by
  have h := iter_dvd hd j hj.le
  have hX : (PowerSeries.X : PowerSeries ℝ) ∣ iter c j - iter c' j :=
    (dvd_pow_self _ (by omega)).trans h
  have := PowerSeries.X_dvd_iff.mp hX
  rw [map_sub, sub_eq_zero] at this
  exact this

end

end BoydTeam.T1

#print axioms BoydTeam.T1.schurish_step
#print axioms BoydTeam.T1.chain_step
#print axioms BoydTeam.T1.chain_log
#print axioms BoydTeam.T1.gam_eq_of_dvd
