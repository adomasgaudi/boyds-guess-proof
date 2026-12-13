import Mathlib
import GodelMonodromy.BoydAssembly

/-!
# T2: Schur-chain interface for the reduction data (AI-only, unrefereed, 12 Dec 2026)

Lean team member T2.  New file; edits nothing.  Shared interface with T3 (m = 5).

`BoydAssembly.ReductionData` takes the affine formula `I_m = C + Sl_m γ_m` (fields `hI`, `hI'`) and the slope
`Sl_m = 2 m sinh(x) ∏_{1≤j<m} (1 - γ_j²)` as hypotheses.  Here they become theorems, given the truncated Schur
chains of the two Schur functions (inside `c`, outside `c'`):

* `SchurTrunc N`: a depth-`N` truncated inverse Schur chain `f_j (1 + γ_j z f_{j+1}) = γ_j + z f_{j+1}`,
  `f_j(0) = γ_j` (coefficients up to `z^{N-j}`), and the log-derivative recursion `n f_{0,n} = Σ I_j f_{0,n-j}`,
  i.e. exactly the hypotheses of `BoydF345.SchurAlgebraM.schur_I_formula`, in indexed form.
* `AffineFormula N Cn`: every depth-`N` chain with `γ_0 ≠ 0` has
  `I_N = Cn(S, K, γ) + 2 N S ∏_{1≤j<N}(1-γ_j²) γ_N`, `S = (1/γ_0 - γ_0)/2`, `K = (1/γ_0 + γ_0)/2`.
* `CenLocal N Cn`: the centre depends only on `γ_1 .. γ_{N-1}`.
* `AffineUpTo M`: for each `1 ≤ n ≤ M` some centre is local and satisfies the affine formula.
  T2 proves `AffineUpTo 4` (file `Affine4.lean`); T3 extends to 5 with `affineUpTo_succ`.
* `SchurReductionData P`: `ReductionData P` with `C, γ, γm, γm', Im', hI, hI', hO` replaced by the two chains.
  `SchurReductionData.toRD` builds a `ReductionData P` (all of `hI`, `hI'`, `hO` and the slope proved).
-/

namespace BoydTeam.T2

open Polynomial BoydAssembly

noncomputable section

/-- A depth-`N` truncated Schur chain: parameters `γ j`, coefficients `f j n` of the Schur iterates `f_j`,
and the log-derivative coefficients `I n` of `f_0` (`z f_0' = f_0 Σ I_n z^n`). -/
structure SchurTrunc (N : ℕ) where
  γ : ℕ → ℝ
  f : ℕ → ℕ → ℝ
  I : ℕ → ℝ
  /-- `f_j(0) = γ_j`. -/
  hf0 : ∀ j, j ≤ N → f j 0 = γ j
  /-- Coefficient of `z^{n+1}` in `f_j (1 + γ_j z f_{j+1}) = γ_j + z f_{j+1}`. -/
  hstep : ∀ j n, j + n + 1 ≤ N →
    f j (n + 1) + γ j * ∑ i ∈ Finset.range (n + 1), f j i * f (j + 1) (n - i) = f (j + 1) n
  /-- Coefficient of `z^{n+1}` in `z f_0' = f_0 Σ_{j ≥ 1} I_j z^j`. -/
  hlog : ∀ n, n + 1 ≤ N →
    ((n : ℝ) + 1) * f 0 (n + 1) = ∑ i ∈ Finset.range (n + 1), I (i + 1) * f 0 (n - i)

/-- `S = (1/γ0 - γ0)/2` (= `sinh x` when `γ0 = e^{-x}`). -/
def sS (g0 : ℝ) : ℝ := (1 / g0 - g0) / 2
/-- `K = (1/γ0 + γ0)/2` (= `cosh x` when `γ0 = e^{-x}`). -/
def sK (g0 : ℝ) : ℝ := (1 / g0 + g0) / 2

theorem sS_exp (x : ℝ) : sS (Real.exp (-x)) = Real.sinh x := by
  rw [sS, Real.sinh_eq, Real.exp_neg, one_div, inv_inv]

theorem sK_exp (x : ℝ) : sK (Real.exp (-x)) = Real.cosh x := by
  rw [sK, Real.cosh_eq, Real.exp_neg, one_div, inv_inv]

/-- The centre `Cn` depends only on `γ_1 .. γ_{N-1}`. -/
def CenLocal (N : ℕ) (Cn : ℝ → ℝ → (ℕ → ℝ) → ℝ) : Prop :=
  ∀ (S K : ℝ) (g g' : ℕ → ℝ), (∀ j, 1 ≤ j → j < N → g j = g' j) → Cn S K g = Cn S K g'

/-- The Schur-interval (affine) formula at depth `N` with centre `Cn`. -/
def AffineFormula (N : ℕ) (Cn : ℝ → ℝ → (ℕ → ℝ) → ℝ) : Prop :=
  ∀ D : SchurTrunc N, D.γ 0 ≠ 0 →
    D.I N = Cn (sS (D.γ 0)) (sK (D.γ 0)) D.γ +
      2 * (N : ℝ) * sS (D.γ 0) * (∏ j ∈ Finset.Ico 1 N, (1 - D.γ j ^ 2)) * D.γ N

/-- The affine formula holds at every depth `1 ≤ n ≤ M`. -/
def AffineUpTo (M : ℕ) : Prop :=
  ∀ n, 1 ≤ n → n ≤ M → ∃ Cn, CenLocal n Cn ∧ AffineFormula n Cn

theorem affineUpTo_mono {M M' : ℕ} (h : AffineUpTo M') (hle : M ≤ M') : AffineUpTo M :=
  fun n h1 hn => h n h1 (le_trans hn hle)

/-- For T3: `AffineUpTo M` plus the formula at depth `M + 1` gives `AffineUpTo (M + 1)`. -/
theorem affineUpTo_succ {M : ℕ} (h : AffineUpTo M) {Cn : ℝ → ℝ → (ℕ → ℝ) → ℝ}
    (hloc : CenLocal (M + 1) Cn) (haff : AffineFormula (M + 1) Cn) : AffineUpTo (M + 1) := by
  intro n h1 hn
  rcases Nat.lt_or_ge n (M + 1) with hlt | hge
  · exact h n h1 (Nat.lt_succ_iff.mp hlt)
  · have : n = M + 1 := le_antisymm hn hge
    subst this
    exact ⟨Cn, hloc, haff⟩

/-- HYPOTHESIS bundle `SchurReductionData P`: as `BoydAssembly.ReductionData P`, but the affine formula, the
slope and the centre are no longer assumed.  Instead the two truncated Schur chains are given:
* `a, S, ha0, hrec, hz, hne`: unchanged (power-series identity of Lemma 1, `m` = first nonzero index);
* `hmk`: index bound `m ≤ k` (algebra in `BoydF345A.S0Index.index_lemma`; root count = hypothesis);
* `cin`, `cout`: the depth-`m` truncated Schur chains of the inside / outside Schur functions;
* `hγ0in`, `hγ0out`: `γ0 = e^{-x}`, `x = xOut P` (paper convention, BOYD-F345 (2.1));
* `hshare`: `γ_1 .. γ_{m-1}` shared (`εP/P* = 1 + O(z^m)`);
* `hγin`, `hγout`: Schur parameters in `[-1, 1]` (Schur's theorem);
* `hS`: `S_m = I_m - I'_m` (inside minus outside log-coefficients). -/
structure SchurReductionData (P : ℤ[X]) where
  m : ℕ
  hm1 : 1 ≤ m
  hmk : m ≤ kIn P
  a : ℕ → ℤ
  S : ℕ → ℚ
  ha0 : a 0 = 1
  hrec : ∀ n : ℕ, 1 ≤ n → (n : ℚ) * a n = ∑ j ∈ Finset.Icc 1 n, S j * a (n - j)
  hz : ∀ j : ℕ, 1 ≤ j → j < m → S j = 0
  hne : S m ≠ 0
  cin : SchurTrunc m
  cout : SchurTrunc m
  hγ0in : cin.γ 0 = Real.exp (-xOut P)
  hγ0out : cout.γ 0 = Real.exp (-xOut P)
  hshare : ∀ j, 1 ≤ j → j < m → cin.γ j = cout.γ j
  hγin : ∀ j, 1 ≤ j → j ≤ m → |cin.γ j| ≤ 1
  hγout : |cout.γ m| ≤ 1
  hS : ((S m : ℚ) : ℝ) = cin.I m - cout.I m

/-- The padded shared parameter sequence: `γ_j` for `1 ≤ j < m`, else `0`. -/
def SchurReductionData.gpad {P : ℤ[X]} (R : SchurReductionData P) (j : ℕ) : ℝ :=
  if 1 ≤ j ∧ j < R.m then R.cin.γ j else 0

theorem SchurReductionData.prod_gpad {P : ℤ[X]} (R : SchurReductionData P) (g : ℕ → ℝ)
    (hg : ∀ j, 1 ≤ j → j < R.m → g j = R.cin.γ j) :
    ∏ j ∈ Finset.Ico 1 R.m, (1 - g j ^ 2) = ∏ j ∈ Finset.Ico 1 R.m, (1 - R.gpad j ^ 2) := by
  apply Finset.prod_congr rfl
  intro j hj
  obtain ⟨h1, h2⟩ := Finset.mem_Ico.mp hj
  rw [hg j h1 h2]
  simp [SchurReductionData.gpad, h1, h2]

/-- **The affine formula and the slope, proved.**  From the Schur chains and a local centre satisfying the
affine formula at depth `m`, build `BoydAssembly.ReductionData P`; `hI`, `hI'`, `hO` are theorems here. -/
def SchurReductionData.toRD {P : ℤ[X]} (R : SchurReductionData P) (Cn : ℝ → ℝ → (ℕ → ℝ) → ℝ)
    (hloc : CenLocal R.m Cn) (haff : AffineFormula R.m Cn) : ReductionData P where
  m := R.m
  hm1 := R.hm1
  a := R.a
  S := R.S
  ha0 := R.ha0
  hrec := R.hrec
  hz := R.hz
  hne := R.hne
  I := R.cin.I
  O := fun n => - R.cout.I n
  hS := by rw [R.hS]; ring
  C := Cn (Real.sinh (xOut P)) (Real.cosh (xOut P)) R.cin.γ
  Im' := R.cout.I R.m
  γ := R.gpad
  γm := R.cin.γ R.m
  γm' := R.cout.γ R.m
  hγ := by
    intro j
    unfold SchurReductionData.gpad
    split_ifs with h
    · exact R.hγin j h.1 h.2.le
    · simp
  hγm := R.hγin R.m R.hm1 le_rfl
  hγm' := R.hγout
  hI := by
    have h := haff R.cin (by rw [R.hγ0in]; exact (Real.exp_pos _).ne')
    rw [R.hγ0in, sS_exp, sK_exp] at h
    rw [h, R.prod_gpad R.cin.γ (fun _ _ _ => rfl)]
  hI' := by
    have h := haff R.cout (by rw [R.hγ0out]; exact (Real.exp_pos _).ne')
    rw [R.hγ0out, sS_exp, sK_exp] at h
    rw [h, R.prod_gpad R.cout.γ (fun j h1 h2 => (R.hshare j h1 h2).symm),
      hloc _ _ R.cout.γ R.cin.γ (fun j h1 h2 => (R.hshare j h1 h2).symm)]
  hO := rfl

/-- `ReductionData` from `SchurReductionData` whenever the affine formula is known up to depth `M ≥ m`. -/
theorem SchurReductionData.nonempty_RD {P : ℤ[X]} (R : SchurReductionData P) {M : ℕ}
    (hA : AffineUpTo M) (hM : R.m ≤ M) : Nonempty (ReductionData P) := by
  obtain ⟨Cn, hloc, haff⟩ := hA R.m R.hm1 hM
  exact ⟨R.toRD Cn hloc haff⟩

/-! ## Row-restricted inputs -/

/-- HYPOTHESIS `ReductionInputK k`: `ReductionInput` restricted to row `k` (what `boyd_of_FRow` uses). -/
def ReductionInputK (k : ℕ) : Prop :=
  ∀ P : ℤ[X], Admissible P → IsUnit (P.coeff 0) → ¬ Reciprocal P → kIn P = k → Nonempty (ReductionData P)

/-- HYPOTHESIS `SchurInputK k`: every unit non-reciprocal admissible `P` with `k` roots inside has its
`SchurReductionData` (Schur chains, parameters in `[-1,1]`, sharing, index bound, Lemma 1 series). -/
def SchurInputK (k : ℕ) : Prop :=
  ∀ P : ℤ[X], Admissible P → IsUnit (P.coeff 0) → ¬ Reciprocal P → kIn P = k →
    Nonempty (SchurReductionData P)

theorem reductionInput_restrict (H : ReductionInput) (k : ℕ) : ReductionInputK k :=
  fun P hP hu hr _ => H P hP hu hr

/-- **Discharge of the affine part for row `k`:** `SchurInputK k` and `AffineUpTo M` with `k ≤ M` give
`ReductionInputK k` (uses the index bound `m ≤ k`). -/
theorem reductionInputK_of_schur {k M : ℕ} (hA : AffineUpTo M) (hk : k ≤ M) (H : SchurInputK k) :
    ReductionInputK k := by
  intro P hP hu hr hkP
  obtain ⟨R⟩ := H P hP hu hr hkP
  exact R.nonempty_RD hA (le_trans R.hmk (hkP ▸ hk))

/-- **Certificate row `k`, `d ≥ dmin`, with the row-restricted reduction input.**  Same proof as
`BoydAssembly.boyd_of_FRow`. -/
theorem boyd_of_FRowK {θ : ℝ} (hθ : θ ^ 3 = θ + 1) {k dmin : ℕ} (F : FRowInputs θ k dmin)
    (Hred : ReductionInputK k) (Hnu : NoUnimodularInput) {P : ℤ[X]} (hP : Admissible P)
    (hunit : IsUnit (P.coeff 0)) (hnr : ¬ Reciprocal P) (hk : kIn P = k) (hd : dmin ≤ P.natDegree) :
    BoydIneq θ P := by
  obtain ⟨st, hst, hlo, hhi⟩ := F.cover _ hd
  obtain ⟨hnum, hstk⟩ := F.numerics st hst
  obtain ⟨R⟩ := Hred P hP hunit hnr hk
  exact boyd_of_stage hθ hP hunit (Hnu P hP hnr) R st hnum (hstk.trans hk.symm) hlo hhi
    (F.cells st hst P hP hunit hnr hk hlo hhi R)

/-- Certificate row `k` with the Schur chains as input, given the affine formula up to depth `M ≥ k`. -/
theorem boyd_of_FRow_schur {θ : ℝ} (hθ : θ ^ 3 = θ + 1) {k dmin M : ℕ} (hA : AffineUpTo M) (hkM : k ≤ M)
    (F : FRowInputs θ k dmin) (Hs : SchurInputK k) (Hnu : NoUnimodularInput) {P : ℤ[X]}
    (hP : Admissible P) (hunit : IsUnit (P.coeff 0)) (hnr : ¬ Reciprocal P) (hk : kIn P = k)
    (hd : dmin ≤ P.natDegree) : BoydIneq θ P :=
  boyd_of_FRowK hθ F (reductionInputK_of_schur hA hkM Hs) Hnu hP hunit hnr hk hd

end

end BoydTeam.T2
