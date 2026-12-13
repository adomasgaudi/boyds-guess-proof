import GodelMonodromy.BoydTeam.K45.Consts
import GodelMonodromy.BoydTeam.K45.ProgP
import GodelMonodromy.BoydTeam.K45.AnnLight

namespace BoydTeam.K45.Plan.K4S49

open BoydTeam.T6 BoydTeam.T6.Raw BoydTeam.T6.P BoydTeam.K45

partial def lv (c : Cfg) (f a k : ℕ) : Option (List (ℕ × ℕ)) :=
  if cellOKP c a k then some [(a, k)] else if f = 0 then none else
  match lv c (f - 1) (2 * a) (k + 1), lv c (f - 1) (2 * a + 1) (k + 1) with
  | some l1, some l2 => some (l1 ++ l2)
  | _, _ => none
def plan (c : Cfg) : Option (List (ℕ × ℕ)) := ((List.range (2 ^ 3)).mapM (fun a => lv c 20 a 3)).map List.flatten

def rl16 : RawL := ⟨3, -1, [(1, (6471, 100000)), (2, (83799, 25000)), (3, (3239, 50000)), (4, (20007, 100000)), (5, (18191, 25000)), (6, (167597, 50000)), (7, (39323, 100000)), (8, (909, 10000)), (9, (9551, 6250)), (10, (1, 100000)), (11, (1427, 20000)), (12, (2001, 10000)), (15, (72761, 100000)), (16, (1, 100000)), (17, (1, 50000)), (18, (971, 20000)), (21, (1229, 3125)), (24, (9087, 100000)), (33, (7137, 100000)), (39, (3, 50000)), (54, (1311, 12500)), (60, (1, 20000)), (90, (31589, 100000)), (102, (1, 100000)), (126, (17619, 100000))], (-127219, 25000), (607079, 100000), (30353, 5000), (-126823, 12500)⟩
#eval IO.println s!"PLAN 16 c0 {plan (cfg0L rl16 (1, 8))}"
#eval IO.println s!"PLAN 16 c1 {plan (cfg1L rl16 R1_49 kap_49_3 (0, 0))}"
#eval IO.println s!"PLAN 16 c2 {plan (cfg2L rl16 (1, 8))}"

end BoydTeam.K45.Plan.K4S49
