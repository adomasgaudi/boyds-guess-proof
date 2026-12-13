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

def rl14 : RawL := ⟨3, 1, [(1, (156443, 50000)), (2, (11001, 100000)), (3, (9778, 3125)), (5, (1551, 50000)), (6, (11007, 100000)), (8, (20453, 100000)), (10, (7261, 50000)), (14, (1171, 6250)), (15, (3103, 100000)), (16, (1, 50000)), (18, (97839, 100000)), (24, (10227, 50000)), (26, (1, 100000)), (27, (23173, 100000)), (30, (581, 4000)), (35, (1, 50000)), (36, (21267, 100000)), (42, (9367, 50000)), (45, (7539, 25000)), (51, (1, 100000)), (63, (16121, 100000)), (66, (3, 100000))], (-18627, 10000), (180193, 50000), (360381, 100000), (-562747, 100000)⟩
#eval IO.println s!"PLAN 14 c0 {plan (cfg0L rl14 (1, 8))}"
#eval IO.println s!"PLAN 14 c1 {plan (cfg1L rl14 R1_44 kap_44_3 (0, 0))}"
#eval IO.println s!"PLAN 14 c2 {plan (cfg2L rl14 (1, 8))}"

end BoydTeam.K45.Plan.K4S44
