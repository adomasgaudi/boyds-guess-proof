import GodelMonodromy.BoydClean.Schur.Toeplitz
import GodelMonodromy.BoydClean.Schur.Shift

namespace BoydClean.Explore

open PowerSeries BoydClean

noncomputable section

def carathSeries (c : ℕ → ℝ) : ℝ⟦X⟧ := PowerSeries.mk fun n => if n = 0 then c 0 else 2 * c n

def cayleySchur (c : ℕ → ℝ) : ℝ⟦X⟧ :=
  shift ((carathSeries c - C (c 0)) * (carathSeries c + C (c 0))⁻¹)

def ToeplitzPSD (c : ℕ → ℝ) : Prop := ∀ (M : ℕ) (v : Fin M → ℝ), 0 ≤ toeplitzForm c v v

def claim_toeplitzPSD_iff_isSchur_cayley : Prop :=
  ∀ c : ℕ → ℝ, 0 < c 0 → (ToeplitzPSD c ↔ IsSchur (cayleySchur c))

def claim_carath_eq_cayley : Prop :=
  ∀ c : ℕ → ℝ, 0 < c 0 →
    carathSeries c * (1 - X * cayleySchur c) = C (c 0) * (1 + X * cayleySchur c)

theorem toeplitzPSD_powerSumRe {ι : Type*} (s : Finset ι) (w : ι → ℂ) (hw : ∀ r ∈ s, ‖w r‖ ≤ 1) :
    ToeplitzPSD (powerSumRe s w) :=
  fun _ v => toeplitz_psd s w hw v

theorem isSchur_cayley_of_points (h : claim_toeplitzPSD_iff_isSchur_cayley) {ι : Type*}
    (s : Finset ι) (w : ι → ℂ) (hw : ∀ r ∈ s, ‖w r‖ ≤ 1) (hpos : 0 < powerSumRe s w 0) :
    IsSchur (cayleySchur (powerSumRe s w)) :=
  (h _ hpos).mp (toeplitzPSD_powerSumRe s w hw)

end

end BoydClean.Explore
