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

def rl0 : RawL := ⟨1, 1, [(1, (90073, 100000)), (2, (1189, 50000)), (3, (237, 5000)), (4, (2857, 50000)), (5, (129, 6250)), (6, (43661, 100000)), (7, (203, 100000)), (8, (1553, 100000)), (9, (73, 5000)), (10, (11713, 50000)), (12, (2311, 100000)), (14, (15941, 100000)), (15, (3971, 25000)), (18, (107, 12500)), (20, (31, 100000)), (21, (7467, 100000)), (22, (209, 3125)), (24, (841, 100000)), (25, (587, 50000)), (26, (3193, 50000)), (30, (13, 6250)), (33, (3187, 100000)), (34, (29, 1000)), (35, (161, 50000)), (38, (143, 50000)), (39, (387, 50000)), (55, (83, 20000)), (56, (19, 5000))], (-39167, 20000), (27083, 12500), (216663, 100000), (-7797, 4000)⟩
#eval IO.println s!"PLAN 0 c0 {plan (cfg0L rl0 (1, 8))}"
#eval IO.println s!"PLAN 0 c1 {plan (cfg1L rl0 R1_54 kap_54_1 (0, 0))}"
#eval IO.println s!"PLAN 0 c2 {plan (cfg2L rl0 (1, 8))}"

end BoydTeam.K45.Plan.K4S54
