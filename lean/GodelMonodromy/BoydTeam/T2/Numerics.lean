import GodelMonodromy.BoydAssembly
import GodelMonodromy.BoydF345A.Elementary

/-!
# T2: `StageNumerics` checked inside Lean (AI-only, unrefereed, 12 Dec 2026)

`BoydAssembly.StageNumerics st` was a hypothesis "checked by `pipe.py` / `fverify.check_constants`".  Here it is a
theorem for every stage built the way the programs build it:

* `L0 = 4218070/10^7` (`f_code/flp.py`, line `L0=Fr(4218070,10**7)`), `p2 = 13247180/10^7`
  (`f_code/fverify.py`, `check_constants`);  `p2³ − p2 − 1 > 0` by `norm_num`; `exp(2 L0) > p2³` by the Taylor
  lower bound `Real.sum_le_exp_of_nonneg` (16 terms) and `norm_num`.  No Arb.
* per cell, the program's `sh = R(sinh_up(x2))` (`f345_code/pipe.py`: `R(v) = Fr(int(v*10**7)+1, 10**7)`,
  `sinh_up(x) = x + x³/6 + x⁵/120 + x⁷/5040 + 2x⁹/9!`) is defined here by the same formula on exact rationals
  (`shCode`), and `sinh(x2) ≤ sh` is proved for every cell (`BoydF345A.Elementary.sinh_le_up`,
  `BoydF345Chain.round_up_gt`), given only `0 ≤ slo ≤ shi` and `k · shi ≤ 1`.
* Outside the grid (`i ≥ ns` or `j ≥ nx`, never used by `BoydF345Chain.chain`) the stage's `sh` is padded with
  `sinh(x2)` itself (`padSh`), because `StageNumerics.hshv` quantifies over all `i, j`.

Plain statement of `stageNumerics_of_code`: a stage with `L0`, `p2` as above, `ns, nx > 0`, `0 ≤ slo ≤ shi`,
`k · shi ≤ 1` and the program's per-cell `sh` satisfies `StageNumerics`.  These remaining conditions are
per-stage comparisons of small rationals (decided by `norm_num` when the stage list is written in Lean).
-/

namespace BoydTeam.T2

open BoydAssembly BoydF345Chain

noncomputable section

/-- `L0` of the programs (`flp.py`). -/
def L0q : ℚ := 4218070 / 10 ^ 7
/-- `p2` of the programs (`fverify.check_constants`). -/
def p2q : ℚ := 13247180 / 10 ^ 7

theorem p2_cubic : ((p2q : ℚ) : ℝ) ^ 3 - (p2q : ℝ) - 1 > 0 := by
  unfold p2q; push_cast; norm_num

theorem exp_L0_gt : Real.exp (2 * (L0q : ℝ)) > (p2q : ℝ) ^ 3 := by
  have h := Real.sum_le_exp_of_nonneg (x := 2 * (L0q : ℝ)) (by unfold L0q; push_cast; norm_num) 16
  refine lt_of_lt_of_le ?_ h
  unfold L0q p2q
  push_cast
  simp only [Finset.sum_range_succ, Finset.sum_range_zero, Nat.factorial, Nat.succ_eq_add_one]
  norm_num

/-- `sinh_up` of `pipe.py`, on rationals. -/
def sinhUpQ (x : ℚ) : ℚ := x + x ^ 3 / 6 + x ^ 5 / 120 + x ^ 7 / 5040 + 2 * x ^ 9 / 362880

/-- `R` of `pipe.py`: `Fr(int(v*10**7)+1, 10**7)` (`int` truncates toward 0). -/
def Rup (v : ℚ) : ℚ := ((pyTrunc (v * ((10 ^ 7 : ℕ) : ℚ)) : ℚ) + 1) / ((10 ^ 7 : ℕ) : ℚ)

theorem Rup_gt (v : ℚ) : v < Rup v := round_up_gt v (10 ^ 7) (by norm_num)

/-- The right end `x2` of x-cell `j` in s-cell `i`, exactly as in `pipe.region`. -/
def x2Q (k : ℕ) (slo shi : ℚ) (ns nx i j : ℕ) : ℚ :=
  L0q * (1 - k * (slo + (shi - slo) * i / ns)) * (j + 1) / nx

/-- The program's per-cell `sh = R(sinh_up(x2))`. -/
def shCode (k : ℕ) (slo shi : ℚ) (ns nx i j : ℕ) : ℝ := ((Rup (sinhUpQ (x2Q k slo shi ns nx i j)) : ℚ) : ℝ)

theorem x2Q_cast (k : ℕ) (slo shi : ℚ) (ns nx i j : ℕ) :
    ((x2Q k slo shi ns nx i j : ℚ) : ℝ) =
      (xCell (xTop (L0q : ℝ) (k : ℝ) (sCell (slo : ℝ) (shi : ℝ) ns i).1) nx j).2 := by
  simp only [x2Q, xCell, xTop, sCell]
  push_cast
  ring

theorem x2Q_mem {k : ℕ} {slo shi : ℚ} {ns nx i j : ℕ} (hi : i < ns) (hj : j < nx)
    (h0 : 0 ≤ slo) (h1 : slo ≤ shi) (hk : (k : ℚ) * shi ≤ 1) :
    0 ≤ x2Q k slo shi ns nx i j ∧ x2Q k slo shi ns nx i j ≤ 1 := by
  have hns : (0 : ℚ) < ns := by exact_mod_cast (lt_of_le_of_lt (Nat.zero_le i) hi)
  have hnx : (0 : ℚ) < nx := by exact_mod_cast (lt_of_le_of_lt (Nat.zero_le j) hj)
  have hi' : (i : ℚ) + 1 ≤ ns := by exact_mod_cast hi
  have hj' : (j : ℚ) + 1 ≤ nx := by exact_mod_cast hj
  set s1 := slo + (shi - slo) * i / ns with hs1
  have hfrac0 : 0 ≤ (shi - slo) * i / ns := by
    apply div_nonneg _ hns.le; exact mul_nonneg (by linarith) (Nat.cast_nonneg _)
  have hfrac1 : (shi - slo) * i / ns ≤ shi - slo := by
    rw [div_le_iff₀ hns]; nlinarith
  have hs0 : 0 ≤ s1 := by linarith
  have hs2 : s1 ≤ shi := by linarith
  have hkq : (0 : ℚ) ≤ k := Nat.cast_nonneg _
  have hks0 : 0 ≤ (k : ℚ) * s1 := mul_nonneg hkq hs0
  have hks1 : (k : ℚ) * s1 ≤ 1 := le_trans (mul_le_mul_of_nonneg_left hs2 hkq) hk
  have hL : (0 : ℚ) ≤ L0q ∧ L0q ≤ 1 := by unfold L0q; norm_num
  have ht0 : 0 ≤ L0q * (1 - k * s1) := mul_nonneg hL.1 (by linarith)
  have ht1 : L0q * (1 - k * s1) ≤ 1 := by nlinarith
  have hq0 : 0 ≤ ((j : ℚ) + 1) / nx := div_nonneg (by positivity) hnx.le
  have hq1 : ((j : ℚ) + 1) / nx ≤ 1 := by rw [div_le_one hnx]; exact hj'
  have e : x2Q k slo shi ns nx i j = L0q * (1 - k * s1) * (((j : ℚ) + 1) / nx) := by
    simp only [x2Q, hs1]; ring
  rw [e]
  exact ⟨mul_nonneg ht0 hq0, by nlinarith⟩

/-- `sinh(x2) ≤ sh` on every grid cell (the program's `sh`). -/
theorem sinh_le_shCode {k : ℕ} {slo shi : ℚ} {ns nx i j : ℕ} (hi : i < ns) (hj : j < nx)
    (h0 : 0 ≤ slo) (h1 : slo ≤ shi) (hk : (k : ℚ) * shi ≤ 1) :
    Real.sinh (xCell (xTop (L0q : ℝ) (k : ℝ) (sCell (slo : ℝ) (shi : ℝ) ns i).1) nx j).2 ≤
      shCode k slo shi ns nx i j := by
  rw [← x2Q_cast]
  obtain ⟨hx0, hx1⟩ := x2Q_mem hi hj h0 h1 hk
  set x := x2Q k slo shi ns nx i j
  have hs := BoydF345A.Elementary.sinh_le_up (x := (x : ℝ)) (by exact_mod_cast hx0) (by exact_mod_cast hx1)
  have hr : ((sinhUpQ x : ℚ) : ℝ) < ((Rup (sinhUpQ x) : ℚ) : ℝ) := by exact_mod_cast Rup_gt _
  have he : ((sinhUpQ x : ℚ) : ℝ) =
      (x : ℝ) + (x : ℝ) ^ 3 / 6 + (x : ℝ) ^ 5 / 120 + (x : ℝ) ^ 7 / 5040 + 2 * (x : ℝ) ^ 9 / 362880 := by
    simp only [sinhUpQ]; push_cast; ring
  unfold shCode
  linarith

/-- The stage's `sh`: the program's value on grid cells, `sinh(x2)` outside the grid (never used). -/
def padSh (k : ℕ) (slo shi : ℚ) (ns nx : ℕ) (i j : ℕ) : ℝ :=
  if i < ns ∧ j < nx then shCode k slo shi ns nx i j
  else Real.sinh (xCell (xTop (L0q : ℝ) (k : ℝ) (sCell (slo : ℝ) (shi : ℝ) ns i).1) nx j).2

theorem padSh_of_lt {k : ℕ} {slo shi : ℚ} {ns nx i j : ℕ} (hi : i < ns) (hj : j < nx) :
    padSh k slo shi ns nx i j = shCode k slo shi ns nx i j := by
  simp [padSh, hi, hj]

/-- **`StageNumerics` for a stage built like the programs' stages.**  Remaining per-stage conditions:
`ns, nx > 0`, `0 ≤ slo ≤ shi`, `k · shi ≤ 1` (rational comparisons). -/
theorem stageNumerics_of_code (st : Stage) (slo shi : ℚ)
    (hL0 : st.L0 = (L0q : ℝ)) (hp2 : st.p2 = (p2q : ℝ)) (hslo : st.slo = (slo : ℝ)) (hshi : st.shi = (shi : ℝ))
    (hsh : st.sh = padSh st.k slo shi st.ns st.nx)
    (hns : 0 < st.ns) (hnx : 0 < st.nx) (h0 : 0 ≤ slo) (h1 : slo ≤ shi) (hk : (st.k : ℚ) * shi ≤ 1) :
    StageNumerics st where
  hns := hns
  hnx := hnx
  hL0 := by rw [hL0]; unfold L0q; norm_num
  hp2 := by rw [hp2]; unfold p2q; norm_num
  hp2c := by rw [hp2]; exact p2_cubic
  hexp := by rw [hL0, hp2]; exact exp_L0_gt
  hshv := by
    intro i j
    rw [hsh, hL0, hslo, hshi]
    unfold padSh
    split_ifs with h
    · exact sinh_le_shCode h.1 h.2 h0 h1 hk
    · exact le_rfl

/-- The program's stage for row `k`, degrees with `1/d ∈ [slo, shi]`, grid `ns × nx`, cell bounds `Bfun`. -/
def codeStage (k : ℕ) (slo shi : ℚ) (ns nx : ℕ) (Bfun : ℕ → ℕ → ℝ) : Stage where
  k := k
  slo := slo
  shi := shi
  ns := ns
  nx := nx
  L0 := L0q
  p2 := p2q
  Bfun := Bfun
  sh := padSh k slo shi ns nx

theorem codeStage_numerics {k : ℕ} {slo shi : ℚ} {ns nx : ℕ} (Bfun : ℕ → ℕ → ℝ) (hns : 0 < ns) (hnx : 0 < nx)
    (h0 : 0 ≤ slo) (h1 : slo ≤ shi) (hk : (k : ℚ) * shi ≤ 1) :
    StageNumerics (codeStage k slo shi ns nx Bfun) :=
  stageNumerics_of_code _ slo shi rfl rfl rfl rfl rfl hns hnx h0 h1 hk

end

end BoydTeam.T2

#print axioms BoydTeam.T2.exp_L0_gt
#print axioms BoydTeam.T2.stageNumerics_of_code
#print axioms BoydTeam.T2.codeStage_numerics
