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

def rl0 : RawL := ⟨1, 1, [(1, (91091, 100000)), (2, (263, 10000)), (3, (403, 10000)), (4, (5107, 100000)), (5, (163, 10000)), (6, (42323, 100000)), (8, (199, 25000)), (9, (117, 10000)), (10, (6263, 25000)), (12, (2, 125)), (14, (8279, 50000)), (15, (15449, 100000)), (21, (3649, 50000)), (22, (6699, 100000)), (24, (73, 100000)), (25, (127, 25000)), (26, (5611, 100000)), (30, (3, 100000)), (33, (69, 2000)), (34, (399, 20000)), (39, (191, 20000)), (55, (103, 50000)), (56, (33, 12500))], (-47323, 25000), (211677, 100000), (211677, 100000), (-184031, 100000)⟩
#eval IO.println s!"PLAN 0 c0 {plan (cfg0L rl0 (1, 8))}"
#eval IO.println s!"PLAN 0 c1 {plan (cfg1L rl0 R1_44 kap_44_1 (0, 0))}"
#eval IO.println s!"PLAN 0 c2 {plan (cfg2L rl0 (1, 8))}"

end BoydTeam.K45.Plan.K4S44
