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

def rl10 : RawL := ⟨3, -1, [(1, (1, 3125)), (2, (190499, 50000)), (3, (33, 100000)), (4, (17663, 50000)), (5, (67843, 100000)), (6, (190503, 50000)), (7, (3957, 10000)), (8, (297, 2000)), (9, (38599, 25000)), (11, (729, 12500)), (12, (8833, 25000)), (13, (1, 100000)), (15, (33921, 50000)), (21, (3957, 10000)), (24, (2971, 20000)), (27, (609, 100000)), (33, (583, 10000)), (36, (1293, 50000)), (54, (6927, 50000)), (70, (1, 100000)), (90, (439, 2500)), (126, (5019, 100000))], (-2259, 400), (669181, 100000), (66917, 10000), (-1142691, 100000)⟩
#eval IO.println s!"PLAN 10 c0 {plan (cfg0L rl10 (1, 8))}"
#eval IO.println s!"PLAN 10 c1 {plan (cfg1L rl10 R1_36 kap_36_3 (0, 0))}"
#eval IO.println s!"PLAN 10 c2 {plan (cfg2L rl10 (1, 8))}"

end BoydTeam.T2.K3P.Plan.S36
