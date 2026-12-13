/-
T7 (Lean team, AI-written, 13 Dec 2026, unrefereed).  The Schur-remainder branch and bound for m = 5:
`check5T_sound : … → BoydTeam.T3.RemBound5 …` (statement owned by T3).

Coordinates 0 = S, 1 = K, 2 = I1, 3 = I2, 4 = I3, 5 = I4.  Let-bound γ1, γ2, γ3 as for m = 4 and
  γ4 = (I4 − C4)/(8S(1−γ1²)(1−γ2²)(1−γ3²)),
  Φ = sig·C5(γ1..γ4) + 10S((1−γ1²)(1−γ2²)(1−γ3²)(1−γ4²) − 1) ≥ sig·I5 − 10 sinh x,
  cap = 4S(1−γ1²)(1−γ2²)(1−γ3²).
C4, C5: T1's Horner forms (`T1/ExC45.lean`).
-/
import GodelMonodromy.BoydTeam.T7.Rem4

set_option linter.constructorNameAsVariable false

namespace BoydTeam.T7.Rem5

open BoydTeam.T7 BoydTeam.T7.Ex BoydTeam.T7.Rem3 BoydTeam.T7.Rem4 BoydTeam.T1.ExC45
open BoydTeam.T3 (RemBound5 In1 In2 In3 In4 In5)

/-- γ4 in env [om3, γ3, om2, γ2, om1, γ1]. -/
def eG4 : Ex :=
  div (sub (var 5) (eC4 eS eK (bv 5) (bv 3) (bv 1))) (mul (const 8) (mul eS (mul (bv 4) (mul (bv 2) (bv 0)))))
/-- Body in env [om4, γ4, om3, γ3, om2, γ2, om1, γ1]. -/
def ePhiBody (sig : ℤ) : Ex :=
  add (mul (const sig) (eC5 eS eK (bv 7) (bv 5) (bv 3) (bv 1)))
    (mul (const 10) (mul eS (sub (mul (bv 6) (mul (bv 4) (mul (bv 2) (bv 0)))) (const 1))))
def ePhi (sig : ℤ) : Ex :=
  lett eG1 (lett (omB 0) (lett Rem4.eG2 (lett (omB 0) (lett Rem4.eG3 (lett (omB 0)
    (lett eG4 (lett (omB 0) (ePhiBody sig))))))))
def eCap : Ex :=
  lett eG1 (lett (omB 0) (lett Rem4.eG2 (lett (omB 0) (lett Rem4.eG3
    (mul (const 4) (mul eS (mul (bv 3) (mul (bv 1) (omB 0)))))))))

def box5 (sI kI i1I i2I i3I i4I : Itv) : Box := [sI, kI, i1I, i2I, i3I, i4I]

def sideOK5 (sig : ℤ) (x1 x2 : ℚ) (sI kI i1I i2I i3I i4I : Itv) (lo1 hi1 lo2 hi2 lo3 hi3 lo4 hi4 : ℚ) :
    Bool :=
  sideOK4 sig x1 x2 sI kI i1I i2I i3I lo1 hi1 lo2 hi2 lo3 hi3 &&
  decide ((i4I.lo : ℚ) ≤ lo4 * D) && decide (hi4 * D ≤ i4I.hi)

/-- **Certificate check, m = 5.** -/
def check5T (sig : ℤ) (x1 x2 : ℚ) (sI kI i1I i2I i3I i4I : Itv) (lo1 hi1 lo2 hi2 lo3 hi3 lo4 hi4 T : ℚ)
    (t : BTree) : Bool :=
  sideOK5 sig x1 x2 sI kI i1I i2I i3I i4I lo1 hi1 lo2 hi2 lo3 hi3 lo4 hi4 &&
  checkTE (ePhi sig) eCap T t (box5 sI kI i1I i2I i3I i4I)

noncomputable def pt6 (S K i1 i2 i3 i4 : ℝ) : ℕ → ℝ
  | 0 => S
  | 1 => K
  | 2 => i1
  | 3 => i2
  | 4 => i3
  | 5 => i4
  | _ => 0

theorem rem5_of_good {sig : ℤ} {x1 x2 lo1 hi1 lo2 hi2 lo3 hi3 lo4 hi4 T : ℚ} {sI kI i1I i2I i3I i4I : Itv}
    (hside : sideOK5 sig x1 x2 sI kI i1I i2I i3I i4I lo1 hi1 lo2 hi2 lo3 hi3 lo4 hi4 = true)
    (hgood : ∀ v, InBox (box5 sI kI i1I i2I i3I i4I) v → GoodE (ePhi sig) eCap T v) :
    RemBound5 sig x1 x2 lo1 hi1 lo2 hi2 lo3 hi3 lo4 hi4 T := by
  intro x γ1 γ2 γ3 γ4 γ5 hx1 hx2 hg1 hg2 hg3 hg4 hg5 hl1 hh1 hl2 hh2 hl3 hh3 hl4 hh4
  simp only [sideOK5, sideOK4, Bool.and_eq_true, Bool.or_eq_true, decide_eq_true_eq] at hside
  obtain ⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨hsig, hx0⟩, hx21⟩, hs1⟩, hs2⟩, hk1⟩, hk2⟩, hb1⟩, hb2⟩, hb3⟩, hb4⟩, hb5⟩, hb6⟩,
    hSpos⟩, hb7⟩, hb8⟩ := hside
  set S := Real.sinh x with hSdef
  set K := Real.cosh x with hKdef
  obtain ⟨s1, s2, c1, c2⟩ := sinh_cosh_mem hx0 hx1 hx2 hx21
  have s1 : val sI.lo ≤ S := le_trans (val_le_of hs1) s1
  have s2 : S ≤ val sI.hi := le_trans s2 (le_val_of hs2)
  have c1 : val kI.lo ≤ K := le_trans (val_le_of hk1) c1
  have c2 : K ≤ val kI.hi := le_trans c2 (le_val_of hk2)
  have hS : 0 < S := lt_of_lt_of_le (val_pos hSpos) s1
  set i1 := In1 x γ1 with hi1def
  set i2 := In2 x γ1 γ2 with hi2def
  set i3 := In3 x γ1 γ2 γ3 with hi3def
  set i4 := In4 x γ1 γ2 γ3 γ4 with hi4def
  have hv : InBox (box5 sI kI i1I i2I i3I i4I) (pt6 S K i1 i2 i3 i4) := by
    intro j
    match j with
    | 0 => exact ⟨s1, s2⟩
    | 1 => exact ⟨c1, c2⟩
    | 2 => exact ⟨le_trans (val_le_of hb1) hl1, le_trans hh1 (le_val_of hb2)⟩
    | 3 => exact ⟨le_trans (val_le_of hb3) hl2, le_trans hh2 (le_val_of hb4)⟩
    | 4 => exact ⟨le_trans (val_le_of hb5) hl3, le_trans hh3 (le_val_of hb6)⟩
    | 5 => exact ⟨le_trans (val_le_of hb7) hl4, le_trans hh4 (le_val_of hb8)⟩
    | j + 6 => simp [box5, Box.get, pt6, Itv.mem_zero]
  have hgd := hgood _ hv
  set p := pt6 S K i1 i2 i3 i4 with hp
  have eG1' : eG1.eval p [] = γ1 := by
    simp only [eG1, eS, Ex.eval_div, Ex.eval_mul, Ex.eval_const, Ex.eval_var, hp, pt6]
    show i1 / (((2 : ℤ) : ℝ) * S) = γ1
    rw [hi1def, In1, C1_eq5]; simp only [← hSdef, ← hKdef]; push_cast
    rw [div_eq_iff (by positivity)]; ring
  have eG2' : ((mul (const 4) (mul eS (bv 0))).eval p [1 - γ1 * γ1, γ1] ≠ 0) →
      Rem4.eG2.eval p [1 - γ1 * γ1, γ1] = γ2 := by
    intro hd
    simp only [eS, Ex.eval_mul, Ex.eval_const, Ex.eval_var, Ex.eval_bv, List.getD_cons_zero, hp, pt6] at hd
    simp only [Rem4.eG2, eS, eK, Ex.eval_div, Ex.eval_sub, Ex.eval_mul, Ex.eval_const, Ex.eval_var, Ex.eval_bv,
      List.getD_cons_zero, List.getD_cons_succ, hp, pt6]
    rw [hi2def, In2, C2_eq5]; simp only [← hSdef, ← hKdef]; push_cast at hd ⊢
    rw [div_eq_iff hd]; ring
  have eG3' : ((mul (const 6) (mul eS (mul (bv 2) (bv 0)))).eval p
      [1 - γ2 * γ2, γ2, 1 - γ1 * γ1, γ1] ≠ 0) → Rem4.eG3.eval p [1 - γ2 * γ2, γ2, 1 - γ1 * γ1, γ1] = γ3 := by
    intro hd
    simp only [eS, Ex.eval_mul, Ex.eval_const, Ex.eval_var, Ex.eval_bv, List.getD_cons_zero,
      List.getD_cons_succ, hp, pt6] at hd
    simp only [Rem4.eG3, eC3, eS, eK, Ex.eval_div, Ex.eval_sub, Ex.eval_add, Ex.eval_mul, Ex.eval_const,
      Ex.eval_var, Ex.eval_bv, List.getD_cons_zero, List.getD_cons_succ, hp, pt6]
    rw [hi3def, In3, C3_eq5]; simp only [← hSdef, ← hKdef]; push_cast at hd ⊢
    rw [div_eq_iff hd]; ring
  have eG4' : ((mul (const 8) (mul eS (mul (bv 4) (mul (bv 2) (bv 0))))).eval p
      [1 - γ3 * γ3, γ3, 1 - γ2 * γ2, γ2, 1 - γ1 * γ1, γ1] ≠ 0) →
      eG4.eval p [1 - γ3 * γ3, γ3, 1 - γ2 * γ2, γ2, 1 - γ1 * γ1, γ1] = γ4 := by
    intro hd
    simp only [eS, Ex.eval_mul, Ex.eval_const, Ex.eval_var, Ex.eval_bv, List.getD_cons_zero,
      List.getD_cons_succ, hp, pt6] at hd
    simp only [eG4, Ex.eval_div, Ex.eval_sub, Ex.eval_var, hp, pt6]
    rw [eval_eC4' p _ eS eK (bv 5) (bv 3) (bv 1) γ4 0]
    simp only [eS, eK, Ex.eval_mul, Ex.eval_const, Ex.eval_var, Ex.eval_bv, List.getD_cons_zero,
      List.getD_cons_succ, hp, pt6]
    rw [hi4def, In4]; simp only [← hSdef, ← hKdef]; push_cast at hd ⊢
    rw [div_eq_iff hd]; ring
  rcases hgd with ⟨hlt, hden⟩ | ⟨hlt, hden⟩
  · left
    obtain ⟨-, hden⟩ := hden
    rw [eG1'] at hden
    obtain ⟨-, hden⟩ := hden
    rw [omB_eval] at hden
    obtain ⟨⟨-, -, hd2⟩, hden⟩ := hden
    rw [eG2' hd2] at hden
    obtain ⟨-, hden⟩ := hden
    rw [omB_eval] at hden
    obtain ⟨⟨-, -, hd3⟩, hden⟩ := hden
    rw [eG3' hd3] at hden
    obtain ⟨-, hden⟩ := hden
    rw [omB_eval] at hden
    obtain ⟨⟨-, -, hd4⟩, -⟩ := hden
    have hval : (ePhi sig).eval p [] = sig * BoydF345A.SchurAlgebra5.C5 S K γ1 γ2 γ3 γ4 0
        + 10 * (S * ((1 - γ1 * γ1) * ((1 - γ2 * γ2) * ((1 - γ3 * γ3) * (1 - γ4 * γ4))) - 1)) := by
      simp only [ePhi, Ex.eval_lett, eG1', omB_eval, eG2' hd2, eG3' hd3, eG4' hd4]
      simp only [ePhiBody, Ex.eval_add, Ex.eval_mul, Ex.eval_sub, Ex.eval_const, Ex.eval_bv,
        List.getD_cons_zero, List.getD_cons_succ]
      rw [eval_eC5 p _ eS eK (bv 7) (bv 5) (bv 3) (bv 1) 0]
      simp only [eS, eK, Ex.eval_var, Ex.eval_bv, List.getD_cons_zero, List.getD_cons_succ, hp, pt6]
      push_cast; ring
    rw [hval] at hlt
    have a1 := one_sub_sq_nonneg' hg1
    have a2 := one_sub_sq_nonneg' hg2
    have a3 := one_sub_sq_nonneg' hg3
    have a4 := one_sub_sq_nonneg' hg4
    set Sl := 2 * 5 * S * (1 - γ1 ^ 2) * (1 - γ2 ^ 2) * (1 - γ3 ^ 2) * (1 - γ4 ^ 2) with hSl
    have hSl0 : 0 ≤ Sl := by
      have := mul_nonneg (mul_nonneg (mul_nonneg (mul_nonneg (by linarith : (0:ℝ) ≤ 2 * 5 * S) a1) a2) a3) a4
      exact this
    have hsg : (sig : ℝ) * γ5 ≤ 1 := by
      rcases hsig with hs | hs <;> subst hs <;> push_cast <;> linarith [abs_le.mp hg5]
    have hmul : (sig : ℝ) * (Sl * γ5) ≤ Sl := by
      have := mul_le_mul_of_nonneg_left hsg hSl0
      have e : (sig : ℝ) * (Sl * γ5) = Sl * (sig * γ5) := by ring
      rw [e]; simpa using this
    have key : (sig : ℝ) * In5 x γ1 γ2 γ3 γ4 γ5 - 2 * 5 * Real.sinh x
        = (sig * BoydF345A.SchurAlgebra5.C5 S K γ1 γ2 γ3 γ4 0
            + 10 * (S * ((1 - γ1 * γ1) * ((1 - γ2 * γ2) * ((1 - γ3 * γ3) * (1 - γ4 * γ4))) - 1)))
          + ((sig : ℝ) * (Sl * γ5) - Sl) := by
      rw [In5, hSl]; simp only [← hSdef, ← hKdef]; ring
    rw [key]; linarith
  · right
    obtain ⟨-, hden⟩ := hden
    rw [eG1'] at hden
    obtain ⟨-, hden⟩ := hden
    rw [omB_eval] at hden
    obtain ⟨⟨-, -, hd2⟩, hden⟩ := hden
    rw [eG2' hd2] at hden
    obtain ⟨-, hden⟩ := hden
    rw [omB_eval] at hden
    obtain ⟨⟨-, -, hd3⟩, -⟩ := hden
    have hval : eCap.eval p [] = 4 * (S * ((1 - γ1 * γ1) * ((1 - γ2 * γ2) * (1 - γ3 * γ3)))) := by
      simp only [eCap, Ex.eval_lett, eG1', omB_eval, eG2' hd2, eG3' hd3]
      simp only [eS, Ex.eval_mul, Ex.eval_const, Ex.eval_var, Ex.eval_bv, omB_eval, List.getD_cons_zero,
        List.getD_cons_succ, hp, pt6]
      push_cast; ring
    rw [hval] at hlt
    have e : 4 * Real.sinh x * (1 - γ1 ^ 2) * (1 - γ2 ^ 2) * (1 - γ3 ^ 2)
        = 4 * (S * ((1 - γ1 * γ1) * ((1 - γ2 * γ2) * (1 - γ3 * γ3)))) := by
      rw [hSdef]; ring
    rw [e]; exact hlt

/-- **check5T_sound**: a passing certificate proves T3's `RemBound5`. -/
theorem check5T_sound {sig : ℤ} {x1 x2 lo1 hi1 lo2 hi2 lo3 hi3 lo4 hi4 T : ℚ} {sI kI i1I i2I i3I i4I : Itv}
    {t : BTree} (h : check5T sig x1 x2 sI kI i1I i2I i3I i4I lo1 hi1 lo2 hi2 lo3 hi3 lo4 hi4 T t = true) :
    RemBound5 sig x1 x2 lo1 hi1 lo2 hi2 lo3 hi3 lo4 hi4 T := by
  unfold check5T at h; rw [Bool.and_eq_true] at h
  exact rem5_of_good h.1 (checkTE_sound t _ h.2)

end BoydTeam.T7.Rem5

#print axioms BoydTeam.T7.Rem5.check5T_sound
