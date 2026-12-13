import GodelMonodromy.BoydTeam.T10b.Stage3Bridge
import GodelMonodromy.BoydTeam.T7.K3S10.Acc

/-!
# T10b: stage k = 3, d = 41..44 accepted, checked by the kernel (T7)

AI-only (Lean team member T10b, integrator, 13 Dec 2026), unrefereed.  New file; edits nothing.

T7 checked every cell of the program's grid of stage k3 41–44 (3 × 160 cells, no split) and all 280
branch-and-bound tasks it uses with `decide +kernel` (`T7.K3S10.stage_ok`).  Through the bridge
(`T10b.stage_leafAccept3`) this is the field `accepted` of row k = 3 on that stage, with the program's bounds
`progBQ` (`cell_B` of the stage's certificates `k3_d41_44.json`).
-/

namespace BoydTeam.T10b

open BoydTeam.T2 BoydTeam.T2.CertData BoydTeam.T10

/-- **Stage k3 41–44: every leaf passes the program's acceptance test** (kernel-checked). -/
theorem k3_41_44_accepted :
    ∀ c, progMem 3 BoydTeam.T7.K3S10.sp.slo BoydTeam.T7.K3S10.sp.shi BoydTeam.T7.K3S10.sp.ns
        BoydTeam.T7.K3S10.sp.nx (fun _ _ => SplitTree.leaf) c →
      LeafAccept 3 (Rup (sinhUpQ c.x2)) c.x1 c.x2 (progBQ 3 (specsK3.drop 1) (certsK3.drop 1) BoydTeam.T7.K3S10.sp c) :=
  stage_leafAccept3 (cs := BoydTeam.T7.K3S10.cs) (ts := BoydTeam.T7.K3S10.tasks) (by rfl) (by decide)
    (fun i hi j hj => BoydTeam.T7.K3S10.stage_ok i hi j hj)

theorem k3_41_44_mem : BoydTeam.T7.K3S10.sp ∈ specsK3.drop 1 := by
  simp [BoydTeam.T7.K3S10.sp, specsK3]

/-- The checked stages of row k = 3, in the form `CellsKC.toP` takes. -/
theorem k3_done : ∀ sp ∈ [BoydTeam.T7.K3S10.sp], ∀ c, progMem 3 sp.slo sp.shi sp.ns sp.nx
    (fun _ _ => SplitTree.leaf) c →
      LeafAccept 3 (Rup (sinhUpQ c.x2)) c.x1 c.x2 (progBQ 3 (specsK3.drop 1) (certsK3.drop 1) sp c) := by
  intro sp hsp
  rw [List.mem_singleton] at hsp
  subst hsp
  exact k3_41_44_accepted

end BoydTeam.T10b

#print axioms BoydTeam.T10b.k3_41_44_accepted
#print axioms BoydTeam.T10b.k3_done
