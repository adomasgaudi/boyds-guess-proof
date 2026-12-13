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

def rl10 : RawL := ⟨2, -1, [(1, (48, 625)), (2, (48, 625)), (3, (17853, 20000)), (4, (195069, 100000)), (5, (11319, 25000)), (6, (17853, 20000)), (7, (36039, 100000)), (8, (11849, 100000)), (10, (11319, 25000)), (11, (9661, 100000)), (12, (233, 10000)), (13, (479, 5000)), (14, (36039, 100000)), (16, (8329, 100000)), (22, (9661, 100000)), (26, (479, 5000)), (36, (2587, 100000)), (60, (139, 500)), (84, (15329, 100000)), (100, (107, 100000))], (-178203, 50000), (102649, 25000), (205293, 50000), (-110657, 20000)⟩
#eval IO.println s!"PLAN 10 c0 {plan (cfg0L rl10 (1, 8))}"
#eval IO.println s!"PLAN 10 c1 {plan (cfg1L rl10 R1_54 kap_54_2 (0, 0))}"
#eval IO.println s!"PLAN 10 c2 {plan (cfg2L rl10 (1, 8))}"

end BoydTeam.K45.Plan.K4S54
