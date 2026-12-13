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

def rl10 : RawL := ⟨2, -1, [(1, (241, 3125)), (2, (241, 3125)), (3, (17831, 20000)), (4, (48771, 25000)), (5, (569, 1250)), (6, (17831, 20000)), (7, (717, 2000)), (8, (11913, 100000)), (10, (569, 1250)), (11, (9801, 100000)), (12, (243, 10000)), (13, (9657, 100000)), (14, (717, 2000)), (16, (1661, 20000)), (22, (9801, 100000)), (26, (9657, 100000)), (36, (11, 400)), (60, (5573, 20000)), (84, (7737, 50000))], (-88797, 25000), (51371, 12500), (51369, 12500), (-553897, 100000)⟩
#eval IO.println s!"PLAN 10 c0 {plan (cfg0L rl10 (1, 8))}"
#eval IO.println s!"PLAN 10 c1 {plan (cfg1L rl10 R1_49 kap_49_2 (0, 0))}"
#eval IO.println s!"PLAN 10 c2 {plan (cfg2L rl10 (1, 8))}"

end BoydTeam.K45.Plan.K4S49
