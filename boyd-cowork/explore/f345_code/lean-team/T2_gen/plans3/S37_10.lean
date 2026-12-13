import GodelMonodromy.BoydTeam.T2.K3C.Consts2
import GodelMonodromy.BoydTeam.K45.ProgP

namespace BoydTeam.T2.K3P.Plan.S37

open BoydTeam.T6 BoydTeam.T6.Raw BoydTeam.T6.P BoydTeam.T2.K3C

partial def lv (c : Cfg) (f a k : ℕ) : Option (List (ℕ × ℕ)) :=
  if cellOKP c a k then some [(a, k)] else if f = 0 then none else
  match lv c (f - 1) (2 * a) (k + 1), lv c (f - 1) (2 * a + 1) (k + 1) with
  | some l1, some l2 => some (l1 ++ l2)
  | _, _ => none
def plan (c : Cfg) : Option (List (ℕ × ℕ)) := ((List.range (2 ^ 3)).mapM (fun a => lv c 20 a 3)).map List.flatten

def rl10 : RawL := ⟨3, -1, [(1, (31, 100000)), (2, (380449, 100000)), (3, (31, 100000)), (4, (35071, 100000)), (5, (67617, 100000)), (6, (380443, 100000)), (7, (20061, 50000)), (8, (3679, 25000)), (9, (77171, 50000)), (11, (2999, 50000)), (12, (8767, 25000)), (15, (2113, 3125)), (16, (1, 50000)), (21, (321, 800)), (24, (3679, 25000)), (27, (103, 12500)), (33, (5997, 100000)), (36, (1301, 50000)), (38, (1, 100000)), (40, (1, 100000)), (54, (2847, 20000)), (90, (353, 2000)), (126, (939, 20000))], (-35417, 6250), (33491, 5000), (669809, 100000), (-286089, 25000)⟩
#eval IO.println s!"PLAN 10 c0 {plan (cfg0L rl10 (1, 8))}"
#eval IO.println s!"PLAN 10 c1 {plan (cfg1L rl10 R1_37 kap_37_3 (0, 0))}"
#eval IO.println s!"PLAN 10 c2 {plan (cfg2L rl10 (1, 8))}"

end BoydTeam.T2.K3P.Plan.S37
