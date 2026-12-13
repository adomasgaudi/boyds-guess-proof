/-
T7 (Lean team, AI-written, 12 Dec 2026, unrefereed).  Checking a LIST of m = 3 branch-and-bound tasks.

`RemBoundT t` is `RemBound3` for the task's data (sig, x-range, I-box for n = 1, 2, threshold T).
`allOK ts cs` checks task by task with `check3T`, `cs` giving for each task its four root intervals and its box
tree.  `allOK_sound`: `allOK ts cs = true ⟹ ∀ t ∈ ts, RemBoundT t`.
-/
import GodelMonodromy.BoydTeam.T7.Rem3
import GodelMonodromy.BoydTeam.T7.Region3

namespace BoydTeam.T7.Rem3

open BoydTeam.T7 BoydTeam.T7.Region3

/-- `RemBound3` for a task of `Region3.bbTasks` (m = 3). -/
def RemBoundT (t : Task) : Prop :=
  RemBound3 t.sg t.x1 t.x2 (t.lo.getD 0 0) (t.hi.getD 0 0) (t.lo.getD 1 0) (t.hi.getD 1 0) t.T

/-- Certificate of one task: root intervals for S, K, I1, I2 and the box tree. -/
structure TaskCert where
  sI : Itv
  kI : Itv
  i1I : Itv
  i2I : Itv
  tree : BTree

def taskOK (t : Task) (c : TaskCert) : Bool :=
  decide (t.m = 3) &&
  check3T t.sg t.x1 t.x2 c.sI c.kI c.i1I c.i2I (t.lo.getD 0 0) (t.hi.getD 0 0) (t.lo.getD 1 0) (t.hi.getD 1 0)
    t.T c.tree

def allOK : List Task → List TaskCert → Bool
  | [], [] => true
  | t :: ts, c :: cs => taskOK t c && allOK ts cs
  | _, _ => false

theorem taskOK_sound {t : Task} {c : TaskCert} (h : taskOK t c = true) : RemBoundT t := by
  unfold taskOK at h; rw [Bool.and_eq_true] at h
  exact check3T_sound h.2

theorem allOK_sound : ∀ (ts : List Task) (cs : List TaskCert), allOK ts cs = true → ∀ t ∈ ts, RemBoundT t
  | [], [], _, t, ht => by simp at ht
  | t0 :: ts, c :: cs, h, t, ht => by
    unfold allOK at h; rw [Bool.and_eq_true] at h
    rcases List.mem_cons.mp ht with rfl | ht
    · exact taskOK_sound h.1
    · exact allOK_sound ts cs h.2 t ht
  | [], _ :: _, h, _, _ => by simp [allOK] at h
  | _ :: _, [], h, _, _ => by simp [allOK] at h

/-- Splitting a list check into parts. -/
theorem forall_append {ts us : List Task} (h1 : ∀ t ∈ ts, RemBoundT t) (h2 : ∀ t ∈ us, RemBoundT t) :
    ∀ t ∈ ts ++ us, RemBoundT t := by
  intro t ht; rcases List.mem_append.mp ht with h | h
  · exact h1 t h
  · exact h2 t h

end BoydTeam.T7.Rem3
