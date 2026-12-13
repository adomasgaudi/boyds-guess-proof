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

def rl8 : RawL := ⟨3, 1, [(1, (380449, 100000)), (2, (31, 100000)), (3, (380443, 100000)), (4, (35071, 100000)), (6, (31, 100000)), (8, (3679, 25000)), (10, (67617, 100000)), (12, (8767, 25000)), (14, (20061, 50000)), (16, (1, 50000)), (18, (77171, 50000)), (19, (1, 100000)), (22, (2999, 50000)), (24, (3679, 25000)), (27, (2847, 20000)), (30, (2113, 3125)), (36, (1301, 50000)), (40, (1, 100000)), (42, (321, 800)), (45, (353, 2000)), (54, (103, 12500)), (63, (939, 20000)), (66, (5997, 100000))], (-35417, 6250), (33491, 5000), (669809, 100000), (-286089, 25000)⟩
#eval IO.println s!"PLAN 8 c0 {plan (cfg0L rl8 (1, 8))}"
#eval IO.println s!"PLAN 8 c1 {plan (cfg1L rl8 R1_37 kap_37_3 (0, 0))}"
#eval IO.println s!"PLAN 8 c2 {plan (cfg2L rl8 (1, 8))}"

end BoydTeam.T2.K3P.Plan.S37
