import GodelMonodromy.BoydClean.Rows.Search.Certificate
import GodelMonodromy.BoydClean.Rows.Search.Normalise
import GodelMonodromy.BoydClean.Rows.Search.Radii
import GodelMonodromy.BoydClean.Rows.NonUnit

namespace BoydClean

open Polynomial

noncomputable section

theorem row_of_searchClass {d : ℕ} {ρ : ℝ} (hs : StartupOK ρ d) (hcl : SearchClass d ρ)
    {P : ℤ[X]} (hP : Admissible P) (hdeg : P.natDegree = d) : BoydIneq plastic P := by
  by_cases hu : IsUnit (P.coeff 0)
  swap
  · exact row_nonunit hP hu
  by_contra hB
  have hdiscP : ∀ γ ∈ rts P, ‖γ‖ ^ (2 * d) ≤ plastic ^ 3 := by
    intro γ hγ
    have hlt : ‖γ‖ ^ P.natDegree < plastic ^ ((3 : ℝ) / 2) := by
      by_contra h; push Not at h; exact hB ⟨γ, hγ, h⟩
    rw [← hdeg, pow_mul', ← rpow_three_halves_sq plastic_pos.le]
    exact pow_le_pow_left₀ (pow_nonneg (norm_nonneg _) _) hlt.le 2
  obtain ⟨T, hT⟩ := exists_normal hP hu
  rw [hdeg] at hT
  have hdT : T.natDegree = d := hT.deg
  have hd0 : 0 < d := hdeg ▸ hP.natDegree_pos
  have hdiscT : ∀ β ∈ rts T, ‖β‖ ^ (2 * T.natDegree) ≤ plastic ^ 3 := by
    intro β hβ
    obtain ⟨γ, hγ, hn⟩ := hT.roots β hβ
    rw [hdT, ← hn]; exact hdiscP γ hγ
  have hpr := intPrune_of_disc hT.monic (hdT ▸ hd0) (hdT ▸ hs) hdiscT
  have hns : NewtonSeq T d (intPowerSum T hT.monic) := hdT ▸ newtonSeq_intPowerSum hT.monic
  rcases hcl T hT.monic hdT hT.subleadNonneg hT.constUnit hT.irred _ hns hpr with ⟨n, hn⟩ | hfam
  · have hn0 : 0 < n := by
      rcases Nat.eq_zero_or_pos n with rfl | h
      · rw [cyclotomic_zero] at hn; rw [hn, natDegree_one] at hdT; omega
      · exact h
    have hdvd : T ∣ X ^ n - 1 := by
      rw [hn, ← prod_cyclotomic_eq_X_pow_sub_one hn0 ℤ]
      exact Finset.dvd_prod_of_mem _ (Nat.mem_divisors_self n hn0.ne')
    obtain ⟨M, hM, hPM⟩ := hT.cyc n hn0 hdvd
    exact not_dvd_X_pow_sub_one hP hM hPM
  · obtain ⟨β, hβT, hβn⟩ := hfam.exists_root hT.monic
    obtain ⟨γ, hγ, hγn⟩ := hT.roots β hβT
    exact hB ⟨γ, hγ, by rw [hγn, hdeg, hβn]⟩

theorem row_small_degree (hS : ∀ d : ℕ, 1 ≤ d → d ≤ 31 → SearchClass d (rhoTab d)) {P : ℤ[X]}
    (hP : Admissible P) (hd : P.natDegree ≤ 31) : BoydIneq plastic P := by
  have h1 : 1 ≤ P.natDegree := hP.natDegree_pos
  exact row_of_searchClass (rho_startup (rho_ok_tab h1 hd)) (hS _ h1 hd) hP rfl

theorem row_small_degree_of_certificates
    (hC : ∀ d : ℕ, 1 ≤ d → d ≤ 31 → ∃ cert : List (List ℤ × Tag),
      CertOK d cert = true ∧ SearchProgramOutput d (rhoTab d) (cert.map Prod.fst))
    {P : ℤ[X]} (hP : Admissible P) (hd : P.natDegree ≤ 31) : BoydIneq plastic P :=
  row_small_degree (fun d h1 h31 =>
    let ⟨cert, hc, hl⟩ := hC d h1 h31
    searchClass_of_cert cert hc hl) hP hd

end

end BoydClean
