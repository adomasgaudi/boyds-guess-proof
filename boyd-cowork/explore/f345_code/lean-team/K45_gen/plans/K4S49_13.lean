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

def rl13 : RawL := ⟨3, 1, [(1, (82783, 25000)), (2, (1253, 20000)), (3, (331139, 100000)), (4, (19353, 100000)), (6, (313, 5000)), (8, (8603, 100000)), (9, (4873, 100000)), (10, (18257, 25000)), (12, (387, 2000)), (14, (20191, 50000)), (15, (1, 100000)), (16, (1, 100000)), (18, (76353, 50000)), (20, (1, 50000)), (22, (7661, 100000)), (24, (1721, 20000)), (26, (3, 100000)), (27, (1953, 20000)), (30, (7303, 10000)), (35, (1, 50000)), (42, (40379, 100000)), (45, (8139, 25000)), (63, (859, 5000)), (65, (1, 50000)), (66, (7659, 100000)), (99, (909, 100000))], (-63689, 12500), (121519, 20000), (607581, 100000), (-1016017, 100000)⟩
#eval IO.println s!"PLAN 13 c0 {plan (cfg0L rl13 (1, 8))}"
#eval IO.println s!"PLAN 13 c1 {plan (cfg1L rl13 R1_49 kap_49_3 (0, 0))}"
#eval IO.println s!"PLAN 13 c2 {plan (cfg2L rl13 (1, 8))}"

end BoydTeam.K45.Plan.K4S49
