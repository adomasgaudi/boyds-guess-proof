import GodelMonodromy.BoydTeam.T6.Side
import GodelMonodromy.BoydTeam.T2.K3C.Consts2

/-!
# T2: side conditions `SideOK` for the k = 3 certificates (AI-only, unrefereed, 13 Dec 2026)

Same proofs as T6's `Side.side_31_1` (T6's lemmas `expR1`, `r2_le`, `log_le_LamQ`, `kapB`), for the pairs
`(d0, n)` of the k = 3 stages, including `n = 3`. -/

namespace BoydTeam.T2.K3C

open BoydTeam.T6 BoydTeam.T6.Raw

theorem side_35_1 : SideOK L0R 35 1 R1_35 kap_35_1 where
  hd0 := by norm_num
  hR1 := expR1 35 (by norm_num) R1_35 (by decide) (by
    unfold L0R R1_35; simp only [Finset.sum_range_succ, Finset.sum_range_zero, Nat.factorial]; norm_num)
  hr2L := r2_le
  hLam := log_le_LamQ
  hkap := kapB _ (by unfold L0R; norm_num) (by unfold L0R; norm_num) kap_35_1 (by unfold L0R kap_35_1; norm_num)
  hk1 := by decide
  hkd := by decide

theorem side_35_2 : SideOK L0R 35 2 R1_35 kap_35_2 where
  hd0 := by norm_num
  hR1 := expR1 35 (by norm_num) R1_35 (by decide) (by
    unfold L0R R1_35; simp only [Finset.sum_range_succ, Finset.sum_range_zero, Nat.factorial]; norm_num)
  hr2L := r2_le
  hLam := log_le_LamQ
  hkap := kapB _ (by unfold L0R; norm_num) (by unfold L0R; norm_num) kap_35_2 (by unfold L0R kap_35_2; norm_num)
  hk1 := by decide
  hkd := by decide

theorem side_35_3 : SideOK L0R 35 3 R1_35 kap_35_3 where
  hd0 := by norm_num
  hR1 := expR1 35 (by norm_num) R1_35 (by decide) (by
    unfold L0R R1_35; simp only [Finset.sum_range_succ, Finset.sum_range_zero, Nat.factorial]; norm_num)
  hr2L := r2_le
  hLam := log_le_LamQ
  hkap := kapB _ (by unfold L0R; norm_num) (by unfold L0R; norm_num) kap_35_3 (by unfold L0R kap_35_3; norm_num)
  hk1 := by decide
  hkd := by decide

theorem side_36_1 : SideOK L0R 36 1 R1_36 kap_36_1 where
  hd0 := by norm_num
  hR1 := expR1 36 (by norm_num) R1_36 (by decide) (by
    unfold L0R R1_36; simp only [Finset.sum_range_succ, Finset.sum_range_zero, Nat.factorial]; norm_num)
  hr2L := r2_le
  hLam := log_le_LamQ
  hkap := kapB _ (by unfold L0R; norm_num) (by unfold L0R; norm_num) kap_36_1 (by unfold L0R kap_36_1; norm_num)
  hk1 := by decide
  hkd := by decide

theorem side_36_2 : SideOK L0R 36 2 R1_36 kap_36_2 where
  hd0 := by norm_num
  hR1 := expR1 36 (by norm_num) R1_36 (by decide) (by
    unfold L0R R1_36; simp only [Finset.sum_range_succ, Finset.sum_range_zero, Nat.factorial]; norm_num)
  hr2L := r2_le
  hLam := log_le_LamQ
  hkap := kapB _ (by unfold L0R; norm_num) (by unfold L0R; norm_num) kap_36_2 (by unfold L0R kap_36_2; norm_num)
  hk1 := by decide
  hkd := by decide

theorem side_36_3 : SideOK L0R 36 3 R1_36 kap_36_3 where
  hd0 := by norm_num
  hR1 := expR1 36 (by norm_num) R1_36 (by decide) (by
    unfold L0R R1_36; simp only [Finset.sum_range_succ, Finset.sum_range_zero, Nat.factorial]; norm_num)
  hr2L := r2_le
  hLam := log_le_LamQ
  hkap := kapB _ (by unfold L0R; norm_num) (by unfold L0R; norm_num) kap_36_3 (by unfold L0R kap_36_3; norm_num)
  hk1 := by decide
  hkd := by decide

theorem side_37_1 : SideOK L0R 37 1 R1_37 kap_37_1 where
  hd0 := by norm_num
  hR1 := expR1 37 (by norm_num) R1_37 (by decide) (by
    unfold L0R R1_37; simp only [Finset.sum_range_succ, Finset.sum_range_zero, Nat.factorial]; norm_num)
  hr2L := r2_le
  hLam := log_le_LamQ
  hkap := kapB _ (by unfold L0R; norm_num) (by unfold L0R; norm_num) kap_37_1 (by unfold L0R kap_37_1; norm_num)
  hk1 := by decide
  hkd := by decide

theorem side_37_2 : SideOK L0R 37 2 R1_37 kap_37_2 where
  hd0 := by norm_num
  hR1 := expR1 37 (by norm_num) R1_37 (by decide) (by
    unfold L0R R1_37; simp only [Finset.sum_range_succ, Finset.sum_range_zero, Nat.factorial]; norm_num)
  hr2L := r2_le
  hLam := log_le_LamQ
  hkap := kapB _ (by unfold L0R; norm_num) (by unfold L0R; norm_num) kap_37_2 (by unfold L0R kap_37_2; norm_num)
  hk1 := by decide
  hkd := by decide

theorem side_37_3 : SideOK L0R 37 3 R1_37 kap_37_3 where
  hd0 := by norm_num
  hR1 := expR1 37 (by norm_num) R1_37 (by decide) (by
    unfold L0R R1_37; simp only [Finset.sum_range_succ, Finset.sum_range_zero, Nat.factorial]; norm_num)
  hr2L := r2_le
  hLam := log_le_LamQ
  hkap := kapB _ (by unfold L0R; norm_num) (by unfold L0R; norm_num) kap_37_3 (by unfold L0R kap_37_3; norm_num)
  hk1 := by decide
  hkd := by decide

theorem side_38_1 : SideOK L0R 38 1 R1_38 kap_38_1 where
  hd0 := by norm_num
  hR1 := expR1 38 (by norm_num) R1_38 (by decide) (by
    unfold L0R R1_38; simp only [Finset.sum_range_succ, Finset.sum_range_zero, Nat.factorial]; norm_num)
  hr2L := r2_le
  hLam := log_le_LamQ
  hkap := kapB _ (by unfold L0R; norm_num) (by unfold L0R; norm_num) kap_38_1 (by unfold L0R kap_38_1; norm_num)
  hk1 := by decide
  hkd := by decide

theorem side_38_2 : SideOK L0R 38 2 R1_38 kap_38_2 where
  hd0 := by norm_num
  hR1 := expR1 38 (by norm_num) R1_38 (by decide) (by
    unfold L0R R1_38; simp only [Finset.sum_range_succ, Finset.sum_range_zero, Nat.factorial]; norm_num)
  hr2L := r2_le
  hLam := log_le_LamQ
  hkap := kapB _ (by unfold L0R; norm_num) (by unfold L0R; norm_num) kap_38_2 (by unfold L0R kap_38_2; norm_num)
  hk1 := by decide
  hkd := by decide

theorem side_38_3 : SideOK L0R 38 3 R1_38 kap_38_3 where
  hd0 := by norm_num
  hR1 := expR1 38 (by norm_num) R1_38 (by decide) (by
    unfold L0R R1_38; simp only [Finset.sum_range_succ, Finset.sum_range_zero, Nat.factorial]; norm_num)
  hr2L := r2_le
  hLam := log_le_LamQ
  hkap := kapB _ (by unfold L0R; norm_num) (by unfold L0R; norm_num) kap_38_3 (by unfold L0R kap_38_3; norm_num)
  hk1 := by decide
  hkd := by decide

theorem side_39_1 : SideOK L0R 39 1 R1_39 kap_39_1 where
  hd0 := by norm_num
  hR1 := expR1 39 (by norm_num) R1_39 (by decide) (by
    unfold L0R R1_39; simp only [Finset.sum_range_succ, Finset.sum_range_zero, Nat.factorial]; norm_num)
  hr2L := r2_le
  hLam := log_le_LamQ
  hkap := kapB _ (by unfold L0R; norm_num) (by unfold L0R; norm_num) kap_39_1 (by unfold L0R kap_39_1; norm_num)
  hk1 := by decide
  hkd := by decide

theorem side_39_2 : SideOK L0R 39 2 R1_39 kap_39_2 where
  hd0 := by norm_num
  hR1 := expR1 39 (by norm_num) R1_39 (by decide) (by
    unfold L0R R1_39; simp only [Finset.sum_range_succ, Finset.sum_range_zero, Nat.factorial]; norm_num)
  hr2L := r2_le
  hLam := log_le_LamQ
  hkap := kapB _ (by unfold L0R; norm_num) (by unfold L0R; norm_num) kap_39_2 (by unfold L0R kap_39_2; norm_num)
  hk1 := by decide
  hkd := by decide

theorem side_39_3 : SideOK L0R 39 3 R1_39 kap_39_3 where
  hd0 := by norm_num
  hR1 := expR1 39 (by norm_num) R1_39 (by decide) (by
    unfold L0R R1_39; simp only [Finset.sum_range_succ, Finset.sum_range_zero, Nat.factorial]; norm_num)
  hr2L := r2_le
  hLam := log_le_LamQ
  hkap := kapB _ (by unfold L0R; norm_num) (by unfold L0R; norm_num) kap_39_3 (by unfold L0R kap_39_3; norm_num)
  hk1 := by decide
  hkd := by decide

theorem side_40_1 : SideOK L0R 40 1 R1_40 kap_40_1 where
  hd0 := by norm_num
  hR1 := expR1 40 (by norm_num) R1_40 (by decide) (by
    unfold L0R R1_40; simp only [Finset.sum_range_succ, Finset.sum_range_zero, Nat.factorial]; norm_num)
  hr2L := r2_le
  hLam := log_le_LamQ
  hkap := kapB _ (by unfold L0R; norm_num) (by unfold L0R; norm_num) kap_40_1 (by unfold L0R kap_40_1; norm_num)
  hk1 := by decide
  hkd := by decide

theorem side_40_2 : SideOK L0R 40 2 R1_40 kap_40_2 where
  hd0 := by norm_num
  hR1 := expR1 40 (by norm_num) R1_40 (by decide) (by
    unfold L0R R1_40; simp only [Finset.sum_range_succ, Finset.sum_range_zero, Nat.factorial]; norm_num)
  hr2L := r2_le
  hLam := log_le_LamQ
  hkap := kapB _ (by unfold L0R; norm_num) (by unfold L0R; norm_num) kap_40_2 (by unfold L0R kap_40_2; norm_num)
  hk1 := by decide
  hkd := by decide

theorem side_40_3 : SideOK L0R 40 3 R1_40 kap_40_3 where
  hd0 := by norm_num
  hR1 := expR1 40 (by norm_num) R1_40 (by decide) (by
    unfold L0R R1_40; simp only [Finset.sum_range_succ, Finset.sum_range_zero, Nat.factorial]; norm_num)
  hr2L := r2_le
  hLam := log_le_LamQ
  hkap := kapB _ (by unfold L0R; norm_num) (by unfold L0R; norm_num) kap_40_3 (by unfold L0R kap_40_3; norm_num)
  hk1 := by decide
  hkd := by decide

theorem side_41_1 : SideOK L0R 41 1 R1_41 kap_41_1 where
  hd0 := by norm_num
  hR1 := expR1 41 (by norm_num) R1_41 (by decide) (by
    unfold L0R R1_41; simp only [Finset.sum_range_succ, Finset.sum_range_zero, Nat.factorial]; norm_num)
  hr2L := r2_le
  hLam := log_le_LamQ
  hkap := kapB _ (by unfold L0R; norm_num) (by unfold L0R; norm_num) kap_41_1 (by unfold L0R kap_41_1; norm_num)
  hk1 := by decide
  hkd := by decide

theorem side_41_2 : SideOK L0R 41 2 R1_41 kap_41_2 where
  hd0 := by norm_num
  hR1 := expR1 41 (by norm_num) R1_41 (by decide) (by
    unfold L0R R1_41; simp only [Finset.sum_range_succ, Finset.sum_range_zero, Nat.factorial]; norm_num)
  hr2L := r2_le
  hLam := log_le_LamQ
  hkap := kapB _ (by unfold L0R; norm_num) (by unfold L0R; norm_num) kap_41_2 (by unfold L0R kap_41_2; norm_num)
  hk1 := by decide
  hkd := by decide

theorem side_41_3 : SideOK L0R 41 3 R1_41 kap_41_3 where
  hd0 := by norm_num
  hR1 := expR1 41 (by norm_num) R1_41 (by decide) (by
    unfold L0R R1_41; simp only [Finset.sum_range_succ, Finset.sum_range_zero, Nat.factorial]; norm_num)
  hr2L := r2_le
  hLam := log_le_LamQ
  hkap := kapB _ (by unfold L0R; norm_num) (by unfold L0R; norm_num) kap_41_3 (by unfold L0R kap_41_3; norm_num)
  hk1 := by decide
  hkd := by decide

end BoydTeam.T2.K3C
