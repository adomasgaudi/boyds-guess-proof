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

def rl11 : RawL := ⟨2, -1, [(1, (83, 1250)), (2, (83, 1250)), (3, (1601, 2500)), (4, (22967, 12500)), (5, (5401, 50000)), (6, (1601, 2500)), (7, (359, 2500)), (9, (1037, 100000)), (10, (5401, 50000)), (11, (1331, 50000)), (12, (287, 20000)), (13, (1591, 50000)), (14, (359, 2500)), (16, (681, 6250)), (18, (1037, 100000)), (20, (3253, 100000)), (22, (1331, 50000)), (24, (893, 6250)), (26, (1591, 50000)), (36, (15657, 100000)), (40, (581, 20000)), (60, (27831, 100000)), (84, (7767, 50000))], (-135437, 100000), (121003, 50000), (60501, 25000), (-297201, 100000)⟩
#eval IO.println s!"PLAN 11 c0 {plan (cfg0L rl11 (1, 8))}"
#eval IO.println s!"PLAN 11 c1 {plan (cfg1L rl11 R1_44 kap_44_2 (0, 0))}"
#eval IO.println s!"PLAN 11 c2 {plan (cfg2L rl11 (1, 8))}"

end BoydTeam.K45.Plan.K4S44
