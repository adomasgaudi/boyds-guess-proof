import BelowCert29Rows

namespace BoydClean.BelowCert
open BoydClean.Below BoydClean.Nine
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 8192

theorem rows_cover29 (u : ℝ) (hl : 1/9 ≤ u) (hupper : u < 1/3) :
    ∃ i, (rows29 i).Admits u := by
  have hl : ((1/9 : ℚ) : ℝ) ≤ u := by push_cast; exact hl
  have hupper : u < ((1/3 : ℚ) : ℝ) := by push_cast; exact hupper
  have hu := hupper.le
  rcases le_or_gt u (((1 / 4) : ℚ) : ℝ) with hmid | hmid
  · have hu := hmid
    rcases le_or_gt u (((2 / 9) : ℚ) : ℝ) with hmid | hmid
    · have hu := hmid
      rcases le_or_gt u (((23 / 125) : ℚ) : ℝ) with hmid | hmid
      · have hu := hmid
        rcases le_or_gt u (((19 / 125) : ℚ) : ℝ) with hmid | hmid
        · have hu := hmid
          rcases le_or_gt u (((27 / 200) : ℚ) : ℝ) with hmid | hmid
          · have hu := hmid
            exact ⟨0, show row29_01.Admits u from ⟨⟨hl, hu⟩, (by intro h; cases h)⟩⟩
          · have hl := hmid.le
            exact ⟨1, show row29_02.Admits u from ⟨⟨hl, hu⟩, (by intro h; cases h)⟩⟩
        · have hl := hmid.le
          rcases le_or_gt u (((21 / 125) : ℚ) : ℝ) with hmid | hmid
          · have hu := hmid
            exact ⟨2, show row29_03.Admits u from ⟨⟨hl, hu⟩, (by intro h; cases h)⟩⟩
          · have hl := hmid.le
            exact ⟨3, show row29_04.Admits u from ⟨⟨hl, hu⟩, (by intro h; cases h)⟩⟩
      · have hl := hmid.le
        rcases le_or_gt u (((51 / 250) : ℚ) : ℝ) with hmid | hmid
        · have hu := hmid
          rcases le_or_gt u (((1919 / 10000) : ℚ) : ℝ) with hmid | hmid
          · have hu := hmid
            exact ⟨4, show row29_05.Admits u from ⟨⟨hl, hu⟩, (by intro h; cases h)⟩⟩
          · have hl := hmid.le
            exact ⟨5, show row29_06.Admits u from ⟨⟨hl, hu⟩, (by intro h; cases h)⟩⟩
        · have hl := hmid.le
          rcases le_or_gt u (((27 / 125) : ℚ) : ℝ) with hmid | hmid
          · have hu := hmid
            exact ⟨6, show row29_07.Admits u from ⟨⟨hl, hu⟩, (by intro h; cases h)⟩⟩
          · have hl := hmid.le
            exact ⟨7, show row29_08.Admits u from ⟨⟨hl, hu⟩, (by intro h; cases h)⟩⟩
    · have hl := hmid.le
      rcases le_or_gt u (((121 / 500) : ℚ) : ℝ) with hmid | hmid
      · have hu := hmid
        rcases le_or_gt u (((29 / 125) : ℚ) : ℝ) with hmid | hmid
        · have hu := hmid
          rcases le_or_gt u (((57 / 250) : ℚ) : ℝ) with hmid | hmid
          · have hu := hmid
            exact ⟨8, show row29_09.Admits u from ⟨⟨hl, hu⟩, (by intro h; cases h)⟩⟩
          · have hl := hmid.le
            exact ⟨9, show row29_10.Admits u from ⟨⟨hl, hu⟩, (by intro h; cases h)⟩⟩
        · have hl := hmid.le
          rcases le_or_gt u (((237 / 1000) : ℚ) : ℝ) with hmid | hmid
          · have hu := hmid
            exact ⟨10, show row29_11.Admits u from ⟨⟨hl, hu⟩, (by intro h; cases h)⟩⟩
          · have hl := hmid.le
            exact ⟨11, show row29_12.Admits u from ⟨⟨hl, hu⟩, (by intro h; cases h)⟩⟩
      · have hl := hmid.le
        rcases le_or_gt u (((99 / 400) : ℚ) : ℝ) with hmid | hmid
        · have hu := hmid
          rcases le_or_gt u (((49 / 200) : ℚ) : ℝ) with hmid | hmid
          · have hu := hmid
            exact ⟨12, show row29_13.Admits u from ⟨⟨hl, hu⟩, (by intro h; cases h)⟩⟩
          · have hl := hmid.le
            exact ⟨13, show row29_14.Admits u from ⟨⟨hl, hu⟩, (by intro h; cases h)⟩⟩
        · have hl := hmid.le
          exact ⟨14, show row29_15.Admits u from ⟨⟨hl, hu⟩, (by intro h; cases h)⟩⟩
  · have hl := hmid.le
    rcases le_or_gt u (((559 / 2000) : ℚ) : ℝ) with hmid | hmid
    · have hu := hmid
      rcases le_or_gt u (((537 / 2000) : ℚ) : ℝ) with hmid | hmid
      · have hu := hmid
        rcases le_or_gt u (((129 / 500) : ℚ) : ℝ) with hmid | hmid
        · have hu := hmid
          rcases le_or_gt u (((253 / 1000) : ℚ) : ℝ) with hmid | hmid
          · have hu := hmid
            exact ⟨15, show row29_16.Admits u from ⟨⟨hl, hu⟩, (by intro h; cases h)⟩⟩
          · have hl := hmid.le
            exact ⟨16, show row29_17.Admits u from ⟨⟨hl, hu⟩, (by intro h; cases h)⟩⟩
        · have hl := hmid.le
          rcases le_or_gt u (((33 / 125) : ℚ) : ℝ) with hmid | hmid
          · have hu := hmid
            exact ⟨17, show row29_18.Admits u from ⟨⟨hl, hu⟩, (by intro h; cases h)⟩⟩
          · have hl := hmid.le
            exact ⟨18, show row29_19.Admits u from ⟨⟨hl, hu⟩, (by intro h; cases h)⟩⟩
      · have hl := hmid.le
        rcases le_or_gt u (((549 / 2000) : ℚ) : ℝ) with hmid | hmid
        · have hu := hmid
          rcases le_or_gt u (((109 / 400) : ℚ) : ℝ) with hmid | hmid
          · have hu := hmid
            exact ⟨19, show row29_20.Admits u from ⟨⟨hl, hu⟩, (by intro h; cases h)⟩⟩
          · have hl := hmid.le
            exact ⟨20, show row29_21.Admits u from ⟨⟨hl, hu⟩, (by intro h; cases h)⟩⟩
        · have hl := hmid.le
          exact ⟨21, show row29_22.Admits u from ⟨⟨hl, hu⟩, (by intro h; cases h)⟩⟩
    · have hl := hmid.le
      rcases le_or_gt u (((38 / 125) : ℚ) : ℝ) with hmid | hmid
      · have hu := hmid
        rcases le_or_gt u (((291 / 1000) : ℚ) : ℝ) with hmid | hmid
        · have hu := hmid
          rcases le_or_gt u (((2 / 7) : ℚ) : ℝ) with hmid | hmid
          · have hu := hmid
            exact ⟨22, show row29_23.Admits u from ⟨⟨hl, hu⟩, (by intro h; cases h)⟩⟩
          · have hl := hmid.le
            exact ⟨23, show row29_24.Admits u from ⟨⟨hl, hu⟩, (by intro h; cases h)⟩⟩
        · have hl := hmid.le
          rcases le_or_gt u (((5 / 17) : ℚ) : ℝ) with hmid | hmid
          · have hu := hmid
            exact ⟨24, show row29_25.Admits u from ⟨⟨hl, hu⟩, (by intro h; cases h)⟩⟩
          · have hl := hmid.le
            exact ⟨25, show row29_26.Admits u from ⟨⟨hl, hu⟩, (by intro h; cases h)⟩⟩
      · have hl := hmid.le
        rcases le_or_gt u (((81 / 250) : ℚ) : ℝ) with hmid | hmid
        · have hu := hmid
          rcases le_or_gt u (((157 / 500) : ℚ) : ℝ) with hmid | hmid
          · have hu := hmid
            exact ⟨26, show row29_27.Admits u from ⟨⟨hl, hu⟩, (by intro h; cases h)⟩⟩
          · have hl := hmid.le
            exact ⟨27, show row29_28.Admits u from ⟨⟨hl, hu⟩, (by intro h; cases h)⟩⟩
        · have hl := hmid.le
          exact ⟨28, show row29_29.Admits u from ⟨⟨hl, hu⟩, fun _ => hupper⟩⟩

end
end BoydClean.BelowCert

#print axioms BoydClean.BelowCert.rows_cover29
