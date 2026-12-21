import Boyd.Elab.Integrated
import Boyd.Cert.R01
import Boyd.Cert.R02
import Boyd.Cert.R03
import Boyd.Cert.R04
import Boyd.Cert.R05
import Boyd.Cert.R06
import Boyd.Cert.R07
import Boyd.Cert.R08
import Boyd.Cert.R09
import Boyd.Cert.R10
import Boyd.Cert.R11
import Boyd.Cert.R12
import Boyd.Cert.R13
import Boyd.Cert.R14
import Boyd.Cert.R15
import Boyd.Cert.R16
import Boyd.Cert.R17
import Boyd.Cert.R18
import Boyd.Cert.R19
import Boyd.Cert.R20
import Boyd.Cert.R21
import Boyd.Cert.R22
import Boyd.Cert.R23
import Boyd.Cert.R24
import Boyd.Cert.R25
import Boyd.Cert.R26
import Boyd.Cert.R27
import Boyd.Cert.R28
import Boyd.Cert.R29
import Boyd.Reciprocal.Row
import AnalyticTools.MahlerMeasure.NonUnit

namespace BoydClean

open AnalyticTools Polynomial

theorem rows29 : BC29k.FrozenRows where
  row := by
    intro i
    fin_cases i
    · exact BC29k.row29_01_certificate
    · exact BC29k.row29_02_certificate
    · exact BC29k.row29_03_certificate
    · exact BC29k.row29_04_certificate
    · exact BC29k.row29_05_certificate
    · exact BC29k.row29_06_certificate
    · exact BC29k.row29_07_certificate
    · exact BC29k.row29_08_certificate
    · exact BC29k.row29_09_certificate
    · exact BC29k.row29_10_certificate
    · exact BC29k.row29_11_certificate
    · exact BC29k.row29_12_certificate
    · exact BC29k.row29_13_certificate
    · exact BC29k.row29_14_certificate
    · exact BC29k.row29_15_certificate
    · exact BC29k.row29_16_certificate
    · exact BC29k.row29_17_certificate
    · exact BC29k.row29_18_certificate
    · exact BC29k.row29_19_certificate
    · exact BC29k.row29_20_certificate
    · exact BC29k.row29_21_certificate
    · exact BC29k.row29_22_certificate
    · exact BC29k.row29_23_certificate
    · exact BC29k.row29_24_certificate
    · exact BC29k.row29_25_certificate
    · exact BC29k.row29_26_certificate
    · exact BC29k.row29_27_certificate
    · exact BC29k.row29_28_certificate
    · exact BC29k.row29_29_certificate

theorem house_pow_ge {P : ℤ[X]} (hm : P.Monic) (hi : Irreducible P) (hX : P ≠ X)
    (hc : ∀ n, P ≠ cyclotomic n ℤ) : plastic ^ (3 / 2 : ℝ) ≤ house P ^ P.natDegree := by
  have h0 : P.coeff 0 ≠ 0 := by
    intro h0
    obtain ⟨q, rfl⟩ := X_dvd_iff.mpr h0
    have hq := (hi.isUnit_or_isUnit rfl).resolve_left not_isUnit_X
    exact hX (by rw [(monic_X.of_mul_monic_left hm).isUnit_iff.mp hq, mul_one])
  have hP : Admissible P := ⟨hm, hi, h0, hc⟩
  by_cases hu : IsUnit (P.coeff 0)
  · rw [← boydIneq_iff_house hP]
    by_cases hr : Reciprocal P
    · exact Reciprocal.reciprocal P hP hr
    · exact BC29k.boyd_of_rows rows29 P ⟨hP, hu, hr⟩
  have h2 := two_le_abs_of_not_isUnit h0 hu
  have hR : |(P.coeff 0 : ℝ)| ≤ house P ^ P.natDegree := by
    rw [abs_coeff_zero_eq_prod hm, ← card_rts hm]
    calc ((rts P).map (fun β => ‖β‖)).prod ≤ ((rts P).map (fun _ => house P)).prod :=
          Multiset.prod_map_le_prod_map₀ _ _ (fun _ _ => norm_nonneg _) fun _ => norm_le_house
      _ = house P ^ Multiset.card (rts P) := by simp [Multiset.map_const']
  have hsq := rpow_three_halves_sq plastic_pos.le
  have hnn : 0 ≤ plastic ^ ((3 : ℝ) / 2) := Real.rpow_nonneg plastic_pos.le _
  nlinarith [plastic_cube, plastic_lt, plastic_pos]

end BoydClean
