import GodelMonodromy.BoydClean.Appendix.ParamBox
import GodelMonodromy.BoydClean.Appendix.ProgramIdentities
import GodelMonodromy.BoydClean.Rows.CertRow.Accept
import GodelMonodromy.BoydClean.Appendix.TrustedInputs

namespace BoydClean

noncomputable section

theorem maxBound_realBound (B : ℕ → ℤ → ℚ) :
    maxBound (toRealTable B) = fun n => ((BoydTeam.T10.bmaxQ B n : ℚ) : ℝ) := by
  funext n
  simp [maxBound, toRealTable, BoydTeam.T10.bmaxQ]

theorem accMS_iff_indexAccepted {m : ℕ} (hm : m ≤ 5) (sg : ℤ) (hsg : sg = 1 ∨ sg = -1)
    (sh x1 x2 : ℚ)
    (B : ℕ → ℤ → ℚ) :
    BoydTeam.T10.AccMS m sg sh x1 x2 B ↔ IndexAccepted m sg sh x1 x2 (toRealTable B) := by
  have hT : (((m : ℚ) - B m sg - 2 * m * sh : ℚ) : ℝ) =
      (m : ℝ) - toRealTable B m sg - 2 * m * (sh : ℝ) := by
    simp [toRealTable]
  have hlo : (fun n => (((-B n 1 : ℚ)) : ℝ)) = fun n => -toRealTable B n 1 := by
    funext n
    simp [toRealTable]
  have hpos : (0 < (m : ℚ) - B m sg - 2 * m * sh) ↔
      0 < (m : ℝ) - toRealTable B m sg - 2 * m * (sh : ℝ) := by
    rw [← hT]
    exact Rat.cast_pos.symm
  have htwo : (x2 / 2 * BoydTeam.T10.bmaxQ B 1 ^ 2 < (m : ℚ) - B m sg - 2 * m * sh) ↔
      (x2 : ℝ) / 2 * maxBound (toRealTable B) 1 ^ 2 <
        (m : ℝ) - toRealTable B m sg - 2 * m * (sh : ℝ) := by
    rw [← hT, maxBound_realBound, ← Rat.cast_lt (K := ℝ)]
    push_cast
    rfl
  have hcrude : BoydTeam.T3.qrem (fun n => ((BoydTeam.T10.bmaxQ B n : ℚ) : ℝ)) m <
        (((m : ℚ) - B m sg - 2 * m * sh : ℚ) : ℝ) ↔
      crudeRemainder (maxBound (toRealTable B)) m <
        (m : ℝ) - toRealTable B m sg - 2 * m * (sh : ℝ) := by
    rw [hT, crudeRemainder_eq_qrem, maxBound_realBound]
  have hbox : (m = 3 ∧ BoydTeam.T7.Rem3.RemBound3 sg x1 x2 (-B 1 1) (B 1 (-1)) (-B 2 1)
        (B 2 (-1)) ((m : ℚ) - B m sg - 2 * m * sh)) ∨
      (m = 4 ∧ BoydTeam.T3.RemBound4 sg x1 x2 (-B 1 1) (B 1 (-1)) (-B 2 1) (B 2 (-1))
        (-B 3 1) (B 3 (-1)) ((m : ℚ) - B m sg - 2 * m * sh)) ∨
      (m = 5 ∧ BoydTeam.T3.RemBound5 sg x1 x2 (-B 1 1) (B 1 (-1)) (-B 2 1) (B 2 (-1))
        (-B 3 1) (B 3 (-1)) (-B 4 1) (B 4 (-1)) ((m : ℚ) - B m sg - 2 * m * sh)) ↔
      3 ≤ m ∧ ParamBoxBound m sg x1 x2 (fun n => -toRealTable B n 1) (fun n => toRealTable B n (-1))
        ((m : ℝ) - toRealTable B m sg - 2 * m * (sh : ℝ)) := by
    rw [← hT, ← hlo]
    constructor
    · rintro (⟨rfl, h⟩ | ⟨rfl, h⟩ | ⟨rfl, h⟩)
      · exact ⟨le_rfl, (paramBoxBound_iff_remBound3 sg x1 x2 (fun n => -B n 1)
          (fun n => B n (-1)) _).mp h⟩
      · exact ⟨by norm_num, (paramBoxBound_iff_remBound4 sg x1 x2 (fun n => -B n 1)
          (fun n => B n (-1)) _).mp h⟩
      · exact ⟨by norm_num, (paramBoxBound_iff_remBound5 sg x1 x2 (fun n => -B n 1)
          (fun n => B n (-1)) _).mp h⟩
    · rintro ⟨h3, h⟩
      obtain rfl | rfl | rfl : m = 3 ∨ m = 4 ∨ m = 5 := by omega
      · exact Or.inl ⟨rfl, (paramBoxBound_iff_remBound3 sg x1 x2 (fun n => -B n 1)
          (fun n => B n (-1)) _).mpr h⟩
      · exact Or.inr (Or.inl ⟨rfl, (paramBoxBound_iff_remBound4 sg x1 x2 (fun n => -B n 1)
          (fun n => B n (-1)) _).mpr h⟩)
      · exact Or.inr (Or.inr ⟨rfl, (paramBoxBound_iff_remBound5 sg x1 x2 (fun n => -B n 1)
          (fun n => B n (-1)) _).mpr h⟩)
  have h23 : (m = 2 ∧ sg = 1 ∧ 0 < (m : ℚ) - B m sg - 2 * m * sh) ∨
      (m = 2 ∧ sg = -1 ∧ x2 / 2 * BoydTeam.T10.bmaxQ B 1 ^ 2 < (m : ℚ) - B m sg - 2 * m * sh) ↔
      (m = 2 ∧ if sg = 1 then 0 < (m : ℝ) - toRealTable B m sg - 2 * m * (sh : ℝ)
        else (x2 : ℝ) / 2 * maxBound (toRealTable B) 1 ^ 2 <
          (m : ℝ) - toRealTable B m sg - 2 * m * (sh : ℝ)) := by
    rcases hsg with rfl | rfl
    · constructor
      · rintro (⟨h2, -, h⟩ | ⟨-, h, -⟩)
        · exact ⟨h2, by rw [if_pos rfl]; exact hpos.mp h⟩
        · norm_num at h
      · rintro ⟨h2, h⟩
        rw [if_pos rfl] at h
        exact Or.inl ⟨h2, rfl, hpos.mpr h⟩
    · constructor
      · rintro (⟨-, h, -⟩ | ⟨h2, -, h⟩)
        · norm_num at h
        · exact ⟨h2, by rw [if_neg (by norm_num)]; exact htwo.mp h⟩
      · rintro ⟨h2, h⟩
        rw [if_neg (by norm_num)] at h
        exact Or.inr ⟨h2, rfl, htwo.mpr h⟩
  unfold BoydTeam.T10.AccMS IndexAccepted
  rw [← hbox]
  refine or_congr (and_congr_right fun _ => hpos) ?_
  rw [← or_assoc, h23]
  exact or_congr Iff.rfl (or_congr (and_congr_right fun _ => hcrude) Iff.rfl)

theorem leafAccept_iff_cellAccepted {k : ℕ} (hk : k ≤ 5) (sh x1 x2 : ℚ) (B : ℕ → ℤ → ℚ) :
    BoydTeam.T10.LeafAccept k sh x1 x2 B ↔ CellAccepted k sh x1 x2 (toRealTable B) := by
  unfold BoydTeam.T10.LeafAccept CellAccepted
  refine or_congr ⟨fun h => by exact_mod_cast h, fun h => by exact_mod_cast h⟩
    (forall_congr' fun m => imp_congr_right fun _ => imp_congr_right fun hmk =>
      forall_congr' fun sg => imp_congr_right fun hsg =>
        accMS_iff_indexAccepted (by omega) sg hsg ..)

theorem StageGroup.cellBound_eq_progBQ (G : StageGroup) (sp : BoydTeam.T2.StageSpec)
    (c : BoydTeam.T2.CellQ) : G.cellBound sp c = BoydTeam.T10.progBQ G.k G.specs G.certs sp c := by
  funext n sg
  exact tableBound_eq_cellBQstd _ _ _ _ _

end

end BoydClean
