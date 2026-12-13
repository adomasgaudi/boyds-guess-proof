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

def rl2 : RawL := ⟨1, 1, [(1, (40159, 50000)), (2, (10547, 100000)), (3, (919, 50000)), (4, (1763, 50000)), (5, (1621, 50000)), (6, (16623, 50000)), (7, (2131, 100000)), (8, (31, 1250)), (9, (919, 20000)), (10, (6309, 50000)), (12, (2087, 25000)), (14, (9913, 100000)), (15, (13957, 100000)), (18, (231, 50000)), (20, (3487, 100000)), (21, (8577, 100000)), (22, (811, 25000)), (24, (21, 20000)), (26, (807, 12500)), (28, (373, 50000)), (30, (93, 20000)), (33, (3559, 100000)), (34, (2009, 100000)), (35, (1803, 100000)), (38, (1203, 100000)), (39, (2179, 100000)), (51, (183, 50000)), (55, (201, 50000)), (57, (91, 12500)), (64, (193, 100000)), (69, (51, 5000))], (-2243, 2500), (65173, 50000), (65173, 50000), (-48083, 50000)⟩
#eval IO.println s!"PLAN 2 c0 {plan (cfg0L rl2 (1, 8))}"
#eval IO.println s!"PLAN 2 c1 {plan (cfg1L rl2 R1_56 kap_56_1 (0, 0))}"
#eval IO.println s!"PLAN 2 c2 {plan (cfg2L rl2 (1, 8))}"

end BoydTeam.K45.Plan.K4S56
