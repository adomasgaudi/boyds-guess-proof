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

def rl6 : RawL := ⟨2, -1, [(1, (39, 25000)), (2, (39, 25000)), (3, (89843, 100000)), (4, (218813, 100000)), (5, (45293, 100000)), (6, (89843, 100000)), (7, (34637, 100000)), (8, (7681, 50000)), (9, (173, 50000)), (10, (45293, 100000)), (11, (1497, 20000)), (13, (3073, 50000)), (14, (34637, 100000)), (16, (2353, 25000)), (18, (173, 50000)), (22, (1497, 20000)), (26, (3073, 50000)), (36, (7131, 100000)), (60, (19749, 100000)), (84, (9519, 100000))], (-11953, 3125), (27571, 6250), (441129, 100000), (-610807, 100000)⟩
#eval IO.println s!"PLAN 6 c0 {plan (cfg0L rl6 (1, 8))}"
#eval IO.println s!"PLAN 6 c1 {plan (cfg1L rl6 R1_37 kap_37_2 (0, 0))}"
#eval IO.println s!"PLAN 6 c2 {plan (cfg2L rl6 (1, 8))}"

end BoydTeam.T2.K3P.Plan.S37
