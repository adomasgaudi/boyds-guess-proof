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

def rl14 : RawL := ⟨3, 1, [(1, (75677, 25000)), (2, (1523, 20000)), (3, (75677, 25000)), (5, (3533, 100000)), (6, (7613, 100000)), (8, (18667, 100000)), (10, (14631, 100000)), (12, (1, 100000)), (14, (199, 1000)), (15, (353, 10000)), (18, (19501, 20000)), (20, (1, 25000)), (22, (1289, 100000)), (24, (18667, 100000)), (26, (849, 100000)), (27, (5867, 25000)), (30, (1463, 10000)), (36, (20129, 100000)), (42, (9949, 50000)), (45, (35701, 100000)), (52, (1, 50000)), (63, (9469, 50000)), (66, (1287, 100000)), (78, (847, 100000)), (99, (123, 50000))], (-40711, 20000), (369231, 100000), (369231, 100000), (-290059, 50000)⟩
#eval IO.println s!"PLAN 14 c0 {plan (cfg0L rl14 (1, 8))}"
#eval IO.println s!"PLAN 14 c1 {plan (cfg1L rl14 R1_49 kap_49_3 (0, 0))}"
#eval IO.println s!"PLAN 14 c2 {plan (cfg2L rl14 (1, 8))}"

end BoydTeam.K45.Plan.K4S49
