import Mathlib
import GodelMonodromy.BoydTeam.T10.RowsP
import GodelMonodromy.BoydTeam.T7.Acc3
import GodelMonodromy.BoydTeam.T7.Tasks3

/-!
# T10b: kernel-checked stages plug into the row hypotheses (bridge T7 → T10)

AI-only (Lean team member T10b, integrator, 13 Dec 2026), unrefereed.  New file; edits nothing.

T7 checks whole stages in the kernel: every cell of the program's uniform grid passes `T7.Region3.CellAcc` (the
program's `cell_ok`, with T7's rational `remQ`, `TQ`, `cellBQ`) and every branch-and-bound task it uses satisfies
`RemBound3` (`RemBoundT`).  The row hypotheses of `BoydAssembly2` (`T10.CellsKP`) ask instead for
`T10.LeafAccept k` with the bounds `progBQ` (standard certificates of the stage).  Here:

* `leafAccept_of_cellAcc3` (PROVED): for k = 3, `CellAcc` + task soundness ⟹ `LeafAccept 3` with the same bounds.
  The crude remainder: T7's `crudeQ 3 [b1, b2]` and T3's `qrem` are both `b1³/2 + (3/2) b1 b2` (`crudeQ3`, `qrem3`).
* `stage_leafAccept3` (PROVED): for a stage with no split, a kernel check of all its grid cells gives the field
  `accepted` of `CellsKP` on that stage (with `progBQ`, when the stage's certificates have no annulus).
* `CellsKC θ k specs certs done` (structure): like `CellsKP`, but `accepted` is asked only for the stages NOT in
  the list `done`; the stages in `done` use the uniform grid (no split).  `CellsKC.toP` (PROVED): with a proof of
  acceptance for each stage in `done`, it gives `CellsKP`.  So each kernel-checked stage removes one stage from
  the trusted hypothesis.
-/

namespace BoydTeam.T10b

open Polynomial BoydAssembly BoydTeam.T2 BoydTeam.T10 BoydF345Chain

noncomputable section

/-! ## 1. The crude remainder for m = 3 -/

theorem qmax_eqQ (a b : ℚ) : BoydTeam.T7.Region3.qmax a b = max a b := by
  unfold BoydTeam.T7.Region3.qmax
  split_ifs with h
  · exact (max_eq_right h).symm
  · exact (max_eq_left (le_of_lt (not_le.mp h))).symm

theorem crudeQ3 (a b : ℚ) : BoydTeam.T7.Region3.crudeQ 3 [a, b] = a ^ 3 / 2 + 3 / 2 * a * b := by
  simp [BoydTeam.T7.Region3.crudeQ, List.range_succ]
  ring

theorem qrem3 (B : ℕ → ℝ) : BoydTeam.T3.qrem B 3 = B 1 ^ 3 / 2 + 3 / 2 * B 1 * B 2 := by
  simp [BoydTeam.T3.qrem, Finset.sum_range_succ, BoydTeam.T3.eplus_succ, BoydTeam.T3.eplus]
  ring

/-- T7's crude remainder equals T3's `qrem`, m = 4 (for the k = 4, 5 stages). -/
theorem crude_eq4 (B : ℕ → ℚ) : ((BoydTeam.T7.Region3.crudeQ 4 [B 1, B 2, B 3] : ℚ) : ℝ) =
    BoydTeam.T3.qrem (fun n => ((B n : ℚ) : ℝ)) 4 := by
  simp [BoydTeam.T7.Region3.crudeQ, List.range_succ, BoydTeam.T3.qrem, Finset.sum_range_succ,
    BoydTeam.T3.eplus_succ, BoydTeam.T3.eplus]
  ring

/-- T7's crude remainder equals T3's `qrem`, m = 5. -/
theorem crude_eq5 (B : ℕ → ℚ) : ((BoydTeam.T7.Region3.crudeQ 5 [B 1, B 2, B 3, B 4] : ℚ) : ℝ) =
    BoydTeam.T3.qrem (fun n => ((B n : ℚ) : ℝ)) 5 := by
  simp [BoydTeam.T7.Region3.crudeQ, List.range_succ, BoydTeam.T3.qrem, Finset.sum_range_succ,
    BoydTeam.T3.eplus_succ, BoydTeam.T3.eplus]
  ring

/-! ## 2. One cell -/

/-- **T7's cell acceptance ⟹ T10's `LeafAccept`, k = 3.** -/
theorem leafAccept_of_cellAcc3 {cs : List CertRaw} {s1 s2 x1 x2 : ℚ} {i j : ℕ}
    {ts : List BoydTeam.T7.Region3.Task}
    (hacc : BoydTeam.T7.Region3.CellAcc cs 3 s1 s2 x1 x2 i j ts)
    (hts : ∀ m sg, BoydTeam.T7.Region3.taskOf cs 3 s1 s2 x1 x2 i j m sg ∈ ts →
      BoydTeam.T7.Rem3.RemBoundT (BoydTeam.T7.Region3.taskOf cs 3 s1 s2 x1 x2 i j m sg)) :
    LeafAccept 3 (Rup (sinhUpQ x2)) x1 x2 (fun n sg => BoydTeam.T7.Region3.cellBQ cs 3 s1 s2 x1 x2 n sg) := by
  rcases hacc with h | h
  · exact Or.inl h
  right
  intro m hm1 hm3 sg hsg
  have hb1 : (BoydTeam.T7.Region3.bmaxQ cs 3 s1 s2 x1 x2).getD 0 0 =
      bmaxQ (fun n sg => BoydTeam.T7.Region3.cellBQ cs 3 s1 s2 x1 x2 n sg) 1 := by
    simp [BoydTeam.T7.Region3.bmaxQ, bmaxQ, qmax_eqQ, List.range_succ]
  rcases h m hm1 hm3 sg hsg with hr | ⟨h3, -, hmem⟩
  · interval_cases m
    · left
      refine ⟨rfl, ?_⟩
      simpa [BoydTeam.T7.Region3.remQ, BoydTeam.T7.Region3.TQ, BoydTeam.T7.Region3.shQ] using hr
    · rcases hsg with rfl | rfl
      · right; left
        refine ⟨rfl, rfl, ?_⟩
        simpa [BoydTeam.T7.Region3.remQ, BoydTeam.T7.Region3.TQ, BoydTeam.T7.Region3.shQ] using hr
      · right; right; left
        refine ⟨rfl, rfl, ?_⟩
        simp only [BoydTeam.T7.Region3.remQ, BoydTeam.T7.Region3.TQ, BoydTeam.T7.Region3.shQ] at hr
        rw [hb1] at hr
        simpa using hr
    · right; right; right; left
      refine ⟨le_rfl, ?_⟩
      have e : BoydTeam.T7.Region3.remQ cs 3 s1 s2 x1 x2 3 sg =
          bmaxQ (fun n sg => BoydTeam.T7.Region3.cellBQ cs 3 s1 s2 x1 x2 n sg) 1 ^ 3 / 2 +
            3 / 2 * bmaxQ (fun n sg => BoydTeam.T7.Region3.cellBQ cs 3 s1 s2 x1 x2 n sg) 1 *
              bmaxQ (fun n sg => BoydTeam.T7.Region3.cellBQ cs 3 s1 s2 x1 x2 n sg) 2 := by
        simp [BoydTeam.T7.Region3.remQ, BoydTeam.T7.Region3.bmaxQ, List.range_succ]
        rw [crudeQ3]
        simp [bmaxQ, qmax_eqQ]
      rw [e] at hr
      rw [qrem3]
      have hr' : (((bmaxQ (fun n sg => BoydTeam.T7.Region3.cellBQ cs 3 s1 s2 x1 x2 n sg) 1 ^ 3 / 2 +
            3 / 2 * bmaxQ (fun n sg => BoydTeam.T7.Region3.cellBQ cs 3 s1 s2 x1 x2 n sg) 1 *
              bmaxQ (fun n sg => BoydTeam.T7.Region3.cellBQ cs 3 s1 s2 x1 x2 n sg) 2 : ℚ)) : ℝ) <
          ((BoydTeam.T7.Region3.TQ cs 3 s1 s2 x1 x2 3 sg : ℚ) : ℝ) := by exact_mod_cast hr
      push_cast at hr' ⊢
      simpa [BoydTeam.T7.Region3.TQ, BoydTeam.T7.Region3.shQ] using hr'
  · have hR := hts m sg hmem
    interval_cases m
    right; right; right; right; left
    refine ⟨rfl, ?_⟩
    simpa [BoydTeam.T7.Rem3.RemBoundT, BoydTeam.T7.Region3.taskOf, BoydTeam.T7.Region3.TQ,
      BoydTeam.T7.Region3.shQ, List.range_succ] using hR

/-! ## 3. One stage without splits -/

/-- **A kernel-checked stage (no split) gives `accepted` on that stage, k = 3.** -/
theorem stage_leafAccept3 {specs : List StageSpec} {certs : List (List CertRaw)} {sp : StageSpec}
    {cs : List CertRaw} {ts : List BoydTeam.T7.Region3.Task}
    (hcs : certsOf specs certs sp = cs) (hnone : cs.all (fun c => c.ann.isNone) = true)
    (hok : ∀ i < sp.ns, ∀ j < sp.nx,
      BoydTeam.T7.Region3.CellAcc cs 3 (BoydTeam.T7.Region3.cellOf 3 sp i j).1
        (BoydTeam.T7.Region3.cellOf 3 sp i j).2.1 (BoydTeam.T7.Region3.cellOf 3 sp i j).2.2.1
        (BoydTeam.T7.Region3.cellOf 3 sp i j).2.2.2 i j ts ∧
      ∀ m sg, BoydTeam.T7.Region3.taskOf cs 3 (BoydTeam.T7.Region3.cellOf 3 sp i j).1
          (BoydTeam.T7.Region3.cellOf 3 sp i j).2.1 (BoydTeam.T7.Region3.cellOf 3 sp i j).2.2.1
          (BoydTeam.T7.Region3.cellOf 3 sp i j).2.2.2 i j m sg ∈ ts →
        BoydTeam.T7.Rem3.RemBoundT (BoydTeam.T7.Region3.taskOf cs 3 (BoydTeam.T7.Region3.cellOf 3 sp i j).1
          (BoydTeam.T7.Region3.cellOf 3 sp i j).2.1 (BoydTeam.T7.Region3.cellOf 3 sp i j).2.2.1
          (BoydTeam.T7.Region3.cellOf 3 sp i j).2.2.2 i j m sg)) :
    ∀ c, progMem 3 sp.slo sp.shi sp.ns sp.nx (fun _ _ => SplitTree.leaf) c →
      LeafAccept 3 (Rup (sinhUpQ c.x2)) c.x1 c.x2 (progBQ 3 specs certs sp c) := by
  intro c hc
  obtain ⟨i, hi, j, hj, h1, h2, hx⟩ := hc
  simp only [SplitTree.leaves, List.mem_singleton, Prod.mk.injEq] at hx
  obtain ⟨hx1, hx2⟩ := hx
  obtain ⟨hA, hT⟩ := hok i hi j hj
  have hB : progBQ 3 specs certs sp c = fun n sg =>
      BoydTeam.T7.Region3.cellBQ cs 3 (BoydTeam.T7.Region3.cellOf 3 sp i j).1
        (BoydTeam.T7.Region3.cellOf 3 sp i j).2.1 (BoydTeam.T7.Region3.cellOf 3 sp i j).2.2.1
        (BoydTeam.T7.Region3.cellOf 3 sp i j).2.2.2 n sg := by
    funext n sg
    unfold progBQ
    rw [hcs, BoydTeam.T7.Region3.cellBQstd_eq hnone, h1, h2, hx1, hx2]
    rfl
  rw [hB, hx1, hx2]
  exact leafAccept_of_cellAcc3 hA hT

/-! ## 4. Rows with some stages kernel-checked -/

open Classical in
/-- The split trees, with the uniform grid on the checked stages `done`. -/
def tsC (done : List StageSpec) (Ts : StageSpec → ℕ → ℕ → SplitTree) : StageSpec → ℕ → ℕ → SplitTree :=
  fun sp => if sp ∈ done then fun _ _ => SplitTree.leaf else Ts sp

/-- Remaining hypothesis of row `k` when the stages in `done` are kernel-checked: as `T10.CellsKP`, but the
program's acceptance `accepted` is asked only for the stages not in `done` (the stages in `done` use the uniform
grid of the program, with no split). -/
structure CellsKC (θ : ℝ) (k : ℕ) (specs : List StageSpec) (certs : List (List CertRaw))
    (done : List StageSpec) where
  Ts : StageSpec → ℕ → ℕ → SplitTree
  accepted : ∀ sp ∈ specs, sp ∉ done → ∀ c, progMem k sp.slo sp.shi sp.ns sp.nx (Ts sp) c →
    LeafAccept k (Rup (sinhUpQ c.x2)) c.x1 c.x2 (progBQ k specs certs sp c)
  obound : ∀ sp ∈ specs, ∀ P : ℤ[X], Admissible P → IsUnit (P.coeff 0) → ¬ Reciprocal P → kIn P = k →
    ¬ BoydIneq θ P → ∀ c, progMem k sp.slo sp.shi sp.ns sp.nx (tsC done Ts sp) c →
      (c.s1 : ℝ) ≤ 1 / (P.natDegree : ℝ) → 1 / (P.natDegree : ℝ) ≤ c.s2 →
      (c.x1 : ℝ) ≤ xOut P → xOut P ≤ c.x2 →
      ∀ n, 1 ≤ n → n ≤ k → ∀ sg : ℤ, (sg = 1 ∨ sg = -1) →
        (sg : ℝ) * BoydTeam.T4.Oout P n ≤ progBQ k specs certs sp c n sg

/-- **Checked stages + the rest ⟹ `CellsKP`** (PROVED). -/
def CellsKC.toP {θ : ℝ} {k : ℕ} {specs : List StageSpec} {certs : List (List CertRaw)} {done : List StageSpec}
    (F : CellsKC θ k specs certs done)
    (hdone : ∀ sp ∈ done, ∀ c, progMem k sp.slo sp.shi sp.ns sp.nx (fun _ _ => SplitTree.leaf) c →
      LeafAccept k (Rup (sinhUpQ c.x2)) c.x1 c.x2 (progBQ k specs certs sp c)) :
    CellsKP θ k specs certs where
  Ts := tsC done F.Ts
  accepted := by
    intro sp hsp c hc
    by_cases h : sp ∈ done
    · simp only [tsC, h, ite_true] at hc
      exact hdone sp h c hc
    · simp only [tsC, h, ite_false] at hc
      exact F.accepted sp hsp h c hc
  obound := F.obound

end

end BoydTeam.T10b

#print axioms BoydTeam.T10b.leafAccept_of_cellAcc3
#print axioms BoydTeam.T10b.stage_leafAccept3
#print axioms BoydTeam.T10b.CellsKC.toP
#print axioms BoydTeam.T10b.crude_eq4
#print axioms BoydTeam.T10b.crude_eq5
