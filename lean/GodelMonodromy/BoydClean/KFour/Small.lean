import GodelMonodromy.BoydClean.KThree.World
import GodelMonodromy.BoydClean.KFour.TableA
import GodelMonodromy.BoydClean.KFour.TableB
import GodelMonodromy.BoydClean.KFour.TableC
import GodelMonodromy.BoydClean.KFour.TableD
import GodelMonodromy.BoydClean.KFour.Table26
import GodelMonodromy.BoydClean.KFour.Table27
import GodelMonodromy.BoydClean.KFour.Table28
import GodelMonodromy.BoydClean.KFour.Table29
import GodelMonodromy.BoydClean.KFour.Table30
import GodelMonodromy.BoydClean.KFour.Table31

namespace BoydClean
open scoped Polynomial

theorem LowTrace.Four.of_certified {P : ℤ[X]} (hP : NonReciprocalUnit P)
    (hm : firstIndex P = 4)
    (hc : ∃ p q t, LowTrace.Four.certified ⟨P.natDegree,p,q,4⟩ t = true) :
    BoydIneq plastic P := by
  obtain ⟨p,q,t,h⟩ := hc
  simp only [LowTrace.Four.certified, Bool.and_eq_true, decide_eq_true_eq] at h
  obtain ⟨⟨⟨hq,hp⟩,hpow⟩,hcheck⟩ := h
  by_contra hb
  exact LowTrace.Four.fast_sound hcheck (LowTrace.world hP hb rfl hm hq hp hpow)

open LowTrace.Four

/-- The fourth asymmetric coefficient suffices throughout the small interval,
regardless of the number of roots in the open unit disc. -/
theorem boyd_index_four_small {P : ℤ[X]} (hP : NonReciprocalUnit P)
    (hm : firstIndex P = 4) (hl : 13 ≤ P.natDegree) (hu : P.natDegree ≤ 31) :
    BoydIneq plastic P := by
  apply LowTrace.Four.of_certified hP hm
  by_cases ha : P.natDegree ≤ 16
  · exact certTableA _ hl ha
  by_cases hb : P.natDegree ≤ 19
  · exact certTableB _ (by omega) hb
  by_cases hc : P.natDegree ≤ 22
  · exact certTableC _ (by omega) hc
  by_cases hd : P.natDegree ≤ 25
  · exact certTableD _ (by omega) hd
  by_cases h26 : P.natDegree = 26
  · rw [h26]; exact cert26
  by_cases h27 : P.natDegree = 27
  · rw [h27]; exact cert27
  by_cases h28 : P.natDegree = 28
  · rw [h28]; exact cert28
  by_cases h29 : P.natDegree = 29
  · rw [h29]; exact cert29
  by_cases h30 : P.natDegree = 30
  · rw [h30]; exact cert30
  have he : P.natDegree = 31 := by omega
  rw [he]; exact cert31

end BoydClean
