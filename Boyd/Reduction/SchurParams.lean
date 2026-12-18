import Boyd.Reduction.InsideOutside
import Boyd.Schur.Locality

namespace BoydClean

open scoped Polynomial
open PowerSeries

noncomputable section

abbrev schurParamIn (P : ℤ[X]) (j : ℕ) : ℝ := schurParam (blaschkeIn P) j

abbrev schurParamOut (P : ℤ[X]) (j : ℕ) : ℝ := schurParam (blaschkeOut P) j

def echoSeries (P : ℤ[X]) : ℝ⟦X⟧ :=
  PowerSeries.map (algebraMap ℤ ℝ) (divXPowOrder (recipRatio P - 1)) * blaschkeOut P

theorem blaschkeIn_sub_blaschkeOut {P : ℤ[X]} (hP : CircleFreeUnit P) :
    blaschkeIn P - blaschkeOut P = X ^ firstIndex P * echoSeries P := by
  rw [blaschkeIn_eq_recipRatio_mul hP, recipRatioReal_eq_one_add, echoSeries]
  ring

theorem coeff_blaschkeIn_eq_of_lt {P : ℤ[X]} (hP : CircleFreeUnit P) {n : ℕ}
    (hn : n < firstIndex P) :
    coeff n (blaschkeIn P) = coeff n (blaschkeOut P) := by
  have h := congrArg (coeff n) (blaschkeIn_sub_blaschkeOut hP)
  rw [map_sub, coeff_X_pow_mul'] at h
  simp only [show ¬ firstIndex P ≤ n by omega, ↓reduceIte] at h
  exact sub_eq_zero.mp h

theorem schurParams_shared {P : ℤ[X]} (hP : CircleFreeUnit P)
    {j : ℕ} (hj : j < firstIndex P) : schurParamIn P j = schurParamOut P j :=
  schurParam_eq_of_coeff_eq (fun _ hn => coeff_blaschkeIn_eq_of_lt hP hn) hj

theorem abs_schurParamIn_depth {P : ℤ[X]} (hP : CircleFreeUnit P) :
    |schurParamIn P (kIn P)| = 1 := by
  rw [schurParamIn, blaschkeIn, abs_schurParam_signedBlaschke (coeff_zero_insidePoly_ne_zero hP),
    ← natDegree_insidePoly, schurParam_blaschke_natDegree (rootsInDisc_insidePoly P),
    abs_one]

theorem abs_schurParamOut_lt {P : ℤ[X]} (hP : CircleFreeUnit P)
    {j : ℕ} (hj : j < P.natDegree - kIn P) : |schurParamOut P j| < 1 := by
  rw [schurParamOut, blaschkeOut, abs_schurParam_signedBlaschke
      (coeff_zero_reflectedOutsidePoly_ne_zero P)]
  exact abs_schurParam_blaschke_lt (rootsInDisc_reflectedOutsidePoly P)
      (by rw [natDegree_reflectedOutsidePoly hP.monic hP.noCircle]; exact hj)

end

end BoydClean
