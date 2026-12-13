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

def rl17 : RawL := ⟨3, -1, [(1, (3613, 50000)), (2, (7583, 2500)), (3, (1807, 25000)), (5, (711, 5000)), (6, (7583, 2500)), (7, (619, 3125)), (8, (18927, 100000)), (9, (24349, 25000)), (10, (139, 4000)), (11, (1187, 100000)), (13, (591, 100000)), (15, (14221, 100000)), (20, (1, 50000)), (21, (4951, 25000)), (24, (1893, 10000)), (30, (3473, 100000)), (33, (297, 25000)), (36, (20009, 100000)), (39, (587, 100000)), (52, (1, 20000)), (54, (11873, 50000)), (90, (4457, 12500)), (126, (19049, 100000))], (-101799, 50000), (184633, 50000), (184633, 50000), (-580329, 100000)⟩
#eval IO.println s!"PLAN 17 c0 {plan (cfg0L rl17 (1, 8))}"
#eval IO.println s!"PLAN 17 c1 {plan (cfg1L rl17 R1_49 kap_49_3 (0, 0))}"
#eval IO.println s!"PLAN 17 c2 {plan (cfg2L rl17 (1, 8))}"

end BoydTeam.K45.Plan.K4S49
