/-
T6 (AI-only, unrefereed, 12 Dec 2026).  ONE real Smyth-type certificate checked end to end in Lean:
`boyd-cowork/explore/f_code/certs/k2_d22.json`, entry #1 (k = 2, n = 1, sig = +1, d0 = 22).

What is proved here, with no hypothesis about the certificate:
* `C0`, `C1`, `C2` : the three inequalities (C0)-(C2) of BOYD-F.md 10.1 step 3 for ALL real θ, for
  `F = ∏_q Φ_q^{N c_q}` (`N = 100000`).  They come from the kernel checks `check0/1/2` (files
  `CertK2D22C0/1/2.lean`) through `circle_bound`; here the three Boolean facts are arguments `hc0 hc1 hc2`,
  and `CertK2D22Final.lean` supplies them.
* the side conditions: `exp(L0/22) ≤ R1`, `sinh(τ)/τ ≤ kap` for `0 < τ ≤ L0/22`, `L0 ≤ log(1/r2) ≤ Lam`
  (Mathlib's `Real.exp_bound`, `Real.exp_bound'`, and `BoydF345A.Elementary.sinh_div_le_up`).
* `valid` : the certificate satisfies all of T4's `BoydTeam.T4.CertValid L0 Cdata`.  T4's
  `certBound_of_valid` then gives the chain's hypothesis `BoydF345Chain.CertBound` for every admissible `P`
  (maximum principle + resultant, proved by T4 / agent A); see `CertK2D22Final.final_certBound`.
-/
import GodelMonodromy.BoydTeam.T6.CertGlue
import GodelMonodromy.BoydTeam.T6.CertK2D22Data
import GodelMonodromy.BoydF345A.Elementary
import GodelMonodromy.BoydTeam.T4.CertLemma

namespace BoydTeam.T6.K2D22

open BoydTeam.T6 Complex Polynomial

/-! ## Constants -/

noncomputable def L0 : ℝ := 4218070 / 10 ^ 7
noncomputable def R1 : ℝ := 101935803 / 10 ^ 8
noncomputable def r2 : ℝ := 655859 / 10 ^ 6
noncomputable def Lam : ℝ := 4218095 / 10 ^ 7
noncomputable def kap : ℝ := 100006127 / 10 ^ 8
noncomputable def a : ℝ := 206143 / 100000
noncomputable def lam : ℝ := -5546 / 3125
noncomputable def w0 : ℝ := 10307 / 5000
noncomputable def w1 : ℝ := -3437 / 2000
/-- common denominator of the weights -/
def N : ℕ := 100000

theorem exp_L0_22 : Real.exp (L0 / 22) ≤ R1 := by
  have h := Real.exp_bound' (x := L0 / 22) (by unfold L0; norm_num) (by unfold L0; norm_num) (n := 5) (by norm_num)
  refine le_trans h ?_
  unfold L0 R1
  simp only [Finset.sum_range_succ, Finset.sum_range_zero, Nat.factorial]
  norm_num

theorem sinh_div_le_kap {τ : ℝ} (h0 : 0 < τ) (h1 : τ ≤ L0 / 22) : Real.sinh τ / τ ≤ kap := by
  have hL : L0 / 22 ≤ 1 := by unfold L0; norm_num
  have h := BoydF345A.Elementary.sinh_div_le_up h0 (le_trans h1 hL)
  refine le_trans h ?_
  have hp : ∀ y : ℝ, 0 ≤ y → y ≤ L0 / 22 → 1 + y ^ 2 / 6 + y ^ 4 / 120 + 2 * y ^ 6 / 5040 ≤
      1 + (L0 / 22) ^ 2 / 6 + (L0 / 22) ^ 4 / 120 + 2 * (L0 / 22) ^ 6 / 5040 := by
    intro y hy0 hy1
    have a2 := pow_le_pow_left₀ hy0 hy1 2
    have a4 := pow_le_pow_left₀ hy0 hy1 4
    have a6 := pow_le_pow_left₀ hy0 hy1 6
    linarith
  refine le_trans (hp τ h0.le h1) ?_
  unfold L0 kap; norm_num

theorem one_le_sinh_div {τ : ℝ} (h0 : 0 < τ) : 1 ≤ Real.sinh τ / τ := by
  rw [le_div_iff₀ h0, one_mul]; exact Real.self_le_sinh_iff.mpr h0.le

theorem L0_le_log : L0 ≤ Real.log (1 / r2) := by
  rw [Real.le_log_iff_exp_le (by unfold r2; norm_num)]
  have h := Real.exp_bound' (x := L0) (by unfold L0; norm_num) (by unfold L0; norm_num) (n := 10) (by norm_num)
  refine le_trans h ?_
  unfold L0 r2
  simp only [Finset.sum_range_succ, Finset.sum_range_zero, Nat.factorial]
  norm_num

theorem log_le_Lam : Real.log (1 / r2) ≤ Lam := by
  rw [Real.log_le_iff_le_exp (by unfold r2; norm_num)]
  have h := Real.exp_bound (x := Lam) (by unfold Lam; rw [abs_le]; constructor <;> norm_num) (n := 10) (by norm_num)
  have h' := (abs_le.mp h).1
  have hl : (1 : ℝ) / r2 ≤ (∑ m ∈ Finset.range 10, Lam ^ m / m.factorial) - |Lam| ^ 10 * ((10 : ℕ).succ / ((10 : ℕ).factorial * 10)) := by
    rw [abs_of_pos (by unfold Lam; norm_num)]
    unfold Lam r2
    simp only [Finset.sum_range_succ, Finset.sum_range_zero, Nat.factorial]
    norm_num
  linarith

theorem log_r2_pos : 0 < Real.log (1 / r2) := Real.log_pos (by unfold r2; norm_num)

theorem exp_neg_log : Real.exp (-Real.log (1 / r2)) = r2 := by
  rw [Real.exp_neg, Real.exp_log (by unfold r2; norm_num)]; field_simp

/-! ## The three conditions for all θ -/


theorem cwOK : CwOK N cw := by
  refine ⟨by norm_num [N], ?_⟩
  have hb : cw.all (fun e => decide (0 < e.1 ∧ 0 < e.2.1 ∧ 0 < e.2.2 ∧ e.2.2 ∣ N)) = true := by decide
  intro e he
  exact of_decide_eq_true (List.all_eq_true.mp hb e he)

theorem wf0 : cfg0.wf = true := by decide
theorem wf1 : cfg1.wf = true := by decide
theorem wf2 : cfg2.wf = true := by decide

noncomputable def F : ℂ → ℂ := Fc N cw

/-- (C0): `‖F(e^{iθ})‖ ≤ exp(N w0)` for every real θ. -/
theorem C0 (hc0 : rangeOK cfg0 14 6 0 (2 ^ 6) = true) (θ : ℝ) : ‖F (exp (θ * I))‖ ≤ Real.exp (N * w0) := by
  have h := circle_bound cfg0 wf0 14 6 hc0 N cwOK θ
  have hρ : ((cfg0.ρ : ℝ) : ℂ) = 1 := by simp [Cfg.ρ, cfg0]
  rw [hρ, one_mul] at h
  have hT : cfg0.T - Ext cfg0.ext θ = w0 := by
    simp only [Cfg.T, cfg0, Ext, SZ.r_ofNat, sub_zero, w0]; norm_num
  rw [hT] at h
  exact h

/-- (C1) at radius `R1`, with the extra term `2n(kap c⁺ - c⁻)`, `c = sig cos(nθ)` (n = 1, sig = +1). -/
theorem C1 (hc1 : rangeOK cfg1 14 6 0 (2 ^ 6) = true) (θ : ℝ) : ‖F ((R1 : ℂ) * exp (θ * I))‖ *
    Real.exp (N * (2 * (1 : ℕ) * (kap * max 0 ((1 : ℝ) * Real.cos ((1 : ℕ) * θ))
      - max 0 (-((1 : ℝ) * Real.cos ((1 : ℕ) * θ)))))) ≤ Real.exp (N * (a + lam)) := by
  have h := circle_bound cfg1 wf1 14 6 hc1 N cwOK θ
  have hR : cfg1.ρ = R1 := by simp only [Cfg.ρ, cfg1, R1]; norm_num
  have hT : cfg1.T = a + lam := by simp only [Cfg.T, cfg1, SZ.r_ofNat, a, lam]; norm_num
  rw [hR, hT] at h
  have hk1 : (1 : ℝ) ≤ kap := by unfold kap; norm_num
  have hext : 2 * (1 : ℕ) * (kap * max 0 ((1 : ℝ) * Real.cos ((1 : ℕ) * θ))
      - max 0 (-((1 : ℝ) * Real.cos ((1 : ℕ) * θ)))) = Ext cfg1.ext θ := by
    simp only [cfg1, Ext, sigR, Bool.false_eq_true, ite_false, Nat.cast_one, one_mul]
    have hk : ((100006127 : ℕ) : ℝ) / ((100000000 : ℕ) : ℝ) = kap := by unfold kap; norm_num
    rw [hk]
    rcases le_total 0 (Real.cos θ) with hc | hc
    · rw [max_eq_right hc, max_eq_left (by linarith), max_eq_left (by nlinarith)]; ring
    · rw [max_eq_left hc, max_eq_right (by linarith), max_eq_right (by nlinarith)]; ring
  rw [hext]
  unfold F
  calc ‖Fc N cw ((R1 : ℂ) * exp (θ * I))‖ * Real.exp (N * Ext cfg1.ext θ)
      ≤ Real.exp (N * (a + lam - Ext cfg1.ext θ)) * Real.exp (N * Ext cfg1.ext θ) :=
        mul_le_mul_of_nonneg_right h (Real.exp_pos _).le
    _ = Real.exp (N * (a + lam)) := by rw [← Real.exp_add]; ring_nf

/-- (C2): `‖F(e^{-ℓ + iθ})‖ ≤ exp(N (w0 + w1 Lam))`, `ℓ = log(1/r2)`. -/
theorem C2 (hc2 : rangeOK cfg2 14 6 0 (2 ^ 6) = true) (θ : ℝ) : ‖F (exp (-(Real.log (1 / r2) : ℝ) + θ * I))‖ ≤ Real.exp (N * (w0 + w1 * Lam)) := by
  have h := circle_bound cfg2 wf2 14 6 hc2 N cwOK θ
  have hρ : cfg2.ρ = r2 := by simp only [Cfg.ρ, cfg2, r2]; norm_num
  have he : exp (-((Real.log (1 / r2) : ℝ) : ℂ) + θ * I) = ((r2 : ℝ) : ℂ) * exp (θ * I) := by
    rw [Complex.exp_add, ← Complex.ofReal_neg, ← Complex.ofReal_exp, exp_neg_log]
  have hT : cfg2.T - Ext cfg2.ext θ = w0 + w1 * Lam := by
    simp only [Cfg.T, cfg2, Ext, SZ.r_ofNat, sub_zero, w0, w1, Lam]; norm_num
  rw [hρ, hT] at h
  unfold F
  rw [he]; exact h

/-- `‖F(z)‖ = exp(N W(z))` off the unit circle. -/
theorem Wlog_eq (z : ℂ) (hz : ‖z‖ ≠ 1) : ‖F z‖ = Real.exp (N * Wlog cw z) :=
  norm_Fc_of_ne N cw cwOK z (fun e he => cyclo_ne_zero_of_norm_ne_one e.1 (cwOK.2 e he).1 z hz)

/-! ## The certificate in T4's format, fully checked -/

/-- `F = ∏_q Φ_q^{N c_q}` as an integer polynomial. -/
noncomputable def Fpoly : ℤ[X] := (cw.map (fun e => cyclotomic e.1 ℤ ^ (N / e.2.2 * e.2.1))).prod

/-- The certificate as T4's `CertData` (`BoydTeam.T4.CertLemma`). -/
noncomputable def Cdata : BoydTeam.T4.CertData := ⟨1, 1, 22, a, lam, w0, w1, R1, r2, Lam, kap, N, Fpoly⟩

theorem map_eval_prod (M : ℕ) (l : CertW) (z : ℂ) :
    ((l.map (fun e => cyclotomic e.1 ℤ ^ (M / e.2.2 * e.2.1))).prod.map (algebraMap ℤ ℂ)).eval z =
      Fc M l z := by
  unfold Fc
  induction l with
  | nil => simp
  | cons e l ih =>
    simp only [List.map_cons, List.prod_cons, Polynomial.map_mul, Polynomial.eval_mul, ih,
      Polynomial.map_pow, Polynomial.eval_pow, map_cyclotomic]

theorem monic_prod (M : ℕ) (l : CertW) : (l.map (fun e => cyclotomic e.1 ℤ ^ (M / e.2.2 * e.2.1))).prod.Monic := by
  induction l with
  | nil => simp
  | cons e l ih =>
    simp only [List.map_cons, List.prod_cons]
    exact ((cyclotomic.monic e.1 ℤ).pow _).mul ih

theorem Cdata_eval (z : ℂ) : Cdata.Fc.eval z = F z := map_eval_prod N cw z

/-- **The certificate is valid** (all of T4's `CertValid`), from the three kernel checks. -/
theorem valid (hc0 : rangeOK cfg0 14 6 0 (2 ^ 6) = true) (hc1 : rangeOK cfg1 14 6 0 (2 ^ 6) = true)
    (hc2 : rangeOK cfg2 14 6 0 (2 ^ 6) = true) : BoydTeam.T4.CertValid L0 Cdata where
  hN := by norm_num [Cdata, N]
  hsig := Or.inl rfl
  hn := le_rfl
  hF0 := by
    exact (monic_prod N cw).ne_zero
  hFroots := by
    intro z hz
    by_contra hne
    have h0 : Cdata.Fc.eval z = 0 := (Polynomial.mem_roots'.mp hz).2
    rw [Cdata_eval] at h0
    have h1 := Wlog_eq z hne
    rw [h0, norm_zero] at h1
    exact (Real.exp_pos _).ne' h1.symm
  hd0 := by norm_num [Cdata]
  hR1 := by simpa [Cdata] using exp_L0_22
  hr2 := by unfold Cdata r2; norm_num
  hr2L := by
    have h := L0_le_log
    have hr : (0 : ℝ) < r2 := by unfold r2; norm_num
    show r2 ≤ Real.exp (-L0)
    rw [one_div, Real.log_inv, le_neg] at h
    calc r2 = Real.exp (Real.log r2) := (Real.exp_log hr).symm
      _ ≤ Real.exp (-L0) := Real.exp_le_exp.mpr h
  hLam := log_le_Lam
  hkap := by
    show Real.sinh ((1 : ℕ) * L0 / 22) / ((1 : ℕ) * L0 / 22) ≤ kap
    simp only [Nat.cast_one, one_mul]
    exact sinh_div_le_kap (by unfold L0; norm_num) le_rfl
  hw1 := by unfold Cdata w1; norm_num
  C0 := by
    intro θ
    show ‖Cdata.Fc.eval (exp (θ * I))‖ ≤ Real.exp (N * min a w0)
    rw [Cdata_eval, min_eq_right (by unfold a w0; norm_num)]
    exact C0 hc0 θ
  C1 := by
    intro θ
    show ‖Cdata.Fc.eval ((R1 : ℂ) * exp (θ * I))‖ * Real.exp (N * (2 * (1 : ℕ) * (kap * max 0 ((1 : ℝ) *
      Real.cos ((1 : ℕ) * θ)) - max 0 (-((1 : ℝ) * Real.cos ((1 : ℕ) * θ)))))) ≤ Real.exp (N * (a + lam))
    rw [Cdata_eval]
    exact C1 hc1 θ
  C2 := by
    intro θ
    show ‖Cdata.Fc.eval ((r2 : ℂ) * exp (θ * I))‖ ≤ Real.exp (N * (w0 + w1 * Lam))
    rw [Cdata_eval]
    have h := C2 hc2 θ
    have he : exp (-((Real.log (1 / r2) : ℝ) : ℂ) + θ * I) = ((r2 : ℝ) : ℂ) * exp (θ * I) := by
      rw [Complex.exp_add, ← Complex.ofReal_neg, ← Complex.ofReal_exp, exp_neg_log]
    rw [he] at h; exact h

end BoydTeam.T6.K2D22
