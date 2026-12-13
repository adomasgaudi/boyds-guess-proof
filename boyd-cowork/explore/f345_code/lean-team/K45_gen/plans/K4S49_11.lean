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

def rl11 : RawL := ⟨2, -1, [(1, (783, 10000)), (2, (783, 10000)), (3, (34727, 50000)), (4, (92797, 50000)), (5, (11027, 100000)), (6, (34727, 50000)), (7, (7029, 50000)), (8, (1743, 100000)), (9, (1873, 100000)), (10, (11027, 100000)), (11, (2447, 100000)), (12, (1543, 100000)), (13, (2317, 50000)), (14, (7029, 50000)), (16, (62, 625)), (18, (1873, 100000)), (20, (3591, 100000)), (22, (2447, 100000)), (24, (3769, 25000)), (26, (2317, 50000)), (36, (3153, 20000)), (40, (1181, 50000)), (60, (28691, 100000)), (84, (3249, 20000)), (104, (23, 100000))], (-149439, 100000), (124907, 50000), (124907, 50000), (-19167, 6250)⟩
#eval IO.println s!"PLAN 11 c0 {plan (cfg0L rl11 (1, 8))}"
#eval IO.println s!"PLAN 11 c1 {plan (cfg1L rl11 R1_49 kap_49_2 (0, 0))}"
#eval IO.println s!"PLAN 11 c2 {plan (cfg2L rl11 (1, 8))}"

end BoydTeam.K45.Plan.K4S49
