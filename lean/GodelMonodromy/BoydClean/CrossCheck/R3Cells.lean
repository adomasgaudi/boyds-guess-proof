import GodelMonodromy.BoydClean.Certificate.CellBound
import GodelMonodromy.BoydClean.Certificate.CyclotomicCert
import GodelMonodromy.BoydClean.CrossCheck.R3
import GodelMonodromy.BoydTeam.T6.CertGlue
import GodelMonodromy.BoydTeam.T10.K2Glue

namespace BoydClean.CrossCheck.R3

open Polynomial BoydClean Complex

noncomputable section

def t6Factors (N : ℕ) (cw : BoydTeam.T6.CertW) : List (ℕ × ℕ) :=
  cw.map fun e => (e.1, N / e.2.2 * e.2.1)

theorem t6_Fc_eq_eval (N : ℕ) (cw : BoydTeam.T6.CertW) (z : ℂ) :
    BoydTeam.T6.Fc N cw z = ((cyclotomicProduct (t6Factors N cw)).map (algebraMap ℤ ℂ)).eval z := by
  rw [eval_map_cyclotomicProduct, t6Factors, List.map_map]
  rfl

theorem norm_Fc_mono_from_clean (N : ℕ) (cw : BoydTeam.T6.CertW) (hcw : ∀ e ∈ cw, 0 < e.1)
    {r R : ℝ} (h1 : 1 ≤ r) (h2 : r ≤ R) (θ : ℝ) :
    ‖BoydTeam.T6.Fc N cw ((r : ℂ) * exp (θ * I))‖ ≤
      ‖BoydTeam.T6.Fc N cw ((R : ℂ) * exp (θ * I))‖ := by
  rw [t6_Fc_eq_eval, t6_Fc_eq_eval]
  refine norm_eval_radial_mono (roots_cyclotomicProduct_on_circle _ ?_) θ h1 h2
  intro e he
  obtain ⟨e', he', rfl⟩ := List.mem_map.mp he
  exact hcw e' he'

theorem k2_cell_bound_from_clean (st : BoydTeam.T10.K2Stage) {P : ℤ[X]}
    (hP : BoydAssembly.Admissible P) (hu : IsUnit (P.coeff 0)) (hnr : ¬ BoydAssembly.Reciprocal P)
    (hL0 : 0 < st.L0) {β0 : ℂ} (hβ0 : β0 ∈ BoydAssembly.rts P)
    (hmax : ∀ β ∈ BoydAssembly.rts P, ‖β‖ ≤ ‖β0‖)
    (hL : (P.natDegree : ℝ) * Real.log ‖β0‖ < st.L0) (ratio : ℕ → ℕ → ℕ → ℝ)
    (hratio : ∀ i j (n : ℕ), Real.sinh (n * st.L0 * (BoydF345Chain.sCell st.slo st.shi st.ns i).2) /
      (n * st.L0 * (BoydF345Chain.sCell st.slo st.shi st.ns i).2) ≤ ratio i j n)
    (hev : ∀ i j (n : ℕ) (sg : ℝ), CellEvidence st.L0 (BoydAssembly.kIn P) n sg
      (BoydF345Chain.sCell st.slo st.shi st.ns i).1 (BoydF345Chain.sCell st.slo st.shi st.ns i).2
      (BoydF345Chain.xCell (BoydF345Chain.xTop st.L0 ((2 : ℕ) : ℝ)
        (BoydF345Chain.sCell st.slo st.shi st.ns i).1) st.nx j).1
      (st.x2 i j) (ratio i j n) (st.B i j n sg)) :
    ∀ i j, st.InCell i j P.natDegree (BoydAssembly.xOut P) →
      ∀ n, 1 ≤ n → ∀ sg : ℝ, (sg = 1 ∨ sg = -1) → sg * BoydTeam.T4.Oout P n ≤ st.B i j n sg := by
  intro i j hcell n hn sg hsg
  obtain ⟨-, -, hs1, hs2, hx1, hx2⟩ := hcell
  exact outsideTrace_le_cell_bound (admissible_of_working hP) hu
    (noCircleRoot_of_not_reciprocal (admissible_of_working hP) hnr) hL0
    (house_eq_norm hβ0 hmax ▸ hL) hn hsg
    hs1 hs2 hx1 hx2
    (hratio i j n) (hev i j n sg)

end

end BoydClean.CrossCheck.R3
