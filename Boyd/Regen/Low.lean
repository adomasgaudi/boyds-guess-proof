import Boyd.Regen.Low.D10
import Boyd.Regen.Low.D18
import Boyd.Regen.Low.D26
import Boyd.Regen.Low.D34
import Boyd.Regen.Low.D40
import Boyd.KFive.Unified.Tail
import Boyd.KThree.World
import Boyd.Rows.Smyth.Row

namespace BoydClean.LowTrace.Regen
open scoped Polynomial
open Fifteen

theorem index_le_three {P : ℤ[X]} (hP : NonReciprocalUnit P) (hm : firstIndex P ≤ 3) :
    BoydIneq plastic P := by
  by_cases hd : P.natDegree ≤ 3 * firstIndex P
  · exact row_many_inside hP (hd.trans (Nat.mul_le_mul_left 3 (index_bound hP).1))
  by_cases ht : 15 * firstIndex P ≤ P.natDegree
  · exact boyd_fifteen hP (by omega) ht
  have hh : Covers (firstIndex P) (3 * firstIndex P + 1) (15 * firstIndex P) := by
    have := hP.one_le_firstIndex
    rcases (by omega : firstIndex P = 1 ∨ firstIndex P = 2 ∨ firstIndex P = 3) with e | e | e <;> rw [e]
    · exact one
    · exact two
    · exact (join (join (join (join span10 span18) span26) span34) span40)
  obtain ⟨p,q,t,h⟩ := hh P.natDegree (by omega) (by omega)
  simp only [certified, Bool.and_eq_true, decide_eq_true_eq] at h
  obtain ⟨⟨⟨hq,hp⟩,hpow⟩,hcheck⟩ := h
  by_contra hb
  exact fast_sound hcheck (world hP hb rfl rfl hq hp hpow)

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

end BoydClean.LowTrace.Regen
