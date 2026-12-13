/-
T7 (AI-written, 12 Dec 2026, unrefereed).  Row k = 3, stage d = 41..44 (`specsK3[10]`, certificates `certsK3[10]`
= k3_d41_44.json): EVERY cell of the program's grid (3 s-cells × 160 x-cells) is accepted (`CellAcc`), the
branch-and-bound alternative referring to the task list `K3S10.tasks`, each of whose tasks satisfies `RemBound3`
(`K3S10.all_ok`).  All checks by the kernel (`decide +kernel`), in 12 chunks of 40 cells.
-/
import GodelMonodromy.BoydTeam.T7.K3S10.All
import GodelMonodromy.BoydTeam.T7.Acc3
import Mathlib.Tactic.IntervalCases

namespace BoydTeam.T7.K3S10

open BoydTeam.T7 BoydTeam.T7.Rem3 BoydTeam.T7.Region3 BoydTeam.T2 BoydTeam.T2.CertData

/-- The stage. -/
def sp : StageSpec := specsK3.getD 10 ⟨1, none, 1, 1⟩
/-- Its certificates. -/
def cs : List CertRaw := certsK3.getD 10 []

theorem sp_ns : sp.ns = 3 := rfl
theorem sp_nx : sp.nx = 160 := rfl

theorem c00 : rowAccB 3 sp cs tasks 0 (List.range' 0 40) = true := by decide +kernel
theorem c01 : rowAccB 3 sp cs tasks 0 (List.range' 40 40) = true := by decide +kernel
theorem c02 : rowAccB 3 sp cs tasks 0 (List.range' 80 40) = true := by decide +kernel
theorem c03 : rowAccB 3 sp cs tasks 0 (List.range' 120 40) = true := by decide +kernel
theorem c10 : rowAccB 3 sp cs tasks 1 (List.range' 0 40) = true := by decide +kernel
theorem c11 : rowAccB 3 sp cs tasks 1 (List.range' 40 40) = true := by decide +kernel
theorem c12 : rowAccB 3 sp cs tasks 1 (List.range' 80 40) = true := by decide +kernel
theorem c13 : rowAccB 3 sp cs tasks 1 (List.range' 120 40) = true := by decide +kernel
theorem c20 : rowAccB 3 sp cs tasks 2 (List.range' 0 40) = true := by decide +kernel
theorem c21 : rowAccB 3 sp cs tasks 2 (List.range' 40 40) = true := by decide +kernel
theorem c22 : rowAccB 3 sp cs tasks 2 (List.range' 80 40) = true := by decide +kernel
theorem c23 : rowAccB 3 sp cs tasks 2 (List.range' 120 40) = true := by decide +kernel

theorem row_acc (i : ℕ) (hi : i < 3) :
    ∀ j < 160, CellAcc cs 3 (cellOf 3 sp i j).1 (cellOf 3 sp i j).2.1 (cellOf 3 sp i j).2.2.1
      (cellOf 3 sp i j).2.2.2 i j tasks := by
  have h := chunks_cover (P := fun j => CellAcc cs 3 (cellOf 3 sp i j).1 (cellOf 3 sp i j).2.1
      (cellOf 3 sp i j).2.2.1 (cellOf 3 sp i j).2.2.2 i j tasks) 40 4
  refine fun j hj => h ?_ j (by omega)
  intro q hq
  interval_cases i <;> interval_cases q
  · exact rowAccB_sound c00
  · exact rowAccB_sound c01
  · exact rowAccB_sound c02
  · exact rowAccB_sound c03
  · exact rowAccB_sound c10
  · exact rowAccB_sound c11
  · exact rowAccB_sound c12
  · exact rowAccB_sound c13
  · exact rowAccB_sound c20
  · exact rowAccB_sound c21
  · exact rowAccB_sound c22
  · exact rowAccB_sound c23

/-- **Stage d = 41..44 of row k = 3: every grid cell is accepted, and every branch-and-bound task it uses holds.**
For every s-cell i < 3 and x-cell j < 160 (cells exactly as `spec_region.region`): 4 sh < 1, or for every m ≤ 3 and
sig = ±1, the program's remainder test rem < T passes, or m = 3, T > 0 and `RemBound3` holds for the cell's data
(sig, x-range, I_n ∈ [−B(n,+), B(n,−)], T = m − B(m, sig) − 2 m sh, with B = `cellBQ`). -/
theorem stage_ok :
    ∀ i < sp.ns, ∀ j < sp.nx,
      let c := cellOf 3 sp i j
      CellAcc cs 3 c.1 c.2.1 c.2.2.1 c.2.2.2 i j tasks ∧
      ∀ m sg, taskOf cs 3 c.1 c.2.1 c.2.2.1 c.2.2.2 i j m sg ∈ tasks →
        RemBoundT (taskOf cs 3 c.1 c.2.1 c.2.2.1 c.2.2.2 i j m sg) := by
  intro i hi j hj
  rw [sp_ns] at hi; rw [sp_nx] at hj
  exact ⟨row_acc i hi j hj, fun m sg hm => all_ok _ hm⟩

end BoydTeam.T7.K3S10

#print axioms BoydTeam.T7.K3S10.stage_ok
