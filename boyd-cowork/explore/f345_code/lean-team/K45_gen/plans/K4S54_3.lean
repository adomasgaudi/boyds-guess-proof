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

def rl3 : RawL := ⟨1, -1, [(1, (2327, 100000)), (2, (45179, 50000)), (3, (43449, 100000)), (4, (173, 3125)), (5, (2967, 12500)), (6, (4907, 100000)), (7, (8049, 50000)), (8, (1363, 100000)), (9, (219, 25000)), (10, (1713, 100000)), (11, (6849, 100000)), (12, (131, 6250)), (13, (6259, 100000)), (14, (3, 10000)), (15, (13, 4000)), (17, (2871, 100000)), (18, (299, 20000)), (19, (49, 100000)), (24, (37, 6250)), (30, (8167, 50000)), (42, (7373, 100000)), (50, (203, 20000)), (56, (403, 100000)), (66, (813, 25000)), (70, (1, 3125)), (78, (191, 25000))], (-97989, 50000), (27101, 12500), (108403, 50000), (-194847, 100000)⟩
#eval IO.println s!"PLAN 3 c0 {plan (cfg0L rl3 (1, 8))}"
#eval IO.println s!"PLAN 3 c1 {plan (cfg1L rl3 R1_54 kap_54_1 (0, 0))}"
#eval IO.println s!"PLAN 3 c2 {plan (cfg2L rl3 (1, 8))}"

end BoydTeam.K45.Plan.K4S54
