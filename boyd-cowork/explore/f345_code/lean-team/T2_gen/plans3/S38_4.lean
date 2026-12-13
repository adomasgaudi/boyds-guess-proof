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

def rl4 : RawL := ⟨2, 1, [(1, (54301, 25000)), (2, (54301, 25000)), (4, (123, 100000)), (8, (717, 5000)), (9, (1211, 20000)), (12, (22493, 25000)), (15, (18907, 100000)), (16, (7953, 100000)), (18, (1211, 20000)), (20, (23527, 50000)), (21, (4283, 50000)), (28, (4391, 12500)), (30, (18907, 100000)), (33, (537, 25000)), (42, (4283, 50000)), (44, (1327, 20000)), (52, (383, 6250)), (66, (537, 25000))], (-381911, 100000), (219961, 50000), (87983, 20000), (-121491, 20000)⟩
#eval IO.println s!"PLAN 4 c0 {plan (cfg0L rl4 (1, 8))}"
#eval IO.println s!"PLAN 4 c1 {plan (cfg1L rl4 R1_38 kap_38_2 (0, 0))}"
#eval IO.println s!"PLAN 4 c2 {plan (cfg2L rl4 (1, 8))}"

end BoydTeam.T2.K3P.Plan.S38
