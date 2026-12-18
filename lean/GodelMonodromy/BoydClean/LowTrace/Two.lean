import GodelMonodromy.BoydClean.LowTrace.Sound
import GodelMonodromy.BoydClean.KThree.World
import GodelMonodromy.BoydClean.LowTrace.OneTable
import GodelMonodromy.BoydClean.LowTrace.TwoA
import GodelMonodromy.BoydClean.LowTrace.TwoB
import GodelMonodromy.BoydClean.LowTrace.TwoC
import GodelMonodromy.BoydClean.LowTrace.TwoD

namespace BoydClean.LowTrace
open scoped Polynomial

theorem of_valid {P : ℤ[X]} (hP : NonReciprocalUnit P)
    (hc : ∃ p q t, valid ⟨P.natDegree,p,q,firstIndex P⟩ t = true) :
    BoydIneq plastic P := by
  obtain ⟨p,q,t,h⟩ := hc
  simp only [valid, Bool.and_eq_true, decide_eq_true_eq] at h
  obtain ⟨⟨⟨hq,hp⟩,hpow⟩,hcheck⟩ := h
  by_contra hb
  exact check_sound hcheck (world hP hb rfl rfl hq hp hpow)

theorem boyd_le_two {P : ℤ[X]} (hP : NonReciprocalUnit P) (hm : firstIndex P ≤ 2)
    (hl : 3 * firstIndex P < P.natDegree) (hu : P.natDegree < 31 * firstIndex P) :
    BoydIneq plastic P := by
  apply of_valid hP
  rcases (by omega : firstIndex P = 1 ∨ firstIndex P = 2) with h | h
  · rw [h]
    exact certOneTable _ (by omega) (by omega)
  rw [h]
  by_cases h₁ : P.natDegree ≤ 19
  · exact certTwoA _ (by omega) h₁
  by_cases h₂ : P.natDegree ≤ 33
  · exact certTwoB _ (by omega) h₂
  by_cases h₃ : P.natDegree ≤ 47
  · exact certTwoC _ (by omega) h₃
  exact certTwoD _ (by omega) (by omega)

end BoydClean.LowTrace
