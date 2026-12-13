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

def rl5 : RawL := ⟨1, -1, [(1, (47, 500)), (2, (83697, 100000)), (3, (7967, 25000)), (4, (609, 25000)), (5, (1959, 20000)), (6, (2777, 100000)), (7, (9627, 100000)), (8, (3433, 100000)), (10, (2429, 100000)), (11, (1413, 50000)), (12, (8921, 100000)), (13, (1033, 25000)), (14, (147, 10000)), (15, (9, 6250)), (17, (771, 50000)), (18, (5299, 100000)), (20, (1527, 50000)), (28, (527, 50000)), (30, (13551, 100000)), (31, (253, 100000)), (42, (4083, 50000)), (43, (117, 100000)), (66, (3959, 100000)), (70, (739, 100000)), (78, (67, 4000)), (80, (7, 50000))], (-37501, 50000), (60703, 50000), (60703, 50000), (-90637, 100000)⟩
#eval IO.println s!"PLAN 5 c0 {plan (cfg0L rl5 (1, 8))}"
#eval IO.println s!"PLAN 5 c1 {plan (cfg1L rl5 R1_49 kap_49_1 (0, 0))}"
#eval IO.println s!"PLAN 5 c2 {plan (cfg2L rl5 (1, 8))}"

end BoydTeam.K45.Plan.K4S49
