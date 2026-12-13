import GodelMonodromy.BoydTeam.K45.Consts
import GodelMonodromy.BoydTeam.K45.ProgP
import GodelMonodromy.BoydTeam.K45.AnnLight

namespace BoydTeam.K45.Plan.K4S56

open BoydTeam.T6 BoydTeam.T6.Raw BoydTeam.T6.P BoydTeam.K45

partial def lv (c : Cfg) (f a k : ℕ) : Option (List (ℕ × ℕ)) :=
  if cellOKP c a k then some [(a, k)] else if f = 0 then none else
  match lv c (f - 1) (2 * a) (k + 1), lv c (f - 1) (2 * a + 1) (k + 1) with
  | some l1, some l2 => some (l1 ++ l2)
  | _, _ => none
def plan (c : Cfg) : Option (List (ℕ × ℕ)) := ((List.range (2 ^ 3)).mapM (fun a => lv c 20 a 3)).map List.flatten

def rl1 : RawL := ⟨1, 1, [(1, (88549, 100000)), (2, (6593, 100000)), (3, (2573, 50000)), (4, (1013, 20000)), (5, (2611, 100000)), (6, (43301, 100000)), (7, (39, 20000)), (8, (1037, 100000)), (9, (1193, 100000)), (10, (3021, 12500)), (12, (697, 50000)), (14, (8077, 50000)), (15, (16533, 100000)), (18, (201, 50000)), (20, (93, 20000)), (21, (4057, 50000)), (22, (3139, 50000)), (24, (1353, 100000)), (25, (1239, 100000)), (26, (121, 2000)), (33, (3497, 100000)), (34, (2987, 100000)), (35, (1131, 100000)), (38, (783, 100000)), (39, (83, 12500)), (46, (283, 100000)), (55, (319, 50000)), (56, (3, 6250)), (57, (273, 50000)), (69, (9, 50000))], (-178863, 100000), (50273, 25000), (201091, 100000), (-84003, 50000)⟩
#eval IO.println s!"PLAN 1 c0 {plan (cfg0L rl1 (1, 8))}"
#eval IO.println s!"PLAN 1 c1 {plan (cfg1L rl1 R1_56 kap_56_1 (0, 0))}"
#eval IO.println s!"PLAN 1 c2 {plan (cfg2L rl1 (1, 8))}"

end BoydTeam.K45.Plan.K4S56
