import GodelMonodromy.BoydTeam.T2.K3C.Consts2
import GodelMonodromy.BoydTeam.K45.ProgP

namespace BoydTeam.T2.K3P.Plan.S36

open BoydTeam.T6 BoydTeam.T6.Raw BoydTeam.T6.P BoydTeam.T2.K3C

partial def lv (c : Cfg) (f a k : ℕ) : Option (List (ℕ × ℕ)) :=
  if cellOKP c a k then some [(a, k)] else if f = 0 then none else
  match lv c (f - 1) (2 * a) (k + 1), lv c (f - 1) (2 * a + 1) (k + 1) with
  | some l1, some l2 => some (l1 ++ l2)
  | _, _ => none
def plan (c : Cfg) : Option (List (ℕ × ℕ)) := ((List.range (2 ^ 3)).mapM (fun a => lv c 20 a 3)).map List.flatten

def rl8 : RawL := ⟨3, 1, [(1, (190499, 50000)), (2, (1, 3125)), (3, (190503, 50000)), (4, (17663, 50000)), (6, (33, 100000)), (8, (297, 2000)), (10, (67843, 100000)), (12, (8833, 25000)), (14, (3957, 10000)), (18, (38599, 25000)), (22, (729, 12500)), (24, (2971, 20000)), (26, (1, 100000)), (27, (6927, 50000)), (30, (33921, 50000)), (35, (1, 100000)), (36, (1293, 50000)), (42, (3957, 10000)), (45, (439, 2500)), (54, (609, 100000)), (63, (5019, 100000)), (66, (583, 10000))], (-2259, 400), (669181, 100000), (66917, 10000), (-1142691, 100000)⟩
#eval IO.println s!"PLAN 8 c0 {plan (cfg0L rl8 (1, 8))}"
#eval IO.println s!"PLAN 8 c1 {plan (cfg1L rl8 R1_36 kap_36_3 (0, 0))}"
#eval IO.println s!"PLAN 8 c2 {plan (cfg2L rl8 (1, 8))}"

end BoydTeam.T2.K3P.Plan.S36
