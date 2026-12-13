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

def rl15 : RawL := ⟨3, -1, [(1, (439, 100000)), (2, (348493, 100000)), (3, (441, 100000)), (4, (25627, 100000)), (5, (34837, 50000)), (6, (174247, 50000)), (7, (43253, 100000)), (8, (12867, 100000)), (9, (146619, 100000)), (10, (1, 50000)), (11, (993, 10000)), (12, (25629, 100000)), (13, (1893, 50000)), (15, (69679, 100000)), (16, (1, 50000)), (21, (21627, 50000)), (24, (6433, 50000)), (33, (9927, 100000)), (36, (327, 100000)), (39, (1893, 50000)), (50, (1, 50000)), (54, (1333, 12500)), (70, (1, 25000)), (90, (6209, 25000)), (126, (11467, 100000))], (-560237, 100000), (131403, 20000), (328501, 50000), (-1122387, 100000)⟩
#eval IO.println s!"PLAN 15 c0 {plan (cfg0L rl15 (1, 8))}"
#eval IO.println s!"PLAN 15 c1 {plan (cfg1L rl15 R1_44 kap_44_3 (0, 0))}"
#eval IO.println s!"PLAN 15 c2 {plan (cfg2L rl15 (1, 8))}"

end BoydTeam.K45.Plan.K4S44
