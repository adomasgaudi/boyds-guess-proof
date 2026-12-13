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

def rl4 : RawL := ⟨1, -1, [(1, (133, 2500)), (2, (18087, 20000)), (3, (42247, 100000)), (4, (2369, 50000)), (5, (123, 500)), (6, (237, 5000)), (7, (623, 4000)), (8, (493, 50000)), (10, (2223, 100000)), (11, (3137, 50000)), (12, (81, 10000)), (13, (5507, 100000)), (17, (86, 3125)), (18, (1043, 100000)), (19, (483, 100000)), (20, (19, 100000)), (24, (273, 25000)), (30, (8787, 50000)), (42, (8143, 100000)), (50, (459, 50000)), (56, (219, 100000)), (66, (1743, 50000)), (70, (179, 25000)), (78, (347, 100000))], (-4461, 2500), (201401, 100000), (201399, 100000), (-42221, 25000)⟩
#eval IO.println s!"PLAN 4 c0 {plan (cfg0L rl4 (1, 8))}"
#eval IO.println s!"PLAN 4 c1 {plan (cfg1L rl4 R1_49 kap_49_1 (0, 0))}"
#eval IO.println s!"PLAN 4 c2 {plan (cfg2L rl4 (1, 8))}"

end BoydTeam.K45.Plan.K4S49
