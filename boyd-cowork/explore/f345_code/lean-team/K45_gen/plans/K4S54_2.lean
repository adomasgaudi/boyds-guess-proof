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

def rl2 : RawL := ⟨1, 1, [(1, (80621, 100000)), (2, (10229, 100000)), (3, (21, 1000)), (4, (13, 400)), (5, (3241, 100000)), (6, (41, 125)), (7, (2133, 100000)), (8, (1367, 50000)), (9, (569, 12500)), (10, (729, 6250)), (12, (8757, 100000)), (14, (9801, 100000)), (15, (2829, 20000)), (18, (243, 100000)), (20, (3513, 100000)), (21, (347, 4000)), (22, (367, 12500)), (26, (192, 3125)), (28, (119, 12500)), (30, (551, 100000)), (33, (3533, 100000)), (34, (1913, 100000)), (35, (1569, 100000)), (38, (799, 100000)), (39, (1893, 100000)), (51, (29, 50000)), (55, (37, 10000)), (57, (507, 100000)), (64, (269, 100000)), (69, (717, 100000)), (77, (21, 25000))], (-41961, 50000), (126713, 100000), (126713, 100000), (-11757, 12500)⟩
#eval IO.println s!"PLAN 2 c0 {plan (cfg0L rl2 (1, 8))}"
#eval IO.println s!"PLAN 2 c1 {plan (cfg1L rl2 R1_54 kap_54_1 (0, 0))}"
#eval IO.println s!"PLAN 2 c2 {plan (cfg2L rl2 (1, 8))}"

end BoydTeam.K45.Plan.K4S54
