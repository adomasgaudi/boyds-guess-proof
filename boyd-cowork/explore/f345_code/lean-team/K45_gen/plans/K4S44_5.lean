import GodelMonodromy.BoydTeam.K45.Consts
import GodelMonodromy.BoydTeam.K45.ProgP
import GodelMonodromy.BoydTeam.K45.AnnLight

namespace BoydTeam.K45.Plan.K4S44

open BoydTeam.T6 BoydTeam.T6.Raw BoydTeam.T6.P BoydTeam.K45

partial def lv (c : Cfg) (f a k : ℕ) : Option (List (ℕ × ℕ)) :=
  if cellOKP c a k then some [(a, k)] else if f = 0 then none else
  match lv c (f - 1) (2 * a) (k + 1), lv c (f - 1) (2 * a + 1) (k + 1) with
  | some l1, some l2 => some (l1 ++ l2)
  | _, _ => none
def plan (c : Cfg) : Option (List (ℕ × ℕ)) := ((List.range (2 ^ 3)).mapM (fun a => lv c 20 a 3)).map List.flatten

def rl5 : RawL := ⟨1, -1, [(1, (4963, 50000)), (2, (4141, 5000)), (3, (32131, 100000)), (4, (2579, 100000)), (5, (617, 6250)), (6, (379, 12500)), (7, (4827, 50000)), (8, (3479, 100000)), (10, (2409, 100000)), (11, (179, 6250)), (12, (4633, 50000)), (13, (4253, 100000)), (14, (317, 25000)), (15, (229, 100000)), (17, (1553, 100000)), (18, (164, 3125)), (20, (717, 20000)), (28, (1193, 100000)), (30, (13251, 100000)), (31, (233, 100000)), (42, (2017, 25000)), (43, (3, 10000)), (52, (3, 100000)), (66, (2007, 50000)), (70, (329, 50000)), (78, (1623, 100000)), (80, (11, 100000))], (-35983, 50000), (11987, 10000), (11987, 10000), (-89389, 100000)⟩
#eval IO.println s!"PLAN 5 c0 {plan (cfg0L rl5 (1, 8))}"
#eval IO.println s!"PLAN 5 c1 {plan (cfg1L rl5 R1_44 kap_44_1 (0, 0))}"
#eval IO.println s!"PLAN 5 c2 {plan (cfg2L rl5 (1, 8))}"

end BoydTeam.K45.Plan.K4S44
