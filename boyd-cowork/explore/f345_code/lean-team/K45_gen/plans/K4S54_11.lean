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

def rl11 : RawL := ⟨2, -1, [(1, (887, 10000)), (2, (887, 10000)), (3, (73071, 100000)), (4, (184923, 100000)), (5, (5621, 50000)), (6, (73071, 100000)), (7, (6787, 50000)), (8, (967, 50000)), (9, (289, 10000)), (10, (5621, 50000)), (11, (291, 10000)), (12, (1053, 100000)), (13, (164, 3125)), (14, (6787, 50000)), (16, (9211, 100000)), (18, (289, 10000)), (20, (1421, 50000)), (22, (291, 10000)), (24, (771, 5000)), (26, (164, 3125)), (31, (19, 25000)), (36, (3807, 25000)), (40, (221, 25000)), (60, (7117, 25000)), (62, (19, 25000)), (84, (8153, 50000)), (88, (9, 2500))], (-9761, 6250), (63303, 25000), (63303, 25000), (-1937, 625)⟩
#eval IO.println s!"PLAN 11 c0 {plan (cfg0L rl11 (1, 8))}"
#eval IO.println s!"PLAN 11 c1 {plan (cfg1L rl11 R1_54 kap_54_2 (0, 0))}"
#eval IO.println s!"PLAN 11 c2 {plan (cfg2L rl11 (1, 8))}"

end BoydTeam.K45.Plan.K4S54
