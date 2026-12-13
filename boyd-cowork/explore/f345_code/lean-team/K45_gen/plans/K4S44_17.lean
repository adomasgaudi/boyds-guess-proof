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

def rl17 : RawL := ⟨3, -1, [(1, (11001, 100000)), (2, (156443, 50000)), (3, (11007, 100000)), (5, (7261, 50000)), (6, (9778, 3125)), (7, (1171, 6250)), (8, (20453, 100000)), (9, (97839, 100000)), (10, (1551, 50000)), (13, (1, 100000)), (15, (581, 4000)), (16, (1, 50000)), (21, (9367, 50000)), (24, (10227, 50000)), (30, (3103, 100000)), (33, (3, 100000)), (36, (21267, 100000)), (54, (23173, 100000)), (70, (1, 50000)), (90, (7539, 25000)), (102, (1, 100000)), (126, (16121, 100000))], (-18627, 10000), (180193, 50000), (360381, 100000), (-562747, 100000)⟩
#eval IO.println s!"PLAN 17 c0 {plan (cfg0L rl17 (1, 8))}"
#eval IO.println s!"PLAN 17 c1 {plan (cfg1L rl17 R1_44 kap_44_3 (0, 0))}"
#eval IO.println s!"PLAN 17 c2 {plan (cfg2L rl17 (1, 8))}"

end BoydTeam.K45.Plan.K4S44
