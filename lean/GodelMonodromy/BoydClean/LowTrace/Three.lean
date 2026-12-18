import GodelMonodromy.BoydClean.LowTrace.Two
import GodelMonodromy.BoydClean.LowTrace.ThreeA
import GodelMonodromy.BoydClean.LowTrace.ThreeB
import GodelMonodromy.BoydClean.LowTrace.ThreeC
import GodelMonodromy.BoydClean.LowTrace.ThreeD
import GodelMonodromy.BoydClean.LowTrace.ThreeE
import GodelMonodromy.BoydClean.LowTrace.ThreeF
import GodelMonodromy.BoydClean.LowTrace.ThreeG
import GodelMonodromy.BoydClean.LowTrace.ThreeH
import GodelMonodromy.BoydClean.LowTrace.ThreeI
import GodelMonodromy.BoydClean.LowTrace.ThreeJ
import GodelMonodromy.BoydClean.LowTrace.ThreeK
import GodelMonodromy.BoydClean.LowTrace.ThreeL
import GodelMonodromy.BoydClean.LowTrace.ThreeM
import GodelMonodromy.BoydClean.LowTrace.ThreeN

namespace BoydClean.LowTrace
open scoped Polynomial

theorem of_certified {P : ℤ[X]} (hP : NonReciprocalUnit P)
    (hc : ∃ p q t, certified ⟨P.natDegree,p,q,firstIndex P⟩ t = true) :
    BoydIneq plastic P := by
  obtain ⟨p,q,t,h⟩ := hc
  simp only [certified, Bool.and_eq_true, decide_eq_true_eq] at h
  obtain ⟨⟨⟨hq,hp⟩,hpow⟩,hcheck⟩ := h
  by_contra hb
  exact fast_sound hcheck (world hP hb rfl rfl hq hp hpow)

/-- The finite range for the first three indices, without restrictions on the
number of roots inside the unit disc. -/
theorem boyd {P : ℤ[X]} (hP : NonReciprocalUnit P) (hm : firstIndex P ≤ 3)
    (hl : 3 * firstIndex P < P.natDegree) (hu : P.natDegree < 31 * firstIndex P) :
    BoydIneq plastic P := by
  by_cases hm' : firstIndex P ≤ 2
  · exact boyd_le_two hP hm' hl hu
  have he : firstIndex P = 3 := by omega
  apply of_certified hP
  rw [he]
  by_cases h0 : P.natDegree ≤ 14
  · exact certThreeA _ (by omega) h0
  by_cases h1 : P.natDegree ≤ 19
  · exact certThreeB _ (by omega) h1
  by_cases h2 : P.natDegree ≤ 25
  · exact certThreeC _ (by omega) h2
  by_cases h3 : P.natDegree ≤ 29
  · exact certThreeD _ (by omega) h3
  by_cases h4 : P.natDegree ≤ 34
  · exact certThreeE _ (by omega) h4
  by_cases h5 : P.natDegree ≤ 38
  · exact certThreeF _ (by omega) h5
  by_cases h6 : P.natDegree ≤ 43
  · exact certThreeG _ (by omega) h6
  by_cases h7 : P.natDegree ≤ 48
  · exact certThreeH _ (by omega) h7
  by_cases h8 : P.natDegree ≤ 54
  · exact certThreeI _ (by omega) h8
  by_cases h9 : P.natDegree ≤ 60
  · exact certThreeJ _ (by omega) h9
  by_cases h10 : P.natDegree ≤ 67
  · exact certThreeK _ (by omega) h10
  by_cases h11 : P.natDegree ≤ 74
  · exact certThreeL _ (by omega) h11
  by_cases h12 : P.natDegree ≤ 82
  · exact certThreeM _ (by omega) h12
  exact certThreeN _ (by omega) (by omega)

end BoydClean.LowTrace
