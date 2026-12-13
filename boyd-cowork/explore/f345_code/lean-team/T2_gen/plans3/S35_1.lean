import GodelMonodromy.BoydTeam.T2.K3C.Consts2
import GodelMonodromy.BoydTeam.K45.ProgP

namespace BoydTeam.T2.K3P.Plan.S35

open BoydTeam.T6 BoydTeam.T6.Raw BoydTeam.T6.P BoydTeam.T2.K3C

partial def lv (c : Cfg) (f a k : ℕ) : Option (List (ℕ × ℕ)) :=
  if cellOKP c a k then some [(a, k)] else if f = 0 then none else
  match lv c (f - 1) (2 * a) (k + 1), lv c (f - 1) (2 * a + 1) (k + 1) with
  | some l1, some l2 => some (l1 ++ l2)
  | _, _ => none
def plan (c : Cfg) : Option (List (ℕ × ℕ)) := ((List.range (2 ^ 3)).mapM (fun a => lv c 20 a 3)).map List.flatten

def rl1 : RawL := ⟨1, 1, [(1, (3401, 4000)), (2, (1589, 25000)), (3, (603, 50000)), (4, (479, 25000)), (5, (19, 1250)), (6, (1849, 5000)), (8, (661, 25000)), (9, (249, 5000)), (10, (5093, 50000)), (12, (591, 6250)), (14, (7307, 100000)), (15, (2897, 25000)), (18, (233, 100000)), (20, (2751, 100000)), (21, (7227, 100000)), (22, (1, 50)), (26, (349, 10000)), (30, (107, 100000)), (33, (3473, 100000)), (34, (379, 100000)), (35, (53, 12500)), (39, (197, 12500)), (44, (3, 6250)), (55, (139, 100000)), (77, (27, 50000))], (-9817, 12500), (62517, 50000), (62517, 50000), (-911, 1000)⟩
#eval IO.println s!"PLAN 1 c0 {plan (cfg0L rl1 (1, 8))}"
#eval IO.println s!"PLAN 1 c1 {plan (cfg1L rl1 R1_35 kap_35_1 (0, 0))}"
#eval IO.println s!"PLAN 1 c2 {plan (cfg2L rl1 (1, 8))}"

end BoydTeam.T2.K3P.Plan.S35
