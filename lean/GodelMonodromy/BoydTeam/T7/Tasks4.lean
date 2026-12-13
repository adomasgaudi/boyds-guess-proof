/-
T7 (Lean team, AI-written, 13 Dec 2026, unrefereed).  m = 4 branch-and-bound tasks (k = 4 stages), checked with the
closed-form checker `Rem4CF`.  `RemBoundT4 t` is T3's `RemBound4` for the task's data; `taskOK4_sound`.
-/
import GodelMonodromy.BoydTeam.T7.Rem4CF
import GodelMonodromy.BoydTeam.T7.Region3

namespace BoydTeam.T7.Rem4CF

open BoydTeam.T7 BoydTeam.T7.Rem3 BoydTeam.T7.Region3

/-- `RemBound4` for a task of `Region3.bbTasks` with m = 4. -/
def RemBoundT4 (t : Task) : Prop :=
  BoydTeam.T3.RemBound4 t.sg t.x1 t.x2 (t.lo.getD 0 0) (t.hi.getD 0 0) (t.lo.getD 1 0) (t.hi.getD 1 0)
    (t.lo.getD 2 0) (t.hi.getD 2 0) t.T

/-- Certificate of one m = 4 task. -/
structure TaskCert4 where
  sI : Itv
  kI : Itv
  i1I : Itv
  i2I : Itv
  l3I : Itv
  h3I : Itv
  tree : BTree

def taskOK4 (t : Task) (c : TaskCert4) : Bool :=
  decide (t.m = 4) &&
  check4CF t.sg t.x1 t.x2 c.sI c.kI c.i1I c.i2I c.l3I c.h3I (t.lo.getD 0 0) (t.hi.getD 0 0) (t.lo.getD 1 0)
    (t.hi.getD 1 0) (t.lo.getD 2 0) (t.hi.getD 2 0) t.T c.tree

theorem taskOK4_sound {t : Task} {c : TaskCert4} (h : taskOK4 t c = true) : RemBoundT4 t := by
  unfold taskOK4 at h; rw [Bool.and_eq_true] at h
  exact check4CF_sound h.2

def allOK4 : List Task → List TaskCert4 → Bool
  | [], [] => true
  | t :: ts, c :: cs => taskOK4 t c && allOK4 ts cs
  | _, _ => false

theorem allOK4_sound : ∀ (ts : List Task) (cs : List TaskCert4), allOK4 ts cs = true → ∀ t ∈ ts, RemBoundT4 t
  | [], [], _, t, ht => by simp at ht
  | t0 :: ts, c :: cs, h, t, ht => by
    unfold allOK4 at h; rw [Bool.and_eq_true] at h
    rcases List.mem_cons.mp ht with rfl | ht
    · exact taskOK4_sound h.1
    · exact allOK4_sound ts cs h.2 t ht
  | [], _ :: _, h, _, _ => by simp [allOK4] at h
  | _ :: _, [], h, _, _ => by simp [allOK4] at h

theorem forall_append4 {ts us : List Task} (h1 : ∀ t ∈ ts, RemBoundT4 t) (h2 : ∀ t ∈ us, RemBoundT4 t) :
    ∀ t ∈ ts ++ us, RemBoundT4 t := by
  intro t ht; rcases List.mem_append.mp ht with h | h
  · exact h1 t h
  · exact h2 t h

end BoydTeam.T7.Rem4CF
