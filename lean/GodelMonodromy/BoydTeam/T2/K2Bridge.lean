import GodelMonodromy.BoydTeam.T10b.Stage3Bridge

/-!
# T2: kernel-checked k = 2 cells give the row's acceptance field (AI-only, unrefereed, 13 Dec 2026)

The kernel checks of the k = 2 stages use T7's Boolean cell test `T7.Region3.rowAccB 2 sp cs [] i js` (the
program's `spec_region.cell_ok` for k = 2: skip `4 sh < 1`, or for m = 1, 2 and both signs `rem < T` with
`rem = 0` except `(m, sig) = (2, −1)`: `rem = (x2/2) Bmax_1²`; no branch and bound, task list `[]`).

* `leafAccept_of_cellAcc2` (PROVED): T7's `CellAcc cs 2 … []` ⟹ T10's `LeafAccept 2` with the same bounds.
* `stage_leafAccept2` (PROVED): for a stage without splits whose certificates have no annulus, acceptance of every
  grid cell gives the acceptance of every leaf with T10's bounds `progBQ` (shape of `CellsKC.toP`'s `hdone`).
-/

namespace BoydTeam.T2

open BoydTeam.T10 BoydTeam.T10b

/-- **T7's cell acceptance ⟹ T10's `LeafAccept`, k = 2.** -/
theorem leafAccept_of_cellAcc2 {cs : List CertRaw} {s1 s2 x1 x2 : ℚ} {i j : ℕ}
    (hacc : BoydTeam.T7.Region3.CellAcc cs 2 s1 s2 x1 x2 i j []) :
    LeafAccept 2 (Rup (sinhUpQ x2)) x1 x2 (fun n sg => BoydTeam.T7.Region3.cellBQ cs 2 s1 s2 x1 x2 n sg) := by
  rcases hacc with h | h
  · exact Or.inl h
  right
  intro m hm1 hm2 sg hsg
  have hb1 : (BoydTeam.T7.Region3.bmaxQ cs 2 s1 s2 x1 x2).getD 0 0 =
      bmaxQ (fun n sg => BoydTeam.T7.Region3.cellBQ cs 2 s1 s2 x1 x2 n sg) 1 := by
    simp [BoydTeam.T7.Region3.bmaxQ, bmaxQ, qmax_eqQ, List.range_succ]
  rcases h m hm1 hm2 sg hsg with hr | ⟨h3, -, -⟩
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
  · omega

/-- **A kernel-checked k = 2 stage (no split) gives `accepted` on that stage.** -/
theorem stage_leafAccept2 {specs : List StageSpec} {certs : List (List CertRaw)} {sp : StageSpec}
    {cs : List CertRaw}
    (hcs : certsOf specs certs sp = cs) (hnone : cs.all (fun c => c.ann.isNone) = true)
    (hok : ∀ i < sp.ns, ∀ j < sp.nx,
      BoydTeam.T7.Region3.CellAcc cs 2 (BoydTeam.T7.Region3.cellOf 2 sp i j).1
        (BoydTeam.T7.Region3.cellOf 2 sp i j).2.1 (BoydTeam.T7.Region3.cellOf 2 sp i j).2.2.1
        (BoydTeam.T7.Region3.cellOf 2 sp i j).2.2.2 i j []) :
    ∀ c, progMem 2 sp.slo sp.shi sp.ns sp.nx (fun _ _ => SplitTree.leaf) c →
      LeafAccept 2 (Rup (sinhUpQ c.x2)) c.x1 c.x2 (progBQ 2 specs certs sp c) := by
  intro c hc
  obtain ⟨i, hi, j, hj, h1, h2, hx⟩ := hc
  simp only [SplitTree.leaves, List.mem_singleton, Prod.mk.injEq] at hx
  obtain ⟨hx1, hx2⟩ := hx
  have hB : progBQ 2 specs certs sp c = fun n sg =>
      BoydTeam.T7.Region3.cellBQ cs 2 (BoydTeam.T7.Region3.cellOf 2 sp i j).1
        (BoydTeam.T7.Region3.cellOf 2 sp i j).2.1 (BoydTeam.T7.Region3.cellOf 2 sp i j).2.2.1
        (BoydTeam.T7.Region3.cellOf 2 sp i j).2.2.2 n sg := by
    funext n sg
    unfold progBQ
    rw [hcs, BoydTeam.T7.Region3.cellBQstd_eq hnone, h1, h2, hx1, hx2]
    rfl
  rw [hB, hx1, hx2]
  exact leafAccept_of_cellAcc2 (hok i hi j hj)

end BoydTeam.T2

#print axioms BoydTeam.T2.leafAccept_of_cellAcc2
#print axioms BoydTeam.T2.stage_leafAccept2
