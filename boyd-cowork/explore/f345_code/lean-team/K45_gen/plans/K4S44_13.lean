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

def rl13 : RawL := ⟨3, 1, [(1, (67679, 20000)), (2, (7059, 100000)), (3, (33839, 10000)), (4, (5129, 25000)), (5, (1, 100000)), (6, (7057, 100000)), (8, (8491, 100000)), (9, (613, 12500)), (10, (36531, 50000)), (12, (5129, 25000)), (14, (38837, 100000)), (18, (152691, 100000)), (22, (3453, 50000)), (24, (1699, 20000)), (27, (2893, 25000)), (30, (3653, 5000)), (42, (38843, 100000)), (45, (31127, 100000)), (63, (17109, 100000)), (66, (6901, 100000)), (78, (1, 100000))], (-15741, 3125), (606237, 100000), (303107, 50000), (-506057, 50000)⟩
#eval IO.println s!"PLAN 13 c0 {plan (cfg0L rl13 (1, 8))}"
#eval IO.println s!"PLAN 13 c1 {plan (cfg1L rl13 R1_44 kap_44_3 (0, 0))}"
#eval IO.println s!"PLAN 13 c2 {plan (cfg2L rl13 (1, 8))}"

end BoydTeam.K45.Plan.K4S44
