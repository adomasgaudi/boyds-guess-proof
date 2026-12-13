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

def rl2 : RawL := ⟨1, 1, [(1, (79639, 100000)), (2, (4721, 50000)), (3, (1493, 50000)), (4, (621, 25000)), (5, (2717, 100000)), (6, (16053, 50000)), (7, (1419, 100000)), (8, (99, 3125)), (9, (2421, 50000)), (10, (4961, 50000)), (12, (587, 6250)), (14, (627, 6250)), (15, (2797, 20000)), (18, (49, 50000)), (20, (3677, 100000)), (21, (8027, 100000)), (22, (717, 25000)), (26, (987, 20000)), (28, (183, 12500)), (30, (49, 10000)), (33, (1861, 50000)), (34, (901, 50000)), (35, (23, 2500)), (39, (1619, 100000)), (55, (189, 100000)), (57, (13, 4000)), (65, (27, 20000)), (69, (8, 3125)), (77, (151, 100000))], (-72657, 100000), (119791, 100000), (119791, 100000), (-44567, 50000)⟩
#eval IO.println s!"PLAN 2 c0 {plan (cfg0L rl2 (1, 8))}"
#eval IO.println s!"PLAN 2 c1 {plan (cfg1L rl2 R1_49 kap_49_1 (0, 0))}"
#eval IO.println s!"PLAN 2 c2 {plan (cfg2L rl2 (1, 8))}"

end BoydTeam.K45.Plan.K4S49
