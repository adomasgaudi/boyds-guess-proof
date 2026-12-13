import GodelMonodromy.BoydTeam.K45.Consts
import GodelMonodromy.BoydTeam.K45.ProgP
import GodelMonodromy.BoydTeam.K45.AnnLight

namespace BoydTeam.K45.Plan.K4S56

open BoydTeam.T6 BoydTeam.T6.Raw BoydTeam.T6.P BoydTeam.K45

partial def lv (c : Cfg) (f a k : ℕ) : Option (List (ℕ × ℕ)) :=
  if cellOKP c a k then some [(a, k)] else if f = 0 then none else
  match lv c (f - 1) (2 * a) (k + 1), lv c (f - 1) (2 * a + 1) (k + 1) with
  | some l1, some l2 => some (l1 ++ l2)
  | _, _ => none
def plan (c : Cfg) : Option (List (ℕ × ℕ)) := ((List.range (2 ^ 3)).mapM (fun a => lv c 20 a 3)).map List.flatten

def rl10 : RawL := ⟨2, -1, [(1, (234, 3125)), (2, (234, 3125)), (3, (44829, 50000)), (4, (194889, 100000)), (5, (22577, 50000)), (6, (44829, 50000)), (7, (35643, 100000)), (8, (11639, 100000)), (10, (22577, 50000)), (11, (4781, 50000)), (12, (2513, 100000)), (13, (4801, 50000)), (14, (35643, 100000)), (16, (8219, 100000)), (20, (3, 2000)), (22, (4781, 50000)), (26, (4801, 50000)), (32, (41, 100000)), (36, (2323, 100000)), (60, (27731, 100000)), (84, (15731, 100000)), (100, (27, 6250))], (-356373, 100000), (51259, 12500), (205029, 50000), (-552351, 100000)⟩
#eval IO.println s!"PLAN 10 c0 {plan (cfg0L rl10 (1, 8))}"
#eval IO.println s!"PLAN 10 c1 {plan (cfg1L rl10 R1_56 kap_56_2 (0, 0))}"
#eval IO.println s!"PLAN 10 c2 {plan (cfg2L rl10 (1, 8))}"

end BoydTeam.K45.Plan.K4S56
