import GodelMonodromy.BoydTeam.K45.Consts
import GodelMonodromy.BoydTeam.K45.ProgP
import GodelMonodromy.BoydTeam.K45.AnnLight

namespace BoydTeam.K45.Plan.K4S54

open BoydTeam.T6 BoydTeam.T6.Raw BoydTeam.T6.P BoydTeam.K45

partial def lv (c : Cfg) (f a k : ℕ) : Option (List (ℕ × ℕ)) :=
  if cellOKP c a k then some [(a, k)] else if f = 0 then none else
  match lv c (f - 1) (2 * a) (k + 1), lv c (f - 1) (2 * a + 1) (k + 1) with
  | some l1, some l2 => some (l1 ++ l2)
  | _, _ => none
def plan (c : Cfg) : Option (List (ℕ × ℕ)) := ((List.range (2 ^ 3)).mapM (fun a => lv c 20 a 3)).map List.flatten

def rl17 : RawL := ⟨3, -1, [(1, (2917, 50000)), (2, (139519, 50000)), (3, (2919, 50000)), (4, (111, 50000)), (5, (15637, 100000)), (6, (27903, 10000)), (7, (22371, 100000)), (8, (911, 6250)), (9, (100773, 100000)), (10, (117, 3125)), (11, (1243, 25000)), (12, (11, 5000)), (13, (4321, 100000)), (15, (7817, 50000)), (20, (201, 100000)), (21, (22369, 100000)), (24, (7291, 50000)), (27, (313, 20000)), (30, (3743, 100000)), (33, (249, 5000)), (34, (3, 100000)), (36, (9877, 50000)), (39, (27, 625)), (48, (1, 100000)), (54, (12023, 50000)), (60, (99, 50000)), (90, (45737, 100000)), (126, (24311, 100000))], (-57701, 25000), (96221, 25000), (96221, 25000), (-610969, 100000)⟩
#eval IO.println s!"PLAN 17 c0 {plan (cfg0L rl17 (1, 8))}"
#eval IO.println s!"PLAN 17 c1 {plan (cfg1L rl17 R1_54 kap_54_3 (0, 0))}"
#eval IO.println s!"PLAN 17 c2 {plan (cfg2L rl17 (1, 8))}"

end BoydTeam.K45.Plan.K4S54
