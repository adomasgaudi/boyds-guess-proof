import GodelMonodromy.BoydTeam.K45.Consts
import GodelMonodromy.BoydTeam.K45.ProgP
import GodelMonodromy.BoydTeam.K45.AnnLight

namespace BoydTeam.K45.Plan.K4S54

open BoydTeam.T6 BoydTeam.T6.Raw BoydTeam.T6.P BoydTeam.K45

partial def lv (c : Cfg) (f a k : ℕ) : Option (List (ℕ × ℕ)) :=
  if cellOKP c a k then some [(a, k)] else if f = 0 then none else
  match lv c (f - 1) (2 * a) (k + 1), lv c (f - 1) (2 * a + 1) (k + 1) with
  | some l1, some l2 => some (l1 ++ l2)
  | _, _ => none
def plan (c : Cfg) : Option (List (ℕ × ℕ)) := ((List.range (2 ^ 3)).mapM (fun a => lv c 20 a 3)).map List.flatten

def rl5 : RawL := ⟨1, -1, [(1, (2241, 25000)), (2, (41659, 50000)), (3, (997, 3125)), (4, (2393, 100000)), (5, (10663, 100000)), (6, (1479, 100000)), (7, (9817, 100000)), (8, (1339, 50000)), (10, (611, 25000)), (11, (2871, 100000)), (12, (8133, 100000)), (13, (4483, 100000)), (14, (199, 12500)), (15, (97, 100000)), (17, (1629, 100000)), (18, (2541, 50000)), (19, (23, 12500)), (20, (2727, 100000)), (28, (457, 50000)), (30, (13921, 100000)), (31, (7, 2000)), (42, (8137, 100000)), (43, (11, 20000)), (66, (823, 20000)), (70, (447, 50000)), (78, (79, 5000))], (-81957, 100000), (12559, 10000), (12559, 10000), (-94031, 100000)⟩
#eval IO.println s!"PLAN 5 c0 {plan (cfg0L rl5 (1, 8))}"
#eval IO.println s!"PLAN 5 c1 {plan (cfg1L rl5 R1_54 kap_54_1 (0, 0))}"
#eval IO.println s!"PLAN 5 c2 {plan (cfg2L rl5 (1, 8))}"

end BoydTeam.K45.Plan.K4S54
