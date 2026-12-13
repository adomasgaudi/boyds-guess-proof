import GodelMonodromy.BoydTeam.K45.Consts
import GodelMonodromy.BoydTeam.K45.ProgP
import GodelMonodromy.BoydTeam.K45.AnnLight

namespace BoydTeam.K45.Plan.K4S56

open BoydTeam.T6 BoydTeam.T6.Raw BoydTeam.T6.P BoydTeam.K45

partial def lv (c : Cfg) (f a k : ℕ) : Option (List (ℕ × ℕ)) :=
  if cellOKP c a k then some [(a, k)] else if f = 0 then none else
  match lv c (f - 1) (2 * a) (k + 1), lv c (f - 1) (2 * a + 1) (k + 1) with
  | some l1, some l2 => some (l1 ++ l2)
  | _, _ => none
def plan (c : Cfg) : Option (List (ℕ × ℕ)) := ((List.range (2 ^ 3)).mapM (fun a => lv c 20 a 3)).map List.flatten

def rl13 : RawL := ⟨3, 1, [(1, (75479, 25000)), (2, (2139, 25000)), (3, (150949, 50000)), (4, (4321, 25000)), (5, (1, 20000)), (6, (8551, 100000)), (8, (9147, 100000)), (9, (3913, 100000)), (10, (72681, 100000)), (12, (4319, 25000)), (14, (49281, 100000)), (16, (7, 100000)), (18, (141913, 100000)), (20, (3, 100000)), (22, (3101, 25000)), (24, (9137, 100000)), (26, (9817, 100000)), (27, (463, 12500)), (30, (72679, 100000)), (35, (1, 50000)), (42, (49287, 100000)), (45, (37289, 100000)), (63, (77, 400)), (66, (2481, 20000)), (77, (1, 25000)), (78, (491, 5000)), (99, (519, 12500))], (-527653, 100000), (30963, 5000), (619241, 100000), (-104657, 10000)⟩
#eval IO.println s!"PLAN 13 c0 {plan (cfg0L rl13 (1, 8))}"
#eval IO.println s!"PLAN 13 c1 {plan (cfg1L rl13 R1_56 kap_56_3 (0, 0))}"
#eval IO.println s!"PLAN 13 c2 {plan (cfg2L rl13 (1, 8))}"

end BoydTeam.K45.Plan.K4S56
