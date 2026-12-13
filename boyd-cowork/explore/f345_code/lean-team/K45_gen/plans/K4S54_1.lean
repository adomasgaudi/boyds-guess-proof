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

def rl1 : RawL := ⟨1, 1, [(1, (44143, 50000)), (2, (6503, 100000)), (3, (611, 12500)), (4, (2453, 50000)), (5, (1267, 50000)), (6, (21417, 50000)), (7, (3, 25000)), (8, (243, 25000)), (9, (1119, 100000)), (10, (4841, 20000)), (12, (581, 50000)), (14, (2009, 12500)), (15, (16981, 100000)), (18, (161, 50000)), (20, (209, 50000)), (21, (8131, 100000)), (22, (6291, 100000)), (24, (1293, 100000)), (25, (117, 10000)), (26, (1219, 20000)), (33, (3317, 100000)), (34, (609, 20000)), (35, (201, 20000)), (38, (391, 50000)), (39, (567, 100000)), (46, (101, 50000)), (55, (591, 100000)), (56, (3, 6250)), (57, (127, 25000)), (69, (57, 100000))], (-17797, 10000), (200491, 100000), (200491, 100000), (-8359, 5000)⟩
#eval IO.println s!"PLAN 1 c0 {plan (cfg0L rl1 (1, 8))}"
#eval IO.println s!"PLAN 1 c1 {plan (cfg1L rl1 R1_54 kap_54_1 (0, 0))}"
#eval IO.println s!"PLAN 1 c2 {plan (cfg2L rl1 (1, 8))}"

end BoydTeam.K45.Plan.K4S54
