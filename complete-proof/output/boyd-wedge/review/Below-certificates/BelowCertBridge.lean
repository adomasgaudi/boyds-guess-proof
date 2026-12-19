import INTERFACES
import BelowCertCircle

namespace BoydClean.BelowCert

open BoydClean.Below BoydClean.Nine Nine.CircleGrid
set_option maxHeartbeats 1000000

noncomputable def auxEntry (p : List ℤ × ℕ) : Auxiliary :=
  ⟨Schur.poly p.1, (p.2 : ℚ) / 100000000⟩

noncomputable def auxData (ws : Weights) : List Auxiliary :=
  ws.map auxEntry

theorem polyValue_of_auxNonzero {r : Row} {ws : Weights} (he : r.auxiliary = auxData ws)
    {z : ℂ} (hz : r.AuxNonzero z) : ∀ p ∈ ws, polyValue p.1 z ≠ 0 := by
  intro p hp
  rw [polyValue_eq]
  have hm : auxEntry p ∈ r.auxiliary := by
    rw [he]
    change auxEntry p ∈ ws.map auxEntry
    exact List.mem_map_of_mem hp
  have hh := hz (auxEntry p) hm
  exact hh

theorem weightedLogs_scaled (ws : Weights) (z : ℂ) :
    weightedLogs ws z = (200000000 : ℝ) *
      ((auxData ws).map (fun q => (q.weight : ℝ) *
        Real.log ‖NineTrace.evalAux q.polynomial z‖)).sum := by
  induction ws with
  | nil => simp [weightedLogs, auxData]
  | cons p ps ih =>
    rcases p with ⟨p,w⟩
    simp only [weightedLogs, auxData, auxEntry, List.map_cons, List.sum_cons, polyValue_eq,
      Real.log_pow, Rat.cast_div, Rat.cast_natCast, Rat.cast_ofNat] at ih ⊢
    rw [mul_add, ← ih]
    ring

theorem potential_scaled (r : Row) (gs : List ℤ) (ws : Weights) (ha : r.auxiliary = auxData ws)
    (hg : ∀ z : ℂ, polyValue gs z = (200000000 : ℂ) *
      (z + ∑ j ∈ Finset.Icc 2 r.N, (r.gamma j : ℂ) * z ^ j))
    (z : ℂ) : potential gs ws z = 200000000 * r.V z := by
  rw [potential, hg, weightedLogs_scaled, Row.V, ha, mul_add]
  norm_num [Complex.mul_re]
  ring

theorem cap_of_cells (r : Row) {gs : List ℤ} {ws : Weights} {R : Box} {radius bound : ℝ} {b : ℤ}
    (ha : r.auxiliary = auxData ws)
    (hg : ∀ z : ℂ, polyValue gs z = (200000000 : ℂ) *
      (z + ∑ j ∈ Finset.Icc 2 r.N, (r.gamma j : ℂ) * z ^ j))
    (hr : R.Holds radius) (hpos : 0 < radius) (hb : point b ≤ 200000000 * bound)
    (hn : Cell (-1) R ⟨0,scale⟩ gs ws b) (hp : Cell 1 R ⟨0,scale⟩ gs ws b) :
    LogCircleCap r radius bound := by
  intro z hz hne
  have hh := circle_from_cells hr hpos hn hp z hz (polyValue_of_auxNonzero ha hne)
  rw [potential_scaled r gs ws ha hg] at hh
  linarith only [hh,hb]

end BoydClean.BelowCert

