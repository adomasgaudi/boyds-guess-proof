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

def rl3 : RawL := ⟨1, -1, [(1, (37, 2000)), (2, (89861, 100000)), (3, (8523, 20000)), (4, (5347, 100000)), (5, (23859, 100000)), (6, (2249, 50000)), (7, (8137, 50000)), (8, (241, 20000)), (9, (521, 100000)), (10, (101, 6250)), (11, (6973, 100000)), (12, (389, 20000)), (13, (313, 5000)), (15, (221, 100000)), (16, (17, 20000)), (17, (169, 6250)), (18, (129, 10000)), (24, (521, 100000)), (30, (16379, 100000)), (42, (457, 6250)), (50, (429, 50000)), (56, (37, 10000)), (66, (659, 20000)), (70, (37, 100000)), (78, (769, 100000))], (-19563, 10000), (216973, 100000), (216969, 100000), (-9763, 5000)⟩
#eval IO.println s!"PLAN 3 c0 {plan (cfg0L rl3 (1, 8))}"
#eval IO.println s!"PLAN 3 c1 {plan (cfg1L rl3 R1_49 kap_49_1 (0, 0))}"
#eval IO.println s!"PLAN 3 c2 {plan (cfg2L rl3 (1, 8))}"

end BoydTeam.K45.Plan.K4S49
