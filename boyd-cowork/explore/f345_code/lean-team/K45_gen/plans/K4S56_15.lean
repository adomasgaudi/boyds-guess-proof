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

def rl15 : RawL := ⟨3, -1, [(1, (127, 100000)), (2, (333371, 100000)), (3, (63, 50000)), (4, (23727, 100000)), (5, (34241, 50000)), (6, (2667, 800)), (7, (50991, 100000)), (8, (1763, 12500)), (9, (34073, 25000)), (11, (2143, 20000)), (12, (1483, 6250)), (13, (8439, 100000)), (15, (8561, 12500)), (16, (1, 25000)), (21, (5099, 10000)), (24, (2821, 20000)), (27, (481, 50000)), (30, (3, 100000)), (33, (10711, 100000)), (36, (29, 20000)), (39, (4219, 50000)), (54, (5891, 50000)), (70, (1, 50000)), (87, (1, 100000)), (90, (13787, 50000)), (126, (13493, 100000))], (-576713, 100000), (664207, 100000), (664191, 100000), (-1144001, 100000)⟩
#eval IO.println s!"PLAN 15 c0 {plan (cfg0L rl15 (1, 8))}"
#eval IO.println s!"PLAN 15 c1 {plan (cfg1L rl15 R1_56 kap_56_3 (0, 0))}"
#eval IO.println s!"PLAN 15 c2 {plan (cfg2L rl15 (1, 8))}"

end BoydTeam.K45.Plan.K4S56
