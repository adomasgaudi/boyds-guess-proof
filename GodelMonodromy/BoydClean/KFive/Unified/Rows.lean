import GodelMonodromy.BoydClean.KFive.Unified.Tail
import GodelMonodromy.BoydClean.KFive.Unified.Boundary
import GodelMonodromy.BoydClean.KThree.World
import GodelMonodromy.BoydClean.Rows.Smyth.Row
import GodelMonodromy.BoydClean.LowTrace.TwoA
import GodelMonodromy.BoydClean.LowTrace.ThreeA
import GodelMonodromy.BoydClean.LowTrace.ThreeB
import GodelMonodromy.BoydClean.LowTrace.ThreeC
import GodelMonodromy.BoydClean.LowTrace.ThreeD
import GodelMonodromy.BoydClean.LowTrace.ThreeE
import GodelMonodromy.BoydClean.LowTrace.ThreeF
import GodelMonodromy.BoydClean.LowTrace.ThreeG

namespace BoydClean.Fifteen
open scoped Polynomial
open LowTrace

/-- Only the 69 degrees strictly between 3m and 15m need finite trees. -/
private theorem finite_cases (m d : ℕ) (hm : 1 ≤ m) (hm' : m ≤ 3)
    (hl : 3*m < d) (hu : d < 15*m) :
    ∃ p q t, valid ⟨d,p,q,m⟩ t = true ∨ certified ⟨d,p,q,m⟩ t = true := by
  by_cases h : m ≤ 2
  · suffices ∃ p q t, valid ⟨d,p,q,m⟩ t = true by
      obtain ⟨p,q,t,hv⟩ := this
      exact ⟨p,q,t,Or.inl hv⟩
    rcases (by omega : m = 1 ∨ m = 2) with rfl | rfl
    · exact FifteenData.certOneTable _ (by omega) (by omega)
    by_cases h' : d ≤ 19
    · exact certTwoA _ (by omega) h'
    exact FifteenData.certTwoB _ (by omega) (by omega)
  have he : m = 3 := by omega
  subst m
  suffices ∃ p q t, certified ⟨d,p,q,3⟩ t = true by
    obtain ⟨p,q,t,hv⟩ := this
    exact ⟨p,q,t,Or.inr hv⟩
  by_cases h0 : d ≤ 14
  · exact certThreeA _ (by omega) h0
  by_cases h1 : d ≤ 19
  · exact certThreeB _ (by omega) h1
  by_cases h2 : d ≤ 25
  · exact certThreeC _ (by omega) h2
  by_cases h3 : d ≤ 29
  · exact certThreeD _ (by omega) h3
  by_cases h4 : d ≤ 34
  · exact certThreeE _ (by omega) h4
  by_cases h5 : d ≤ 38
  · exact certThreeF _ (by omega) h5
  by_cases h6 : d ≤ 43
  · exact certThreeG _ (by omega) h6
  have hd : d = 44 := by omega
  subst d
  exact FifteenData.cert3d44

theorem index_le_three {P : ℤ[X]} (hP : NonReciprocalUnit P) (hm : firstIndex P ≤ 3) :
    BoydIneq plastic P := by
  by_cases hd : P.natDegree ≤ 3 * firstIndex P
  · exact row_many_inside hP (hd.trans (Nat.mul_le_mul_left 3 (index_bound hP).1))
  by_cases ht : 15 * firstIndex P ≤ P.natDegree
  · exact boyd_fifteen hP (by omega) ht
  obtain ⟨p,q,t,h⟩ := finite_cases _ P.natDegree hP.one_le_firstIndex hm (by omega) (by omega)
  by_contra hb
  rcases h with h | h
  · simp only [valid, Bool.and_eq_true, decide_eq_true_eq] at h
    obtain ⟨⟨⟨hq,hp⟩,hpow⟩,hcheck⟩ := h
    exact check_sound hcheck (world hP hb rfl rfl hq hp hpow)
  simp only [certified, Bool.and_eq_true, decide_eq_true_eq] at h
  obtain ⟨⟨⟨hq,hp⟩,hpow⟩,hcheck⟩ := h
  exact fast_sound hcheck (world hP hb rfl rfl hq hp hpow)

/-- A single entry point for all k through three and both high-degree rows. -/
theorem row {P : ℤ[X]} (hP : Admissible P) (hn : ¬ Reciprocal P)
    (hk : kIn P ≤ 5) (hd : kIn P ≤ 3 ∨ 15 * kIn P ≤ P.natDegree) :
    BoydIneq plastic P := by
  by_cases hu : IsUnit (P.coeff 0)
  · have H : NonReciprocalUnit P := ⟨hP,hu,hn⟩
    have hm := (index_bound H).1
    rcases hd with h | h
    · exact index_le_three H (hm.trans h)
    exact boyd_fifteen H (hm.trans hk) (by omega)
  exact row_nonunit hP hu

end BoydClean.Fifteen
