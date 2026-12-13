import Mathlib
import GodelMonodromy.BoydAssembly
import GodelMonodromy.BoydF345.Logic
import GodelMonodromy.BoydF345A.Elementary

/-!
# T10: the k = 2 row, glued to the code's cell model

AI-only (Lean team member T10, integrator, 12 Dec 2026), unrefereed.  New file; edits nothing.

## What the k = 2 programs accept (read from the code)

`boyd-cowork/explore/unified/spec_region.py` (`cell_ok`, k = 2) and `boyd-cowork/explore/f_code/fverify.py`
(`check_region`) both compute, on each cell `[s1,s2] × [x1,x2]` of a stage, rationals
`B(n, sig) ≥ sig O_n` for `n = 1, 2`, `sig = ±1` (trivial bound or best certificate corner maximum, rounded up)
and `sh ≥ sinh x2`, and accept the cell when (`spec_region`):

* `4 sh < 1` (Lemma S0 alone), or
* for every `(m, sig)`: `rem(m, sig) < m - B(m, sig) - 2 m sh`, with `rem = 0` for `m = 1` and for
  `(m, sig) = (2, +1)`, and `rem = (x2/2) Bmax1²`, `Bmax1 = max(B(1,+1), B(1,-1))`, for `(2, -1)`.
  For `m ≤ 2` the code never calls branch and bound (`if m <= 2 ...: return False`).

`fverify.check_region` accepts when `2 sh + Bmax1 < 1` and
`max(4 sh + B(2,+1), 4 sh + (x2/2) Bmax1² + B(2,-1)) / 2 < 1`; `acceptF_imp` proves this implies the above.
That is `K2Accept` below.

## Mismatch found with `BoydAssembly` (and fixed here)

`BoydAssembly.Stage.Bfun i j` is ONE number per cell, while the code's bound `B(m, sig)` depends on `(m, sig)`.
In `FRowInputs` the stages are fixed before `P`, so `FRowInputs.cells` asks for a single `Bfun i j` that works for
every `(m, sig)` in both (a) `sig O_m ≤ Bfun` and (b) the acceptance test: that is STRONGER than what the code
checks (no single number need pass both).  `BoydAssembly.boyd_of_stage` itself is fine (its stage is chosen after
`R`), so here the stage carries `B i j n sig` and the `Stage` handed to `boyd_of_stage` is built from `R`.
A second gap: `CellsValid` silently needs `m ≤ k` (the code only checks `m = 1..k`); here it is the explicit
hypothesis `hmk` (index lemma, `BoydF345A.S0Index.index_lemma` + root count).

## Proved here (no sorry)

* `half_tanh`: `(cosh x - 1)/sinh x = tanh(x/2)` for `x > 0`.
* `mode_k2`: the code's acceptance + Schur closed forms (m = 1, 2) + `sig O_n ≤ B(n, sig)` ⟹ `Mode` of `Chain.lean`.
* `boyd_of_K2stage`, `boyd_of_K2Row`: the k = 2 row with the hypotheses listed in `K2RowInputs`.
-/

namespace BoydTeam.T10

open Polynomial BoydF345Chain BoydAssembly

noncomputable section

/-! ## 1. The code's acceptance test for k = 2 -/

/-- `spec_region.cell_ok` for k = 2 (`B n sig` is the cell's bound on `sig O_n`, `sh ≥ sinh x2`). -/
def K2Accept (sh x2 : ℝ) (B : ℕ → ℝ → ℝ) : Prop :=
  4 * sh < 1 ∨
  (0 < 1 - B 1 1 - 2 * sh ∧ 0 < 1 - B 1 (-1) - 2 * sh ∧ 0 < 2 - B 2 1 - 4 * sh ∧
    x2 / 2 * (max (B 1 1) (B 1 (-1))) ^ 2 < 2 - B 2 (-1) - 4 * sh)

/-- `fverify.check_region` for k = 2: `g1 < 1` and `g2/2 < 1`. -/
def K2AcceptF (sh x2 : ℝ) (B : ℕ → ℝ → ℝ) : Prop :=
  2 * sh + max (B 1 1) (B 1 (-1)) < 1 ∧
  max (4 * sh + B 2 1) (4 * sh + x2 / 2 * (max (B 1 1) (B 1 (-1))) ^ 2 + B 2 (-1)) / 2 < 1

theorem acceptF_imp {sh x2 : ℝ} {B : ℕ → ℝ → ℝ} (h : K2AcceptF sh x2 B) : K2Accept sh x2 B := by
  obtain ⟨h1, h2⟩ := h
  have a := le_max_left (B 1 1) (B 1 (-1))
  have b := le_max_right (B 1 1) (B 1 (-1))
  have c := le_max_left (4 * sh + B 2 1) (4 * sh + x2 / 2 * (max (B 1 1) (B 1 (-1))) ^ 2 + B 2 (-1))
  have d := le_max_right (4 * sh + B 2 1) (4 * sh + x2 / 2 * (max (B 1 1) (B 1 (-1))) ^ 2 + B 2 (-1))
  right
  refine ⟨by linarith, by linarith, by linarith, by linarith⟩

/-! ## 2. tanh of the half angle -/

theorem half_tanh {x : ℝ} (hx : 0 < x) : (Real.cosh x - 1) / Real.sinh x = Real.tanh (x / 2) := by
  have e : x = 2 * (x / 2) := by ring
  set y := x / 2 with hy
  have hy0 : 0 < y := by rw [hy]; linarith
  have hs : 0 < Real.sinh y := Real.sinh_pos_iff.mpr hy0
  have hc : 0 < Real.cosh y := Real.cosh_pos y
  have hsx : Real.sinh x = 2 * Real.sinh y * Real.cosh y := by rw [e, Real.sinh_two_mul]
  have hcx : Real.cosh x = Real.cosh y ^ 2 + Real.sinh y ^ 2 := by rw [e, Real.cosh_two_mul]
  have hpy : Real.cosh y ^ 2 - Real.sinh y ^ 2 = 1 := Real.cosh_sq_sub_sinh_sq y
  rw [hsx, hcx, Real.tanh_eq_sinh_div_cosh, div_eq_div_iff (by positivity) hc.ne']
  nlinarith

/-! ## 3. Schur closed forms for m = 1, 2 (hypothesis shape) -/

/-- HYPOTHESIS bundle `K2Schur R`: the inside Schur function's affine formula for `m ≤ 2` with its exact centre,
and `S_1 = I_1 + O_1`.  Discharge: `BoydF345.SchurAlgebra3.schur_I_formula` (`C1 = 0`, `C2 = -4 S K γ1²`,
`I1 = 2 S γ1`) applied to the inside Schur function with `γ0 = e^{-x}` (team T2 wiring); `hS1` is the definition
of the inside/outside split. -/
structure K2Schur {P : ℤ[X]} (R : ReductionData P) : Prop where
  hS1 : R.m = 2 → ((R.S 1 : ℚ) : ℝ) = R.I 1 + R.O 1
  hC1 : R.m = 1 → R.C = 0
  hC2 : R.m = 2 → R.C = -4 * Real.sinh (xOut P) * Real.cosh (xOut P) * R.γ 1 ^ 2
  hI1 : R.m = 2 → R.I 1 = 2 * Real.sinh (xOut P) * R.γ 1

/-- **The k = 2 acceptance gives a mode of `Chain.lean`.** -/
theorem mode_k2 {P : ℤ[X]} (R : ReductionData P) (hS : K2Schur R) (hm : R.m ≤ 2)
    {x2 sh : ℝ} {B : ℕ → ℝ → ℝ} (hx0 : 0 < xOut P) (hx2 : xOut P ≤ x2)
    (hO : ∀ n, 1 ≤ n → n ≤ 2 → ∀ sg : ℝ, (sg = 1 ∨ sg = -1) → sg * R.O n ≤ B n sg)
    (hacc : K2Accept sh x2 B) :
    Mode R.m (xOut P) sh (B R.m (sigOf R)) ((R.S R.m : ℚ) : ℝ) (R.I R.m) (sigOf R) := by
  rcases hacc with hskip | ⟨a1, a2, a3, a4⟩
  · exact Mode.skip hskip
  have hsig := (sigOf_spec R).1
  have hsx : 0 < Real.sinh (xOut P) := Real.sinh_pos_iff.mpr hx0
  have hm1 := R.hm1
  have hγm := abs_le.mp R.hγm
  rcases (show R.m = 1 ∨ R.m = 2 by omega) with h1 | h2
  · -- m = 1: I_1 = 2 sinh x γ, rem = 0
    have hI := R.hI
    rw [hS.hC1 h1] at hI
    have hI1 : R.I R.m = 2 * Real.sinh (xOut P) * R.γm := by
      rw [hI, h1]; simp
    refine Mode.direct 0 ?_ ?_
    · rw [hI1, h1]
      rcases hsig with hs | hs <;> rw [hs] <;> push_cast <;> nlinarith
    · rw [h1]
      rcases hsig with hs | hs <;> rw [hs] <;> push_cast <;> linarith
  · -- m = 2
    have hγ1 : R.γ 1 ^ 2 ≤ 1 := by
      have := abs_le.mp (R.hγ 1); nlinarith
    have hI := R.hI
    rw [hS.hC2 h2] at hI
    have hprod : (∏ j ∈ Finset.Ico 1 R.m, (1 - R.γ j ^ 2)) = 1 - R.γ 1 ^ 2 := by
      have e12 : Finset.Ico 1 2 = {1} := by decide
      rw [h2, e12, Finset.prod_singleton]
    have hI2 : R.I R.m = -4 * Real.sinh (xOut P) * Real.cosh (xOut P) * R.γ 1 ^ 2
        + 4 * Real.sinh (xOut P) * (1 - R.γ 1 ^ 2) * R.γm := by
      rw [hI, hprod, h2]; push_cast; ring
    have hcf := BoydF345.Logic.m2_closed_forms (Real.sinh (xOut P)) (Real.cosh (xOut P)) (R.γ 1) R.γm
      (R.I 1) (R.I R.m) hsx (Real.one_le_cosh _) hγ1 R.hγm (hS.hI1 h2) (by rw [hI2])
    rcases hsig with hs | hs
    · -- sig = +1: rem = 0
      rw [hs]
      refine Mode.direct 0 ?_ ?_
      · have h' := hcf.1; rw [h2] at h' ⊢; push_cast; linarith
      · rw [h2]; push_cast; linarith
    · -- sig = -1: rem = (x2/2) Bmax1²
      rw [hs]
      have hS1z : ((R.S 1 : ℚ) : ℝ) = 0 := by
        have := R.hz 1 le_rfl (by omega); rw [this]; simp
      have hI1O : R.I 1 = -R.O 1 := by
        have := hS.hS1 h2; linarith
      have hOp := hO 1 le_rfl (by norm_num) 1 (Or.inl rfl)
      have hOm := hO 1 le_rfl (by norm_num) (-1) (Or.inr rfl)
      have habs : |R.I 1| ≤ max (B 1 1) (B 1 (-1)) := by
        rw [abs_le, hI1O]
        constructor
        · linarith [le_max_left (B 1 1) (B 1 (-1))]
        · linarith [le_max_right (B 1 1) (B 1 (-1))]
      have htanh : Real.tanh (xOut P / 2) ≤ xOut P / 2 := BoydF345A.Elementary.tanh_le_self (by linarith)
      have hM2 : -R.I R.m ≤ 4 * Real.sinh (xOut P) + Real.tanh (xOut P / 2) * R.I 1 ^ 2 := by
        have := hcf.2; rw [half_tanh hx0] at this; linarith
      have hrem := BoydF345Chain.m2_minus_rem hx0.le hx2 habs htanh hM2
      refine Mode.direct (x2 / 2 * (max (B 1 1) (B 1 (-1))) ^ 2) ?_ ?_
      · rw [h2] at hrem ⊢; exact hrem
      · rw [h2]; push_cast; linarith

/-! ## 4. One k = 2 stage -/

/-- A k = 2 stage of `spec_region.py` / `fverify.check_region`: grid, `L0`, `p2`, per-cell, per-`(n, sig)`
bounds `B i j n sig`, per-cell sinh bounds `sh i j`. -/
structure K2Stage where
  slo : ℝ
  shi : ℝ
  ns : ℕ
  nx : ℕ
  L0 : ℝ
  p2 : ℝ
  B : ℕ → ℕ → ℕ → ℝ → ℝ
  sh : ℕ → ℕ → ℝ

/-- The `BoydAssembly.Stage` with the bound for one `(m, sig)`. -/
def K2Stage.toStage (st : K2Stage) (m : ℕ) (sig : ℝ) : Stage :=
  { k := 2, slo := st.slo, shi := st.shi, ns := st.ns, nx := st.nx, L0 := st.L0, p2 := st.p2,
    Bfun := fun i j => st.B i j m sig, sh := st.sh }

/-- Upper end of x-cell `j` of s-cell `i`. -/
def K2Stage.x2 (st : K2Stage) (i j : ℕ) : ℝ :=
  (xCell (xTop st.L0 ((2 : ℕ) : ℝ) (sCell st.slo st.shi st.ns i).1) st.nx j).2

/-- Is `(1/d, x)` in cell `(i, j)` (same predicate as in `BoydAssembly.CellsValid`). -/
def K2Stage.InCell (st : K2Stage) (i j : ℕ) (d x : ℝ) : Prop :=
  i < st.ns ∧ j < st.nx ∧ (sCell st.slo st.shi st.ns i).1 ≤ 1 / d ∧ 1 / d ≤ (sCell st.slo st.shi st.ns i).2 ∧
    (xCell (xTop st.L0 ((2 : ℕ) : ℝ) (sCell st.slo st.shi st.ns i).1) st.nx j).1 ≤ x ∧ x ≤ st.x2 i j

/-- HYPOTHESIS (program output, decidable on the stage's rationals): every cell passes the code's test
("PROOF OK" of `spec_region.py` / `fverify.py region`). -/
def K2Accepted (st : K2Stage) : Prop :=
  ∀ i j, i < st.ns → j < st.nx → K2Accept (st.sh i j) (st.x2 i j) (st.B i j)

/-- HYPOTHESIS (certificate lemma per cell): `sig O_n ≤ B i j n sig` for `n = 1, 2`, both signs, on the cell of the
configuration.  Discharge: `BoydF345Chain.cellB_sound` from `CertBound` (Arb-verified certificates, maximum
principle `CertOutside`/`CertInside`, resultants) and the trivial bound. -/
def K2OBound (st : K2Stage) {P : ℤ[X]} (R : ReductionData P) : Prop :=
  ∀ i j, st.InCell i j P.natDegree (xOut P) →
    ∀ n, 1 ≤ n → n ≤ 2 → ∀ sg : ℝ, (sg = 1 ∨ sg = -1) → sg * R.O n ≤ st.B i j n sg

theorem numerics_toStage (st : K2Stage) (m m' : ℕ) (s s' : ℝ) (h : StageNumerics (st.toStage m s)) :
    StageNumerics (st.toStage m' s') :=
  { hns := h.hns, hnx := h.hnx, hL0 := h.hL0, hp2 := h.hp2, hp2c := h.hp2c, hexp := h.hexp, hshv := h.hshv }

/-- **One k = 2 stage.** -/
theorem boyd_of_K2stage {θ : ℝ} (hθ : θ ^ 3 = θ + 1) {P : ℤ[X]} (hP : Admissible P)
    (hunit : IsUnit (P.coeff 0)) (hnu : NoUnimodularRoot P) (R : ReductionData P) (hS : K2Schur R)
    (hmk : R.m ≤ 2) (st : K2Stage) (hnum : StageNumerics (st.toStage 0 0)) (hk : kIn P = 2)
    (hlo : st.slo ≤ 1 / (P.natDegree : ℝ)) (hhi : 1 / (P.natDegree : ℝ) ≤ st.shi)
    (hacc : K2Accepted st) (hO : ¬ BoydIneq θ P → K2OBound st R) :
    BoydIneq θ P := by
  have hnum' := numerics_toStage st 0 R.m 0 (sigOf R) hnum
  refine boyd_of_stage hθ hP hunit hnu R (st.toStage R.m (sigOf R)) hnum' hk.symm hlo hhi ?_
  intro hB i j hi hj h1 h2 h3 h4
  obtain ⟨β0, hβ0, hmax⟩ := exists_max_root hP
  have hx0 := xOut_pos hβ0 (one_le_max hP hunit hmax) hnu
  have hcell : st.InCell i j P.natDegree (xOut P) := ⟨hi, hj, h1, h2, h3, h4⟩
  have hOb := hO hB i j hcell
  refine ⟨hOb R.m R.hm1 hmk (sigOf R) (sigOf_spec R).1, ?_⟩
  exact mode_k2 R hS hmk hx0 h4 (hOb) (hacc i j hi hj)

/-! ## 5. The k = 2 row -/

/-- The hypotheses of a row are about ONE reduction datum per `P`, chosen once (`R` below), not about every
`ReductionData P`: `ReductionData` does not pin its fields to `P` (shifting `C`, `I m`, `Im'`, `O m` by the same
amount keeps every field valid), so an unguarded "for every `R`" statement about `C`, `m` or `O` would be false. -/
abbrev K2Chooser : Type :=
  ∀ P : ℤ[X], Admissible P → IsUnit (P.coeff 0) → ¬ Reciprocal P → kIn P = 2 → ReductionData P

/-- HYPOTHESIS bundle for the k = 2 row, `d ≥ dmin` (replaces `BoydAssembly.FRowInputs θ 2 dmin` and the row's
use of `ReductionInput`; matches the code's cell model).  In plain terms:
* `R`: for each unit non-reciprocal admissible `P` with 2 roots inside, its reduction data (Lemma 1 series,
  Schur parameters; paper BOYD-F.md §§1-2);
* `schur`: for that datum, the Schur closed forms for `m ≤ 2` (`K2Schur`);
* `index`: its first index satisfies `m ≤ 2` (index lemma);
* `stages`, `numerics`, `cover`: the stage list of the k = 2 region check, `p2 > θ`, `exp(2 L0) > p2³`,
  `sinh(x2) ≤ sh` per cell, and the stages cover every `d ≥ dmin`;
* `accepted`: every cell passes the program's test `K2Accept` (program output);
* `obound`: on the cell of a counterexample, `sig O_n ≤ B(n, sig)` for `n = 1, 2` and both signs (certificate
  lemma with the Arb-verified certificates, or the trivial bound). -/
structure K2RowInputs (θ : ℝ) (dmin : ℕ) where
  R : K2Chooser
  schur : ∀ P hP hu hr hk, K2Schur (R P hP hu hr hk)
  index : ∀ P hP hu hr hk, (R P hP hu hr hk).m ≤ 2
  stages : List K2Stage
  numerics : ∀ st ∈ stages, StageNumerics (st.toStage 0 0)
  accepted : ∀ st ∈ stages, K2Accepted st
  cover : ∀ d : ℕ, dmin ≤ d → ∃ st ∈ stages, st.slo ≤ 1 / (d : ℝ) ∧ 1 / (d : ℝ) ≤ st.shi
  obound : ∀ st ∈ stages, ∀ P hP hu hr hk,
    st.slo ≤ 1 / (P.natDegree : ℝ) → 1 / (P.natDegree : ℝ) ≤ st.shi →
    ¬ BoydIneq θ P → K2OBound st (R P hP hu hr hk)

/-- **Row k = 2, d ≥ dmin.**  A monic irreducible non-cyclotomic unit `P ∈ ℤ[X]`, not reciprocal, with exactly
two roots in `|z| < 1` and degree `≥ dmin`, has `house(P)^d ≥ θ^{3/2}`, given `K2RowInputs θ dmin` and no root
on the unit circle. -/
theorem boyd_of_K2Row {θ : ℝ} (hθ : θ ^ 3 = θ + 1) {dmin : ℕ} (F : K2RowInputs θ dmin)
    (Hnu : NoUnimodularInput) {P : ℤ[X]} (hP : Admissible P)
    (hunit : IsUnit (P.coeff 0)) (hnr : ¬ Reciprocal P) (hk : kIn P = 2) (hd : dmin ≤ P.natDegree) :
    BoydIneq θ P := by
  obtain ⟨st, hst, hlo, hhi⟩ := F.cover _ hd
  exact boyd_of_K2stage hθ hP hunit (Hnu P hP hnr) (F.R P hP hunit hnr hk) (F.schur P hP hunit hnr hk)
    (F.index P hP hunit hnr hk) st (F.numerics st hst) hk hlo hhi (F.accepted st hst)
    (F.obound st hst P hP hunit hnr hk hlo hhi)

end

end BoydTeam.T10

#print axioms BoydTeam.T10.acceptF_imp
#print axioms BoydTeam.T10.half_tanh
#print axioms BoydTeam.T10.mode_k2
#print axioms BoydTeam.T10.boyd_of_K2stage
#print axioms BoydTeam.T10.boyd_of_K2Row
