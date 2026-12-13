import GodelMonodromy.BoydTeam.T3.DatumAffine
import GodelMonodromy.BoydTeam.T3.Wire45
import GodelMonodromy.BoydTeam.T7.Wire3

/-!
# T3: the bb mode (Schur box branch and bound) for T10's datum, m = 3, 4, 5 (AI-only, unrefereed, 12 Dec 2026)

For `D = datum k hk P ..` with `D.m = m ∈ {3, 4, 5}`: if the program's B&B result for the cell holds
(`RemBound3` of T7, `RemBound4/5` of T3, checked by T7's kernel box trees), `x = log M(P) ∈ [x1, x2]`, the cell's
I-box contains the actual `-O_n` (`lo_n ≤ -Oout P n ≤ hi_n`, `n < m`; in the program this is the certificate
bound `B(n,+)`, `B(n,-)`), and `T = m - B(m,sig) - 2 m sh` (the program's threshold), then the cell is accepted
in mode `BoydF345Chain.Mode.bb` for `D`: `datum_bb3`, `datum_bb4`, `datum_bb5`.  Nothing else is assumed:
the γ's are those of the datum's inside chain, `I_n = C_n + Sl_n γ_n` is the affine formula (`datum_I_affine`),
`I_n = -O_n` below `m` is T4's `I_eq_neg_O`, and the product form of S0 is `lemma_S0`.
-/

namespace BoydTeam.T3

open Polynomial BoydAssembly BoydTeam.T2 BoydF345A.SchurAlgebra5

section
variable {k : ℕ} (hk : k ≤ 5) (P : ℤ[X]) (hP : Admissible P) (hu : IsUnit (P.coeff 0)) (hr : ¬ Reciprocal P)
  (hkP : kIn P = k)

/-- `I_n = -O_n` below the first nonzero index. -/
theorem datum_I_neg_O (n : ℕ) (h1 : 1 ≤ n) (h2 : n < (BoydTeam.T10.datum k hk P hP hu hr hkP).m) :
    (BoydTeam.T10.datum k hk P hP hu hr hkP).I n = -BoydTeam.T4.Oout P n := by
  rw [BoydTeam.T10.datum_I, BoydTeam.T4.I_eq_neg_O hP.monic hu hr n h1 (by rwa [BoydTeam.T10.datum_m] at h2)]

theorem C_irrel (S K a b c d e : ℝ) :
    C1 S K a b c d e = C1 S K a 0 0 0 0 ∧ C2 S K a b c d e = C2 S K a b 0 0 0 ∧
    C3 S K a b c d e = C3 S K a b c 0 0 ∧ C4 S K a b c d e = C4 S K a b c d 0 ∧
    C5 S K a b c d e = C5 S K a b c d 0 := ⟨rfl, rfl, rfl, rfl, rfl⟩

/-- `|γ_j| ≤ 1` for the datum's inside chain, `1 ≤ j ≤ m`. -/
theorem datum_gam_le (j : ℕ) (h1 : 1 ≤ j) (h2 : j ≤ (BoydTeam.T10.datum k hk P hP hu hr hkP).m) :
    |(dcin k P hP hu hr hkP).γ j| ≤ 1 :=
  (BoydTeam.T4.schurChooser k P hP hu hr hkP).hγin j h1 h2

/-- Lemma S0, product form, for the datum (γ's of the inside chain). -/
theorem datum_S0 :
    |(((BoydTeam.T10.datum k hk P hP hu hr hkP).S (BoydTeam.T10.datum k hk P hP hu hr hkP).m : ℚ) : ℝ)| ≤
      4 * ((BoydTeam.T10.datum k hk P hP hu hr hkP).m : ℝ) * Real.sinh (xOut P) *
        ∏ j ∈ Finset.Ico 1 (BoydTeam.T10.datum k hk P hP hu hr hkP).m, (1 - (dcin k P hP hu hr hkP).γ j ^ 2) := by
  set D := BoydTeam.T10.datum k hk P hP hu hr hkP with hD
  set R := BoydTeam.T4.schurChooser k P hP hu hr hkP
  have hS : ((D.S D.m : ℚ) : ℝ) = D.I D.m - D.Im' := by rw [D.hS, D.hO]; ring
  have h := (BoydF345A.S0Index.lemma_S0 D.m (xOut P) D.C (D.I D.m) D.Im' D.γm D.γm' _ D.γ
    (xOut_pos_of hP hu hr).le D.hγ D.hγm D.hγm' D.hI D.hI' hS).1
  have hp : ∏ j ∈ Finset.Ico 1 D.m, (1 - D.γ j ^ 2) = ∏ j ∈ Finset.Ico 1 D.m, (1 - R.cin.γ j ^ 2) :=
    (R.prod_gpad R.cin.γ (fun _ _ _ => rfl)).symm
  rw [hp] at h
  exact h

theorem datum_In {n : ℕ} (h1 : 1 ≤ n) (h2 : n ≤ (BoydTeam.T10.datum k hk P hP hu hr hkP).m) :
    (BoydTeam.T10.datum k hk P hP hu hr hkP).I n =
      BoydTeam.T10.CenAll5 n (Real.sinh (xOut P)) (Real.cosh (xOut P)) (dcin k P hP hu hr hkP).γ
        + 2 * (n : ℝ) * Real.sinh (xOut P) *
          (∏ j ∈ Finset.Ico 1 n, (1 - (dcin k P hP hu hr hkP).γ j ^ 2)) * (dcin k P hP hu hr hkP).γ n :=
  datum_I_affine hk P hP hu hr hkP n h1 h2

end

theorem prod_Ico1 (f : ℕ → ℝ) :
    ∏ j ∈ Finset.Ico 1 1, f j = 1 ∧ ∏ j ∈ Finset.Ico 1 2, f j = f 1 ∧
    ∏ j ∈ Finset.Ico 1 3, f j = f 1 * f 2 ∧ ∏ j ∈ Finset.Ico 1 4, f j = f 1 * f 2 * f 3 ∧
    ∏ j ∈ Finset.Ico 1 5, f j = f 1 * f 2 * f 3 * f 4 := by
  refine ⟨by simp, ?_, ?_, ?_, ?_⟩ <;>
    (rw [Finset.prod_Ico_eq_prod_range]; simp [Finset.prod_range_succ])

section
variable {k : ℕ} (hk : k ≤ 5) (P : ℤ[X]) (hP : Admissible P) (hu : IsUnit (P.coeff 0)) (hr : ¬ Reciprocal P)
  (hkP : kIn P = k)


theorem datum_In1 (h : 1 ≤ (BoydTeam.T10.datum k hk P hP hu hr hkP).m) : (BoydTeam.T10.datum k hk P hP hu hr hkP).I 1 = In1 (xOut P) ((dcin k P hP hu hr hkP).γ 1) := by
  rw [datum_In hk P hP hu hr hkP le_rfl h, (cenAll5_eq _ _ _).1, (C_irrel _ _ _ _ _ _ _).1, (prod_Ico1 _).1, In1]
  push_cast; ring

theorem datum_In2 (h : 2 ≤ (BoydTeam.T10.datum k hk P hP hu hr hkP).m) : (BoydTeam.T10.datum k hk P hP hu hr hkP).I 2 = In2 (xOut P) ((dcin k P hP hu hr hkP).γ 1) ((dcin k P hP hu hr hkP).γ 2) := by
  rw [datum_In hk P hP hu hr hkP (by norm_num) h, (cenAll5_eq _ _ _).2.1, (C_irrel _ _ _ _ _ _ _).2.1,
    (prod_Ico1 _).2.1, In2]
  push_cast; ring

theorem datum_In3 (h : 3 ≤ (BoydTeam.T10.datum k hk P hP hu hr hkP).m) : (BoydTeam.T10.datum k hk P hP hu hr hkP).I 3 = In3 (xOut P) ((dcin k P hP hu hr hkP).γ 1) ((dcin k P hP hu hr hkP).γ 2) ((dcin k P hP hu hr hkP).γ 3) := by
  rw [datum_In hk P hP hu hr hkP (by norm_num) h, (cenAll5_eq _ _ _).2.2.1, (C_irrel _ _ _ _ _ _ _).2.2.1,
    (prod_Ico1 _).2.2.1, In3]
  push_cast; ring

theorem datum_In4 (h : 4 ≤ (BoydTeam.T10.datum k hk P hP hu hr hkP).m) : (BoydTeam.T10.datum k hk P hP hu hr hkP).I 4 = In4 (xOut P) ((dcin k P hP hu hr hkP).γ 1) ((dcin k P hP hu hr hkP).γ 2) ((dcin k P hP hu hr hkP).γ 3) ((dcin k P hP hu hr hkP).γ 4) := by
  rw [datum_In hk P hP hu hr hkP (by norm_num) h, (cenAll5_eq _ _ _).2.2.2.1,
    (prod_Ico1 _).2.2.2.1, In4]
  push_cast; ring

theorem datum_In5 (h : 5 ≤ (BoydTeam.T10.datum k hk P hP hu hr hkP).m) : (BoydTeam.T10.datum k hk P hP hu hr hkP).I 5 = In5 (xOut P) ((dcin k P hP hu hr hkP).γ 1) ((dcin k P hP hu hr hkP).γ 2) ((dcin k P hP hu hr hkP).γ 3) ((dcin k P hP hu hr hkP).γ 4) ((dcin k P hP hu hr hkP).γ 5) := by
  rw [datum_In hk P hP hu hr hkP (by norm_num) h, (cenAll5_eq _ _ _).2.2.2.2,
    (prod_Ico1 _).2.2.2.2, In5]
  push_cast; ring

/-- **bb mode for the datum, m = 4.** -/
theorem datum_bb4 (hm : (BoydTeam.T10.datum k hk P hP hu hr hkP).m = 4) {sig : ℤ} {x1 x2 lo1 hi1 lo2 hi2 lo3 hi3 T : ℚ}
    (hrem : RemBound4 sig x1 x2 lo1 hi1 lo2 hi2 lo3 hi3 T) (hx1 : (x1 : ℝ) ≤ (xOut P)) (hx2 : (xOut P) ≤ (x2 : ℝ))
    (hl1 : (lo1 : ℝ) ≤ -BoydTeam.T4.Oout P 1) (hh1 : -BoydTeam.T4.Oout P 1 ≤ (hi1 : ℝ))
    (hl2 : (lo2 : ℝ) ≤ -BoydTeam.T4.Oout P 2) (hh2 : -BoydTeam.T4.Oout P 2 ≤ (hi2 : ℝ))
    (hl3 : (lo3 : ℝ) ≤ -BoydTeam.T4.Oout P 3) (hh3 : -BoydTeam.T4.Oout P 3 ≤ (hi3 : ℝ))
    {sh Bm : ℝ} (hT : (T : ℝ) = (BoydTeam.T10.datum k hk P hP hu hr hkP).m - Bm - 2 * (BoydTeam.T10.datum k hk P hP hu hr hkP).m * sh) :
    BoydF345Chain.Mode (BoydTeam.T10.datum k hk P hP hu hr hkP).m (xOut P) sh Bm
      (((BoydTeam.T10.datum k hk P hP hu hr hkP).S (BoydTeam.T10.datum k hk P hP hu hr hkP).m : ℚ) : ℝ) ((BoydTeam.T10.datum k hk P hP hu hr hkP).I (BoydTeam.T10.datum k hk P hP hu hr hkP).m) (sig : ℝ) := by
  refine BoydF345Chain.Mode.bb (T : ℝ) hT ?_
  have e1 := datum_I_neg_O hk P hP hu hr hkP 1 le_rfl (by omega)
  have e2 := datum_I_neg_O hk P hP hu hr hkP 2 (by norm_num) (by omega)
  have e3 := datum_I_neg_O hk P hP hu hr hkP 3 (by norm_num) (by omega)
  rw [datum_In1 hk P hP hu hr hkP (by omega)] at e1
  rw [datum_In2 hk P hP hu hr hkP (by omega)] at e2
  rw [datum_In3 hk P hP hu hr hkP (by omega)] at e3
  have hS0 := datum_S0 hk P hP hu hr hkP
  rw [hm, (prod_Ico1 _).2.2.2.1] at hS0
  have hI := datum_In4 hk P hP hu hr hkP (by omega)
  have hγ := fun j (h1 : 1 ≤ j) (h2 : j ≤ 4) => datum_gam_le hk P hP hu hr hkP j h1 (by omega)
  have key := hbb_of_rem4 (Im := (BoydTeam.T10.datum k hk P hP hu hr hkP).I 4) hrem hx1 hx2 (xOut_pos_of hP hu hr).le (hγ 1 le_rfl (by norm_num))
    (hγ 2 (by norm_num) (by norm_num)) (hγ 3 (by norm_num) (by norm_num)) (hγ 4 (by norm_num) le_rfl)
    (by rw [e1]; exact hl1) (by rw [e1]; exact hh1) (by rw [e2]; exact hl2) (by rw [e2]; exact hh2) (by rw [e3]; exact hl3) (by rw [e3]; exact hh3) hI
    (by push_cast at hS0; exact hS0)
  rw [hm]; push_cast; exact key

/-- **bb mode for the datum, m = 5.** -/
theorem datum_bb5 (hm : (BoydTeam.T10.datum k hk P hP hu hr hkP).m = 5) {sig : ℤ} {x1 x2 lo1 hi1 lo2 hi2 lo3 hi3 lo4 hi4 T : ℚ}
    (hrem : RemBound5 sig x1 x2 lo1 hi1 lo2 hi2 lo3 hi3 lo4 hi4 T) (hx1 : (x1 : ℝ) ≤ (xOut P)) (hx2 : (xOut P) ≤ (x2 : ℝ))
    (hl1 : (lo1 : ℝ) ≤ -BoydTeam.T4.Oout P 1) (hh1 : -BoydTeam.T4.Oout P 1 ≤ (hi1 : ℝ))
    (hl2 : (lo2 : ℝ) ≤ -BoydTeam.T4.Oout P 2) (hh2 : -BoydTeam.T4.Oout P 2 ≤ (hi2 : ℝ))
    (hl3 : (lo3 : ℝ) ≤ -BoydTeam.T4.Oout P 3) (hh3 : -BoydTeam.T4.Oout P 3 ≤ (hi3 : ℝ))
    (hl4 : (lo4 : ℝ) ≤ -BoydTeam.T4.Oout P 4) (hh4 : -BoydTeam.T4.Oout P 4 ≤ (hi4 : ℝ))
    {sh Bm : ℝ} (hT : (T : ℝ) = (BoydTeam.T10.datum k hk P hP hu hr hkP).m - Bm - 2 * (BoydTeam.T10.datum k hk P hP hu hr hkP).m * sh) :
    BoydF345Chain.Mode (BoydTeam.T10.datum k hk P hP hu hr hkP).m (xOut P) sh Bm
      (((BoydTeam.T10.datum k hk P hP hu hr hkP).S (BoydTeam.T10.datum k hk P hP hu hr hkP).m : ℚ) : ℝ) ((BoydTeam.T10.datum k hk P hP hu hr hkP).I (BoydTeam.T10.datum k hk P hP hu hr hkP).m) (sig : ℝ) := by
  refine BoydF345Chain.Mode.bb (T : ℝ) hT ?_
  have e1 := datum_I_neg_O hk P hP hu hr hkP 1 le_rfl (by omega)
  have e2 := datum_I_neg_O hk P hP hu hr hkP 2 (by norm_num) (by omega)
  have e3 := datum_I_neg_O hk P hP hu hr hkP 3 (by norm_num) (by omega)
  have e4 := datum_I_neg_O hk P hP hu hr hkP 4 (by norm_num) (by omega)
  rw [datum_In1 hk P hP hu hr hkP (by omega)] at e1
  rw [datum_In2 hk P hP hu hr hkP (by omega)] at e2
  rw [datum_In3 hk P hP hu hr hkP (by omega)] at e3
  rw [datum_In4 hk P hP hu hr hkP (by omega)] at e4
  have hS0 := datum_S0 hk P hP hu hr hkP
  rw [hm, (prod_Ico1 _).2.2.2.2] at hS0
  have hI := datum_In5 hk P hP hu hr hkP (by omega)
  have hγ := fun j (h1 : 1 ≤ j) (h2 : j ≤ 5) => datum_gam_le hk P hP hu hr hkP j h1 (by omega)
  have key := hbb_of_rem5 (Im := (BoydTeam.T10.datum k hk P hP hu hr hkP).I 5) hrem hx1 hx2 (xOut_pos_of hP hu hr).le (hγ 1 le_rfl (by norm_num))
    (hγ 2 (by norm_num) (by norm_num)) (hγ 3 (by norm_num) (by norm_num)) (hγ 4 (by norm_num) (by norm_num))
    (hγ 5 (by norm_num) le_rfl)
    (by rw [e1]; exact hl1) (by rw [e1]; exact hh1) (by rw [e2]; exact hl2) (by rw [e2]; exact hh2) (by rw [e3]; exact hl3) (by rw [e3]; exact hh3) (by rw [e4]; exact hl4) (by rw [e4]; exact hh4) hI
    (by push_cast at hS0; exact hS0)
  rw [hm]; push_cast; exact key

/-- **bb mode for the datum, m = 3** (T7's `RemBound3`). -/
theorem datum_bb3 (hm : (BoydTeam.T10.datum k hk P hP hu hr hkP).m = 3) {sig : ℤ} {x1 x2 lo1 hi1 lo2 hi2 T : ℚ}
    (hrem : BoydTeam.T7.Rem3.RemBound3 sig x1 x2 lo1 hi1 lo2 hi2 T) (hx1 : (x1 : ℝ) ≤ (xOut P)) (hx2 : (xOut P) ≤ (x2 : ℝ))
    (hl1 : (lo1 : ℝ) ≤ -BoydTeam.T4.Oout P 1) (hh1 : -BoydTeam.T4.Oout P 1 ≤ (hi1 : ℝ))
    (hl2 : (lo2 : ℝ) ≤ -BoydTeam.T4.Oout P 2) (hh2 : -BoydTeam.T4.Oout P 2 ≤ (hi2 : ℝ))
    {sh Bm : ℝ} (hT : (T : ℝ) = (BoydTeam.T10.datum k hk P hP hu hr hkP).m - Bm - 2 * (BoydTeam.T10.datum k hk P hP hu hr hkP).m * sh) :
    BoydF345Chain.Mode (BoydTeam.T10.datum k hk P hP hu hr hkP).m (xOut P) sh Bm
      (((BoydTeam.T10.datum k hk P hP hu hr hkP).S (BoydTeam.T10.datum k hk P hP hu hr hkP).m : ℚ) : ℝ) ((BoydTeam.T10.datum k hk P hP hu hr hkP).I (BoydTeam.T10.datum k hk P hP hu hr hkP).m) (sig : ℝ) := by
  refine BoydF345Chain.Mode.bb (T : ℝ) hT ?_
  have e1 := datum_I_neg_O hk P hP hu hr hkP 1 le_rfl (by omega)
  have e2 := datum_I_neg_O hk P hP hu hr hkP 2 (by norm_num) (by omega)
  rw [datum_In1 hk P hP hu hr hkP (by omega)] at e1
  rw [datum_In2 hk P hP hu hr hkP (by omega)] at e2
  have hS0 := datum_S0 hk P hP hu hr hkP
  rw [hm, (prod_Ico1 _).2.2.1] at hS0
  have hI := datum_In3 hk P hP hu hr hkP (by omega)
  have hγ := fun j (h1 : 1 ≤ j) (h2 : j ≤ 3) => datum_gam_le hk P hP hu hr hkP j h1 (by omega)
  have a1 := hγ 1 le_rfl (by norm_num)
  have a2 := hγ 2 (by norm_num) (by norm_num)
  have a3 := hγ 3 (by norm_num) le_rfl
  have f1 : BoydF345.SchurAlgebra3.C1 (Real.sinh (xOut P)) (Real.cosh (xOut P)) ((dcin k P hP hu hr hkP).γ 1) ((dcin k P hP hu hr hkP).γ 2) ((dcin k P hP hu hr hkP).γ 3)
      + 2 * 1 * Real.sinh (xOut P) * (dcin k P hP hu hr hkP).γ 1 = -BoydTeam.T4.Oout P 1 := by rw [← e1]; rfl
  have f2 : BoydF345.SchurAlgebra3.C2 (Real.sinh (xOut P)) (Real.cosh (xOut P)) ((dcin k P hP hu hr hkP).γ 1) ((dcin k P hP hu hr hkP).γ 2) ((dcin k P hP hu hr hkP).γ 3)
      + 2 * 2 * Real.sinh (xOut P) * (1 - (dcin k P hP hu hr hkP).γ 1 ^ 2) * (dcin k P hP hu hr hkP).γ 2 = -BoydTeam.T4.Oout P 2 := by rw [← e2]; rfl
  rcases hrem (xOut P) ((dcin k P hP hu hr hkP).γ 1) ((dcin k P hP hu hr hkP).γ 2) ((dcin k P hP hu hr hkP).γ 3) hx1 hx2 a1 a2 a3 (by rw [f1]; exact hl1) (by rw [f1]; exact hh1) (by rw [f2]; exact hl2) (by rw [f2]; exact hh2) with h | h
  · left
    have f3 : In3 (xOut P) ((dcin k P hP hu hr hkP).γ 1) ((dcin k P hP hu hr hkP).γ 2) ((dcin k P hP hu hr hkP).γ 3) =
        BoydF345.SchurAlgebra3.C3 (Real.sinh (xOut P)) (Real.cosh (xOut P)) ((dcin k P hP hu hr hkP).γ 1) ((dcin k P hP hu hr hkP).γ 2) ((dcin k P hP hu hr hkP).γ 3)
          + 2 * 3 * Real.sinh (xOut P) * (1 - (dcin k P hP hu hr hkP).γ 1 ^ 2) * (1 - (dcin k P hP hu hr hkP).γ 2 ^ 2) * (dcin k P hP hu hr hkP).γ 3 := rfl
    rw [hm, hI, f3]; push_cast; exact h
  · right
    obtain ⟨b1, _⟩ := one_sub_sq_mem a1
    obtain ⟨b2, c2⟩ := one_sub_sq_mem a2
    have hsh : 0 ≤ Real.sinh (xOut P) := Real.sinh_nonneg_iff.mpr (xOut_pos_of hP hu hr).le
    have hA : 0 ≤ 4 * Real.sinh (xOut P) * (1 - (dcin k P hP hu hr hkP).γ 1 ^ 2) := by positivity
    have : 4 * Real.sinh (xOut P) * (1 - (dcin k P hP hu hr hkP).γ 1 ^ 2) * (1 - (dcin k P hP hu hr hkP).γ 2 ^ 2) ≤ 4 * Real.sinh (xOut P) * (1 - (dcin k P hP hu hr hkP).γ 1 ^ 2) := by
      have := mul_le_mul_of_nonneg_left c2 hA; linarith
    rw [hm]; push_cast at hS0 ⊢
    nlinarith

end

end BoydTeam.T3

#print axioms BoydTeam.T3.datum_bb3
#print axioms BoydTeam.T3.datum_bb4
#print axioms BoydTeam.T3.datum_bb5
