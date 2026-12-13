import GodelMonodromy.BoydTeam.T2.K3C.Consts2
import GodelMonodromy.BoydTeam.K45.ProgP

namespace BoydTeam.T2.K3P.Plan.S38

open BoydTeam.T6 BoydTeam.T6.Raw BoydTeam.T6.P BoydTeam.T2.K3C

partial def lv (c : Cfg) (f a k : ℕ) : Option (List (ℕ × ℕ)) :=
  if cellOKP c a k then some [(a, k)] else if f = 0 then none else
  match lv c (f - 1) (2 * a) (k + 1), lv c (f - 1) (2 * a + 1) (k + 1) with
  | some l1, some l2 => some (l1 ++ l2)
  | _, _ => none
def plan (c : Cfg) : Option (List (ℕ × ℕ)) := ((List.range (2 ^ 3)).mapM (fun a => lv c 20 a 3)).map List.flatten

def rl3 : RawL := ⟨1, -1, [(1, (6561, 100000)), (2, (17193, 20000)), (3, (17991, 50000)), (4, (409, 20000)), (5, (10731, 100000)), (6, (697, 100000)), (7, (8049, 100000)), (8, (287, 12500)), (9, (209, 100000)), (10, (203, 12500)), (11, (469, 20000)), (12, (2171, 25000)), (13, (1907, 50000)), (14, (229, 50000)), (15, (23, 100000)), (17, (37, 6250)), (18, (1269, 25000)), (20, (2287, 100000)), (30, (12513, 100000)), (42, (1489, 20000)), (66, (3607, 100000)), (70, (389, 100000)), (78, (48, 3125))], (-84487, 100000), (32137, 25000), (32137, 25000), (-94417, 100000)⟩
#eval IO.println s!"PLAN 3 c0 {plan (cfg0L rl3 (1, 8))}"
#eval IO.println s!"PLAN 3 c1 {plan (cfg1L rl3 R1_38 kap_38_1 (0, 0))}"
#eval IO.println s!"PLAN 3 c2 {plan (cfg2L rl3 (1, 8))}"

end BoydTeam.T2.K3P.Plan.S38
