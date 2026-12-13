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

def rl1 : RawL := ⟨1, 1, [(1, (22447, 25000)), (2, (2711, 50000)), (3, (623, 12500)), (4, (4661, 100000)), (5, (2293, 100000)), (6, (42351, 100000)), (8, (929, 100000)), (9, (579, 50000)), (10, (24227, 100000)), (12, (213, 25000)), (14, (15841, 100000)), (15, (17687, 100000)), (18, (83, 50000)), (20, (23, 50000)), (21, (327, 4000)), (22, (6287, 100000)), (24, (29, 2500)), (25, (1, 100)), (26, (2871, 50000)), (33, (3291, 100000)), (34, (1413, 50000)), (35, (79, 10000)), (38, (43, 10000)), (39, (177, 50000)), (55, (19, 12500)), (56, (29, 25000)), (57, (291, 100000)), (69, (27, 50000))], (-178113, 100000), (40221, 20000), (12569, 6250), (-168491, 100000)⟩
#eval IO.println s!"PLAN 1 c0 {plan (cfg0L rl1 (1, 8))}"
#eval IO.println s!"PLAN 1 c1 {plan (cfg1L rl1 R1_49 kap_49_1 (0, 0))}"
#eval IO.println s!"PLAN 1 c2 {plan (cfg2L rl1 (1, 8))}"

end BoydTeam.K45.Plan.K4S49
