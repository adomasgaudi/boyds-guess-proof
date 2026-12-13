/-
T6 (AI-only, unrefereed, 13 Dec 2026).  Side conditions of the radii (`Raw.SideOK`) for `L0 = 4218070/10^7`:
`exp(L0/d0) ≤ R1`, `r2 ≤ exp(-L0)`, `log(1/r2) ≤ Lam`, `sinh(nL0/d0)/(nL0/d0) ≤ kap`, proved from Mathlib's
`Real.exp_bound`, `Real.exp_bound'` and `BoydF345A.Elementary.sinh_div_le_up` by `norm_num`.
One theorem per pair `(d0, n)` used by a stage.
-/
import GodelMonodromy.BoydTeam.T6.CertRawConv
import GodelMonodromy.BoydF345A.Elementary

namespace BoydTeam.T6.Raw

noncomputable def L0R : ℝ := 4218070 / 10 ^ 7

theorem r2_le : (r2N.1 : ℝ) / r2N.2 ≤ Real.exp (-L0R) := by
  have h := Real.exp_bound' (x := L0R) (by unfold L0R; norm_num) (by unfold L0R; norm_num) (n := 10) (by norm_num)
  have hpos : (0 : ℝ) < (r2N.1 : ℝ) / r2N.2 := by unfold r2N; norm_num
  have hb : Real.exp L0R ≤ 1 / ((r2N.1 : ℝ) / r2N.2) := by
    refine le_trans h ?_
    unfold L0R r2N
    simp only [Finset.sum_range_succ, Finset.sum_range_zero, Nat.factorial]
    norm_num
  rw [Real.exp_neg, ← one_div, le_div_iff₀ (Real.exp_pos _), mul_comm, ← le_div_iff₀ hpos]
  exact hb

theorem log_le_LamQ : Real.log (1 / ((r2N.1 : ℝ) / r2N.2)) ≤ qR LamQ := by
  rw [Real.log_le_iff_le_exp (by unfold r2N; norm_num)]
  have hL : qR LamQ = 4218095 / 10000000 := by unfold qR LamQ; norm_num
  rw [hL]
  have h := Real.exp_bound (x := 4218095 / 10000000) (by rw [abs_le]; constructor <;> norm_num) (n := 10)
    (by norm_num)
  have h' := (abs_le.mp h).1
  have hl : 1 / ((r2N.1 : ℝ) / r2N.2) ≤ (∑ m ∈ Finset.range 10, ((4218095 : ℝ) / 10000000) ^ m / m.factorial)
      - |(4218095 : ℝ) / 10000000| ^ 10 * ((10 : ℕ).succ / ((10 : ℕ).factorial * 10)) := by
    rw [abs_of_pos (by norm_num)]
    unfold r2N
    simp only [Finset.sum_range_succ, Finset.sum_range_zero, Nat.factorial]
    norm_num
  linarith

theorem expR1 (d0 : ℕ) (hd : 22 ≤ d0) (R1 : ℕ × ℕ) (_hR : 0 < R1.2)
    (hnum : (∑ m ∈ Finset.range 5, (L0R / d0) ^ m / m.factorial) + (L0R / d0) ^ 5 * (5 + 1) / ((5 : ℕ).factorial * 5)
      ≤ (R1.1 : ℝ) / R1.2) : Real.exp (L0R / d0) ≤ (R1.1 : ℝ) / R1.2 := by
  have hd' : (22 : ℝ) ≤ d0 := by exact_mod_cast hd
  have h0 : 0 ≤ L0R / d0 := by unfold L0R; positivity
  have h1 : L0R / d0 ≤ 1 := by
    rw [div_le_one (by linarith)]; unfold L0R; linarith
  exact le_trans (Real.exp_bound' h0 h1 (n := 5) (by norm_num)) (by exact_mod_cast hnum)

theorem kapB (y : ℝ) (h0 : 0 < y) (h1 : y ≤ 1) (kap : ℕ × ℕ)
    (hnum : 1 + y ^ 2 / 6 + y ^ 4 / 120 + 2 * y ^ 6 / 5040 ≤ (kap.1 : ℝ) / kap.2) :
    Real.sinh y / y ≤ (kap.1 : ℝ) / kap.2 :=
  le_trans (BoydF345A.Elementary.sinh_div_le_up h0 h1) hnum


theorem side_22_1 : SideOK L0R 22 1 R1_22 kap_22_1 where
  hd0 := by norm_num
  hR1 := expR1 22 le_rfl R1_22 (by decide) (by
    unfold L0R R1_22; simp only [Finset.sum_range_succ, Finset.sum_range_zero, Nat.factorial]; norm_num)
  hr2L := r2_le
  hLam := log_le_LamQ
  hkap := kapB _ (by unfold L0R; norm_num) (by unfold L0R; norm_num) kap_22_1 (by unfold L0R kap_22_1; norm_num)
  hk1 := by decide
  hkd := by decide

theorem side_22_2 : SideOK L0R 22 2 R1_22 kap_22_2 where
  hd0 := by norm_num
  hR1 := expR1 22 le_rfl R1_22 (by decide) (by
    unfold L0R R1_22; simp only [Finset.sum_range_succ, Finset.sum_range_zero, Nat.factorial]; norm_num)
  hr2L := r2_le
  hLam := log_le_LamQ
  hkap := kapB _ (by unfold L0R; norm_num) (by unfold L0R; norm_num) kap_22_2 (by unfold L0R kap_22_2; norm_num)
  hk1 := by decide
  hkd := by decide

theorem side_31_1 : SideOK L0R 31 1 R1_31 kap_31_1 where
  hd0 := by norm_num
  hR1 := expR1 31 (by norm_num) R1_31 (by decide) (by
    unfold L0R R1_31; simp only [Finset.sum_range_succ, Finset.sum_range_zero, Nat.factorial]; norm_num)
  hr2L := r2_le
  hLam := log_le_LamQ
  hkap := kapB _ (by unfold L0R; norm_num) (by unfold L0R; norm_num) kap_31_1 (by unfold L0R kap_31_1; norm_num)
  hk1 := by decide
  hkd := by decide

theorem side_31_2 : SideOK L0R 31 2 R1_31 kap_31_2 where
  hd0 := by norm_num
  hR1 := expR1 31 (by norm_num) R1_31 (by decide) (by
    unfold L0R R1_31; simp only [Finset.sum_range_succ, Finset.sum_range_zero, Nat.factorial]; norm_num)
  hr2L := r2_le
  hLam := log_le_LamQ
  hkap := kapB _ (by unfold L0R; norm_num) (by unfold L0R; norm_num) kap_31_2 (by unfold L0R kap_31_2; norm_num)
  hk1 := by decide
  hkd := by decide

theorem side_41_1 : SideOK L0R 41 1 R1_41 kap_41_1 where
  hd0 := by norm_num
  hR1 := expR1 41 (by norm_num) R1_41 (by decide) (by
    unfold L0R R1_41; simp only [Finset.sum_range_succ, Finset.sum_range_zero, Nat.factorial]; norm_num)
  hr2L := r2_le
  hLam := log_le_LamQ
  hkap := kapB _ (by unfold L0R; norm_num) (by unfold L0R; norm_num) kap_41_1 (by unfold L0R kap_41_1; norm_num)
  hk1 := by decide
  hkd := by decide

theorem side_41_2 : SideOK L0R 41 2 R1_41 kap_41_2 where
  hd0 := by norm_num
  hR1 := expR1 41 (by norm_num) R1_41 (by decide) (by
    unfold L0R R1_41; simp only [Finset.sum_range_succ, Finset.sum_range_zero, Nat.factorial]; norm_num)
  hr2L := r2_le
  hLam := log_le_LamQ
  hkap := kapB _ (by unfold L0R; norm_num) (by unfold L0R; norm_num) kap_41_2 (by unfold L0R kap_41_2; norm_num)
  hk1 := by decide
  hkd := by decide

end BoydTeam.T6.Raw

namespace BoydTeam.T6

/-- Concatenating two accepted cell ranges. -/
theorem rangeOK_split {c : Cfg} {f k a m b n : ℕ} (h1 : rangeOK c f k a m = true)
    (h2 : rangeOK c f k b n = true) (hb : b = a + m) : rangeOK c f k a (m + n) = true := by
  subst hb; rw [rangeOK_append, h1, h2]; rfl

end BoydTeam.T6
