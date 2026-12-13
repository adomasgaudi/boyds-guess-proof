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

def rl2 : RawL := ⟨1, 1, [(1, (15831, 20000)), (2, (1983, 20000)), (3, (1683, 50000)), (4, (2467, 100000)), (5, (2843, 100000)), (6, (32269, 100000)), (7, (919, 100000)), (8, (3471, 100000)), (9, (491, 10000)), (10, (4887, 50000)), (12, (2457, 25000)), (14, (2397, 25000)), (15, (3457, 25000)), (18, (123, 100000)), (20, (163, 4000)), (21, (7767, 100000)), (22, (119, 4000)), (26, (933, 20000)), (28, (3, 200)), (30, (317, 50000)), (33, (3727, 100000)), (34, (1927, 100000)), (35, (371, 50000)), (39, (371, 25000)), (44, (3, 10000)), (55, (41, 20000)), (57, (81, 50000)), (65, (57, 25000)), (69, (263, 100000)), (77, (149, 100000))], (-2123, 3125), (117207, 100000), (117207, 100000), (-86979, 100000)⟩
#eval IO.println s!"PLAN 2 c0 {plan (cfg0L rl2 (1, 8))}"
#eval IO.println s!"PLAN 2 c1 {plan (cfg1L rl2 R1_44 kap_44_1 (0, 0))}"
#eval IO.println s!"PLAN 2 c2 {plan (cfg2L rl2 (1, 8))}"

end BoydTeam.K45.Plan.K4S44
