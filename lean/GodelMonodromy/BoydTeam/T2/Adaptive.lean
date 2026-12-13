import GodelMonodromy.BoydTeam.T2.Numerics

/-!
# T2: certificate rows over a non-uniform (adaptively split) cell family (AI-only, unrefereed, 13 Dec 2026)

`unified/spec_region.py` (`check`) splits a failing x-cell `[x1, x2]` at its midpoint, recursively (depth ≤ 8),
and accepts the grid cell when every leaf is accepted.  `BoydF345Chain.chain` only knows the uniform grid.

Here:
* `CellQ`: a cell `[s1, s2] × [x1, x2]` with rational ends (all program cells are exact rationals).
* `AStage`: a stage given by ANY family of cells (`mem`), per-cell bounds `B c m sig` (per `(m, sig)`, as in the
  programs) and per-cell `sh c`.  `AStage.Covers`: the cells cover `{(s, x) : slo ≤ s ≤ shi, 0 < x ≤ L0 (1 − k s)}`.
* `boyd_of_astage`: the analogue of `BoydAssembly.boyd_of_stage` for such a family (chain over a non-uniform list
  of cells): Covers + `sinh(x2) ≤ sh` on each cell + per-cell validity ⟹ Boyd for `P`.
* `SplitTree`, `SplitTree.leaves`, `leaves_cover`, `leaves_sub`: the midpoint-split trees of `check`; the
  leaves of a tree cover its interval.
* `progStage`: the program's stage (uniform `ns × nx` grid of `region`, each grid cell refined by a split tree
  `T i j`; `T = fun _ _ => .leaf` is the uniform grid of `pipe.py`), with `sh = R(sinh_up(x2))` of each leaf.
  `progStage_covers` (cover lemma) and `progStage_sh` (sinh bound per leaf) are proved.
* `AFRowInputs`, `boyd_of_AFRow`: certificate row `k`, `d ≥ dmin`, with such stages.

L0 and p2 are the programs' constants `L0q`, `p2q` (`Numerics.lean`), so the stage numerics are proved
(`p2_cubic`, `exp_L0_gt`).
-/

namespace BoydTeam.T2

open Polynomial BoydAssembly BoydF345Chain

noncomputable section

/-- A cell `[s1, s2] × [x1, x2]` (s = 1/d, x = log M) with rational ends. -/
structure CellQ where
  s1 : ℚ
  s2 : ℚ
  x1 : ℚ
  x2 : ℚ

/-- A stage over an arbitrary cell family. -/
structure AStage where
  k : ℕ
  slo : ℚ
  shi : ℚ
  /-- the cells of the stage -/
  mem : CellQ → Prop
  /-- `B c m sig ≥ sig O_m` on cell `c` (certificate lemma / trivial bound) -/
  B : CellQ → ℕ → ℝ → ℝ
  /-- `sh c ≥ sinh(x2)` -/
  sh : CellQ → ℝ

/-- The cells cover the region `slo ≤ s ≤ shi`, `0 < x ≤ L0 (1 − k s)`. -/
def AStage.Covers (st : AStage) : Prop :=
  ∀ s x : ℝ, (st.slo : ℝ) ≤ s → s ≤ st.shi → 0 < x → x ≤ (L0q : ℝ) * (1 - st.k * s) →
    ∃ c, st.mem c ∧ (c.s1 : ℝ) ≤ s ∧ s ≤ c.s2 ∧ (c.x1 : ℝ) ≤ x ∧ x ≤ c.x2

/-- `sinh(x2) ≤ sh` on every cell. -/
def AStage.ShValid (st : AStage) : Prop := ∀ c, st.mem c → Real.sinh (c.x2 : ℝ) ≤ st.sh c

/-- HYPOTHESIS shape (per configuration): on every cell containing `(1/d, x)`, `sig O_m ≤ B(m, sig)` and the
cell is accepted in a mode of `BoydF345Chain.Mode` (program output + certificate lemma). -/
def ACellsValid (st : AStage) (d x : ℝ) (m : ℕ) (sig Sm Im Om : ℝ) : Prop :=
  ∀ c, st.mem c → (c.s1 : ℝ) ≤ 1 / d → 1 / d ≤ c.s2 → (c.x1 : ℝ) ≤ x → x ≤ c.x2 →
    sig * Om ≤ st.B c m sig ∧ Mode m x (st.sh c) (st.B c m sig) Sm Im sig

/-- **One stage over a non-uniform cell family.**  As `BoydAssembly.boyd_of_stage`, with the uniform grid
replaced by any covering cell family. -/
theorem boyd_of_astage {θ : ℝ} (hθ : θ ^ 3 = θ + 1) {P : ℤ[X]} (hP : Admissible P)
    (hunit : IsUnit (P.coeff 0)) (hnu : NoUnimodularRoot P) (R : ReductionData P)
    (st : AStage) (hcov : st.Covers) (hsh : st.ShValid) (hk : st.k = kIn P)
    (hlo : (st.slo : ℝ) ≤ 1 / (P.natDegree : ℝ)) (hhi : 1 / (P.natDegree : ℝ) ≤ st.shi)
    (hcells : ¬ BoydIneq θ P →
      ACellsValid st P.natDegree (xOut P) R.m (sigOf R) ((R.S R.m : ℚ) : ℝ) (R.I R.m) (R.O R.m)) :
    BoydIneq θ P := by
  by_contra hB
  have hcv := hcells hB
  obtain ⟨β0, hβ0, hmax⟩ := exists_max_root hP
  have hdpos := natDegree_pos hP
  have hd : (0 : ℝ) < P.natDegree := by exact_mod_cast hdpos
  have hG : ‖β0‖ ^ P.natDegree < θ ^ ((3 : ℝ) / 2) := by
    by_contra h
    push Not at h
    exact hB ⟨β0, hβ0, h⟩
  have h1 := one_le_max hP hunit hmax
  have hθ1 := theta_gt_one hθ
  have hp2 : (1 : ℝ) ≤ (p2q : ℝ) := by unfold p2q; norm_num
  have hθp := BoydF345Chain.theta_lt hθ hθ1.le hp2 p2_cubic
  have hL0 := BoydF345Chain.L0_gt (by linarith) hθp exp_L0_gt
  have hGpos : 0 < ‖β0‖ ^ P.natDegree := pow_pos (by linarith) _
  have hlogG := BoydF345Chain.logG_lt (by linarith) hGpos hG hL0
  rw [Real.log_pow] at hlogG
  have hx0 := xOut_pos hβ0 h1 hnu
  have hxle := xOut_le hP hmax h1
  have hkR : ((st.k : ℕ) : ℝ) = (kIn P : ℝ) := by rw [hk]
  have hk1 : (kIn P : ℝ) * (1 / (P.natDegree : ℝ)) ≤ 1 := by
    rw [mul_one_div, div_le_one hd]
    exact_mod_cast kIn_le hP
  have hlog0 : 0 ≤ Real.log ‖β0‖ := Real.log_nonneg h1
  -- x ≤ L (1 - k/d) ≤ L0 (1 - k/d)
  have hxt : xOut P ≤ (L0q : ℝ) * (1 - st.k * (1 / (P.natDegree : ℝ))) := by
    rw [hkR]
    have e : ((P.natDegree : ℝ) - kIn P) * Real.log ‖β0‖
        = ((P.natDegree : ℝ) * Real.log ‖β0‖) * (1 - (kIn P : ℝ) * (1 / (P.natDegree : ℝ))) := by
      field_simp
    have hnn : 0 ≤ 1 - (kIn P : ℝ) * (1 / (P.natDegree : ℝ)) := by linarith
    calc xOut P ≤ ((P.natDegree : ℝ) * Real.log ‖β0‖) * (1 - (kIn P : ℝ) * (1 / (P.natDegree : ℝ))) :=
          e ▸ hxle
      _ ≤ (L0q : ℝ) * (1 - (kIn P : ℝ) * (1 / (P.natDegree : ℝ))) :=
          mul_le_mul_of_nonneg_right hlogG.le hnn
  obtain ⟨c, hc, hs1, hs2, hx1, hx2⟩ := hcov _ _ hlo hhi hx0 hxt
  obtain ⟨hBc, hmode⟩ := hcv c hc hs1 hs2 hx1 hx2
  obtain ⟨hsig, hSm⟩ := sigOf_spec R
  have hshx : Real.sinh (xOut P) ≤ st.sh c :=
    le_trans (Real.sinh_le_sinh.mpr hx2) (hsh c hc)
  exact cell_contradiction R.hm1 hsig R.hS hSm hshx hBc (S0_of_data R hx0.le) hmode

/-! ## Midpoint split trees (`spec_region.check`) -/

/-- A binary midpoint-split tree of an x-interval. -/
inductive SplitTree
  | leaf
  | node (l r : SplitTree)

/-- The leaves of a split tree of `[a, b]`, as intervals. -/
def SplitTree.leaves : SplitTree → ℚ → ℚ → List (ℚ × ℚ)
  | .leaf, a, b => [(a, b)]
  | .node l r, a, b => l.leaves a ((a + b) / 2) ++ r.leaves ((a + b) / 2) b

/-- **Cover lemma for one split tree.**  Every point of `[a, b]` lies in some leaf. -/
theorem SplitTree.leaves_cover (t : SplitTree) : ∀ (a b : ℚ) (x : ℝ), (a : ℝ) ≤ x → x ≤ b →
    ∃ p ∈ t.leaves a b, (p.1 : ℝ) ≤ x ∧ x ≤ p.2 := by
  induction t with
  | leaf => intro a b x h1 h2; exact ⟨(a, b), by simp [SplitTree.leaves], h1, h2⟩
  | node l r ihl ihr =>
    intro a b x h1 h2
    rcases le_total x (((a + b) / 2 : ℚ) : ℝ) with h | h
    · obtain ⟨p, hp, hp1, hp2⟩ := ihl a ((a + b) / 2) x h1 h
      exact ⟨p, by simp [SplitTree.leaves, hp], hp1, hp2⟩
    · obtain ⟨p, hp, hp1, hp2⟩ := ihr ((a + b) / 2) b x h h2
      exact ⟨p, by simp [SplitTree.leaves, hp], hp1, hp2⟩

/-- Every leaf lies inside `[a, b]` (when `a ≤ b`). -/
theorem SplitTree.leaves_sub (t : SplitTree) : ∀ (a b : ℚ), a ≤ b →
    ∀ p ∈ t.leaves a b, a ≤ p.1 ∧ p.1 ≤ p.2 ∧ p.2 ≤ b := by
  induction t with
  | leaf =>
    intro a b hab p hp
    simp [SplitTree.leaves] at hp
    subst hp
    exact ⟨le_rfl, hab, le_rfl⟩
  | node l r ihl ihr =>
    intro a b hab p hp
    simp only [SplitTree.leaves, List.mem_append] at hp
    rcases hp with hp | hp
    · obtain ⟨h1, h2, h3⟩ := ihl a ((a + b) / 2) (by linarith) p hp
      exact ⟨h1, h2, by linarith⟩
    · obtain ⟨h1, h2, h3⟩ := ihr ((a + b) / 2) b (by linarith) p hp
      exact ⟨by linarith, h2, h3⟩

/-! ## The programs' stage: uniform grid refined by split trees -/

/-- `s1` of s-cell `i` (as `region`). -/
def s1Q (slo shi : ℚ) (ns i : ℕ) : ℚ := slo + (shi - slo) * i / ns
/-- `s2` of s-cell `i`. -/
def s2Q (slo shi : ℚ) (ns i : ℕ) : ℚ := slo + (shi - slo) * (i + 1) / ns
/-- `x1` of grid cell `(i, j)`. -/
def x1Q (k : ℕ) (slo shi : ℚ) (ns nx i j : ℕ) : ℚ := L0q * (1 - k * s1Q slo shi ns i) * j / nx

theorem x2Q_eq (k : ℕ) (slo shi : ℚ) (ns nx i j : ℕ) :
    x2Q k slo shi ns nx i j = L0q * (1 - k * s1Q slo shi ns i) * (j + 1) / nx := rfl

/-- The cells of the program's stage: for each grid cell `(i, j)`, the leaves of its split tree `T i j`. -/
def progMem (k : ℕ) (slo shi : ℚ) (ns nx : ℕ) (T : ℕ → ℕ → SplitTree) (c : CellQ) : Prop :=
  ∃ i < ns, ∃ j < nx, c.s1 = s1Q slo shi ns i ∧ c.s2 = s2Q slo shi ns i ∧
    (c.x1, c.x2) ∈ (T i j).leaves (x1Q k slo shi ns nx i j) (x2Q k slo shi ns nx i j)

/-- The program's stage: grid `ns × nx`, split trees `T`, per-leaf bounds `B`, and per-leaf
`sh = R(sinh_up(x2))` (`spec_region.cell_ok`). -/
def progStage (k : ℕ) (slo shi : ℚ) (ns nx : ℕ) (T : ℕ → ℕ → SplitTree) (B : CellQ → ℕ → ℝ → ℝ) : AStage where
  k := k
  slo := slo
  shi := shi
  mem := progMem k slo shi ns nx T
  B := B
  sh := fun c => ((Rup (sinhUpQ c.x2) : ℚ) : ℝ)

/-- **Cover lemma for the program's adaptive stage.** -/
theorem progStage_covers {k : ℕ} {slo shi : ℚ} {ns nx : ℕ} (T : ℕ → ℕ → SplitTree) (B : CellQ → ℕ → ℝ → ℝ)
    (hns : 0 < ns) (hnx : 0 < nx) : (progStage k slo shi ns nx T B).Covers := by
  intro s x hlo hhi hx0 hxt
  have hL : (0 : ℝ) ≤ (L0q : ℝ) := by unfold L0q; norm_num
  obtain ⟨i, j, hi, hj, h1, h2, h3, h4⟩ :=
    cell_of_point (slo := (slo : ℝ)) (shi := (shi : ℝ)) (k := ((k : ℕ) : ℝ)) hns hnx hlo hhi hx0 hxt
      (Nat.cast_nonneg _) hL
  have ex1 : (xCell (xTop (L0q : ℝ) (k : ℝ) (sCell (slo : ℝ) (shi : ℝ) ns i).1) nx j).1 =
      ((x1Q k slo shi ns nx i j : ℚ) : ℝ) := by
    simp only [x1Q, s1Q, xCell, xTop, sCell]; push_cast; ring
  rw [ex1] at h3
  rw [← x2Q_cast] at h4
  obtain ⟨p, hp, hp1, hp2⟩ := (T i j).leaves_cover _ _ x h3 h4
  refine ⟨⟨s1Q slo shi ns i, s2Q slo shi ns i, p.1, p.2⟩, ⟨i, hi, j, hj, rfl, rfl, hp⟩, ?_, ?_, hp1, hp2⟩
  · simp only [s1Q]; push_cast; simpa [sCell] using h1
  · simp only [s2Q]; push_cast; simpa [sCell] using h2

/-- **`sinh(x2) ≤ sh` on every leaf of the program's adaptive stage**, given `0 ≤ slo ≤ shi`, `k · shi ≤ 1`. -/
theorem progStage_sh {k : ℕ} {slo shi : ℚ} {ns nx : ℕ} (T : ℕ → ℕ → SplitTree) (B : CellQ → ℕ → ℝ → ℝ)
    (h0 : 0 ≤ slo) (h1 : slo ≤ shi) (hk : (k : ℚ) * shi ≤ 1) : (progStage k slo shi ns nx T B).ShValid := by
  rintro c ⟨i, hi, j, hj, -, -, hc⟩
  obtain ⟨hb0, hb1⟩ := x2Q_mem hi hj h0 h1 hk
  have hnx : (0 : ℚ) < nx := by exact_mod_cast (lt_of_le_of_lt (Nat.zero_le j) hj)
  -- x1 = x2 * j / (j + 1) lies in [0, x2]
  have e1 : x1Q k slo shi ns nx i j = x2Q k slo shi ns nx i j * (j / (j + 1)) := by
    simp only [x1Q, x2Q_eq]; field_simp
  have hq0 : (0 : ℚ) ≤ j / (j + 1) := by positivity
  have hq1 : (j : ℚ) / (j + 1) ≤ 1 := by rw [div_le_one (by positivity)]; linarith
  have ha0 : 0 ≤ x1Q k slo shi ns nx i j := by rw [e1]; exact mul_nonneg hb0 hq0
  have hab : x1Q k slo shi ns nx i j ≤ x2Q k slo shi ns nx i j := by
    rw [e1]; nlinarith
  obtain ⟨l1, l2, l3⟩ := (T i j).leaves_sub _ _ hab _ hc
  have hx0 : (0 : ℚ) ≤ c.x2 := by simp only at l1 l2 l3; linarith
  have hx1 : c.x2 ≤ 1 := by simp only at l3; linarith
  have hs := BoydF345A.Elementary.sinh_le_up (x := ((c.x2 : ℚ) : ℝ)) (by exact_mod_cast hx0)
    (by exact_mod_cast hx1)
  have hr : ((sinhUpQ c.x2 : ℚ) : ℝ) < ((Rup (sinhUpQ c.x2) : ℚ) : ℝ) := by exact_mod_cast Rup_gt _
  have he : ((sinhUpQ c.x2 : ℚ) : ℝ) = ((c.x2 : ℚ) : ℝ) + ((c.x2 : ℚ) : ℝ) ^ 3 / 6 +
      ((c.x2 : ℚ) : ℝ) ^ 5 / 120 + ((c.x2 : ℚ) : ℝ) ^ 7 / 5040 + 2 * ((c.x2 : ℚ) : ℝ) ^ 9 / 362880 := by
    simp only [sinhUpQ]; push_cast; ring
  show Real.sinh ((c.x2 : ℚ) : ℝ) ≤ ((Rup (sinhUpQ c.x2) : ℚ) : ℝ)
  linarith

/-! ## Rows over adaptive stages -/

/-- HYPOTHESIS bundle for certificate row `k`, `d ≥ dmin`, with program stages refined by split trees.
* `R`: ONE chosen reduction datum per `P` (e.g. `chooserRD` from Schur chains);
* `stages`: each is `(slo, shi, ns, nx, T, B)`; `wf`: `ns, nx > 0`, `0 ≤ slo ≤ shi`, `k · shi ≤ 1`
  (rational comparisons);
* `cover`: the stages cover every `d ≥ dmin`;
* `cells`: on every leaf containing a counterexample's `(1/d, x)`, `sig O_m ≤ B(m, sig)` and the leaf is
  accepted in a mode of `Mode` (output of `spec_region.py` with the split trees recorded + certificate lemma). -/
structure AFRowInputs (θ : ℝ) (k dmin : ℕ) where
  R : ∀ P : ℤ[X], Admissible P → IsUnit (P.coeff 0) → ¬ Reciprocal P → kIn P = k → ReductionData P
  stages : List (ℚ × ℚ × ℕ × ℕ × (ℕ → ℕ → SplitTree) × (CellQ → ℕ → ℝ → ℝ))
  wf : ∀ st ∈ stages, 0 < st.2.2.1 ∧ 0 < st.2.2.2.1 ∧ 0 ≤ st.1 ∧ st.1 ≤ st.2.1 ∧ (k : ℚ) * st.2.1 ≤ 1
  cover : ∀ d : ℕ, dmin ≤ d → ∃ st ∈ stages, (st.1 : ℝ) ≤ 1 / (d : ℝ) ∧ 1 / (d : ℝ) ≤ (st.2.1 : ℝ)
  cells : ∀ st ∈ stages, ∀ P hP hu hr hk,
    (st.1 : ℝ) ≤ 1 / (P.natDegree : ℝ) → 1 / (P.natDegree : ℝ) ≤ (st.2.1 : ℝ) → ¬ BoydIneq θ P →
    ACellsValid (progStage k st.1 st.2.1 st.2.2.1 st.2.2.2.1 st.2.2.2.2.1 st.2.2.2.2.2) P.natDegree (xOut P)
      (R P hP hu hr hk).m (sigOf (R P hP hu hr hk)) (((R P hP hu hr hk).S (R P hP hu hr hk).m : ℚ) : ℝ)
      ((R P hP hu hr hk).I (R P hP hu hr hk).m) ((R P hP hu hr hk).O (R P hP hu hr hk).m)

/-- **Certificate row `k`, `d ≥ dmin`, adaptive cell model.**  A monic irreducible non-cyclotomic unit
`P ∈ ℤ[X]`, not reciprocal, with exactly `k` roots in `|z| < 1` and degree `≥ dmin`, has
`house(P)^d ≥ θ^{3/2}`, given `AFRowInputs θ k dmin` and no root on the unit circle.  The cover of the
region by the split cells and the stage numerics are proved. -/
theorem boyd_of_AFRow {θ : ℝ} (hθ : θ ^ 3 = θ + 1) {k dmin : ℕ} (F : AFRowInputs θ k dmin)
    (Hnu : NoUnimodularInput) {P : ℤ[X]} (hP : Admissible P) (hunit : IsUnit (P.coeff 0))
    (hnr : ¬ Reciprocal P) (hk : kIn P = k) (hd : dmin ≤ P.natDegree) : BoydIneq θ P := by
  obtain ⟨st, hst, hlo, hhi⟩ := F.cover _ hd
  obtain ⟨hns, hnx, h0, h1, hks⟩ := F.wf st hst
  exact boyd_of_astage hθ hP hunit (Hnu P hP hnr) (F.R P hP hunit hnr hk) _
    (progStage_covers _ _ hns hnx) (progStage_sh _ _ h0 h1 hks) hk.symm hlo hhi
    (F.cells st hst P hP hunit hnr hk hlo hhi)

end

end BoydTeam.T2

#print axioms BoydTeam.T2.boyd_of_astage
#print axioms BoydTeam.T2.progStage_covers
#print axioms BoydTeam.T2.progStage_sh
#print axioms BoydTeam.T2.boyd_of_AFRow
