import CircleCommon
import NineSchur

/-! Fixed-point interval arithmetic for checking the below-nine certificates. -/
namespace BoydClean.BelowCert

open Nine.CircleGrid

def Box.inv (b : Box) : Box := ⟨(invPoint b.hi).lo, (invPoint b.lo).hi⟩

theorem box_inv {b : Box} {x : ℝ} (h : b.Holds x) (hb : 0 < b.lo) :
    (Box.inv b).Holds x⁻¹ := by
  have hp : 0 < point b.lo := div_pos (by exact_mod_cast hb) scale_pos
  have hx := hp.trans_le h.1
  have hu : 0 < b.hi := hb.trans_le (le_of_point_le (h.1.trans h.2))
  exact ⟨(inv_holds hu).1.trans (inv_anti₀ hx h.2),
    (inv_anti₀ hp h.1).trans (inv_holds hb).2⟩

theorem point_pos {a : ℤ} (h : 0 < a) : 0 < point a :=
  div_pos (by exact_mod_cast h) scale_pos

theorem box_const {a b : ℤ} {x : ℝ} (hl : point a ≤ x) (hu : x ≤ point b) :
    (⟨a,b⟩ : Box).Holds x := ⟨hl,hu⟩

/-- Enclose exp on a rational interval of length at most one by shifting off an
integer and using the first twelve terms of the exponential series. -/
noncomputable def expSum (x : ℝ) : ℝ :=
  ∑ j ∈ Finset.range 12, x ^ j / (j.factorial : ℝ)

theorem exp_sum_bounds {x : ℝ} (hx : |x| ≤ 1) :
    expSum x - (13 / (479001600 * 12) : ℝ) * |x| ^ 12 ≤ Real.exp x ∧
    Real.exp x ≤ expSum x + (13 / (479001600 * 12) : ℝ) * |x| ^ 12 := by
  have := abs_le.mp (Real.exp_bound hx (n := 12) (by decide))
  norm_num [Nat.factorial] at this
  unfold expSum
  constructor <;> linarith only [this.1, this.2]

theorem exp_add_box {A B : Box} {x y : ℝ} (hx : A.Holds (Real.exp x))
    (hy : B.Holds (Real.exp y)) : (A.mul B).Holds (Real.exp (x+y)) := by
  rw [Real.exp_add]
  exact mul_holds hx hy

theorem exp_neg_box {A : Box} {x : ℝ} (hx : A.Holds (Real.exp x)) (h : 0 < A.lo) :
    (Box.inv A).Holds (Real.exp (-x)) := by
  rw [Real.exp_neg]
  exact box_inv hx h

theorem exp_two_box {A : Box} {x : ℝ} (hx : A.Holds (Real.exp x)) :
    (A.mul A).Holds (Real.exp (2*x)) := by
  convert exp_add_box hx hx using 2 <;> ring

theorem box_between {B : Box} {x y t : ℝ} (hx : point B.lo ≤ x)
    (ht : x ≤ t) (ht' : t ≤ y) (hy : y ≤ point B.hi) :
    B.Holds t := ⟨hx.trans ht, ht'.trans hy⟩

end BoydClean.BelowCert
