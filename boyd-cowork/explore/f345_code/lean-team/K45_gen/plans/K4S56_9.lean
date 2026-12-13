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

def rl9 : RawL := ⟨2, -1, [(1, (1427, 100000)), (2, (1427, 100000)), (3, (22673, 25000)), (4, (49593, 25000)), (5, (11321, 25000)), (6, (22673, 25000)), (7, (17421, 50000)), (8, (3283, 25000)), (9, (1519, 100000)), (10, (11321, 25000)), (11, (2813, 25000)), (12, (1907, 100000)), (13, (533, 6250)), (14, (17421, 50000)), (16, (1521, 20000)), (18, (1519, 100000)), (22, (2813, 25000)), (24, (321, 20000)), (26, (533, 6250)), (29, (569, 100000)), (32, (61, 6250)), (36, (3229, 50000)), (58, (569, 100000)), (60, (12229, 50000)), (84, (12839, 100000))], (-3881, 1000), (439117, 100000), (439111, 100000), (-15307, 2500)⟩
#eval IO.println s!"PLAN 9 c0 {plan (cfg0L rl9 (1, 8))}"
#eval IO.println s!"PLAN 9 c1 {plan (cfg1L rl9 R1_56 kap_56_2 (0, 0))}"
#eval IO.println s!"PLAN 9 c2 {plan (cfg2L rl9 (1, 8))}"

end BoydTeam.K45.Plan.K4S56
