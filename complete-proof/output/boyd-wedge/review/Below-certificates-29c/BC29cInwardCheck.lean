import BC29cScalarCheck

/-! Inward strips and the radial tail. The checker bisects the ratio and the depth
itself (the rule of `scalars.py`), so a row stores no cells. -/

namespace BoydClean.BelowCert29c

open BoydClean.Below BoydClean.BelowCert Nine.CircleGrid

/-- One box of a strip, exactly as in `InwardCheck.checkStrip`. -/
def leafOK (r : Row) (a b : ℚ × ℚ) (uL uR yL yR : ℚ) : Bool :=
  decide (r.left ≤ uL ∧ uR ≤ r.upper ∧ 0 < uL ∧ 0 ≤ yL) &&
    (stripGapF r a b (if decide (yL = 0) then some (yR / uL) else none) (decide (c < yL / uR)) yL).positive
      (qspan uL uR) (qspan yL yR)

/-- Depth bisection inside a ratio cell. -/
def stripY (r : Row) (a b : ℚ × ℚ) (uL uR : ℚ) : ℕ → ℚ → ℚ → Bool
  | 0, yL, yR => leafOK r a b uL uR yL yR
  | n + 1, yL, yR => leafOK r a b uL uR yL yR ||
      (stripY r a b uL uR n yL (mid yL yR) && stripY r a b uL uR n (mid yL yR) yR)

/-- Ratio bisection; each ratio cell first tries a depth bisection of depth `dy`. -/
def stripU (r : Row) (a b : ℚ × ℚ) (dy : ℕ) : ℕ → ℚ → ℚ → Bool
  | 0, uL, uR => stripY r a b uL uR dy a.1 b.1
  | n + 1, uL, uR => stripY r a b uL uR dy a.1 b.1 ||
      (stripU r a b dy n uL (mid uL uR) && stripU r a b dy n (mid uL uR) uR)

section
variable {r : Row} {a b : ℚ × ℚ} (hs : Spectral r.width r.tilt)
  (hk : PositiveU (kappaF r) r.left r.upper)
include hs hk

theorem leafOK_sound {uL uR yL yR : ℚ} (h : leafOK r a b uL uR yL yR = true) :
    StripChecked r a b uL uR yL yR := by
  simp only [leafOK, Bool.and_eq_true] at h
  obtain ⟨hbox, hp⟩ := h
  replace hbox := of_decide_eq_true hbox
  have hleft : (r.left : ℝ) ≤ uL := by exact_mod_cast hbox.1
  have hright : (uR : ℝ) ≤ r.upper := by exact_mod_cast hbox.2.1
  apply strip_checked (dropD := decide (yL = 0)) (strong := decide (c < yL / uR)) hs
  · exact_mod_cast hbox.2.2.1
  · exact_mod_cast hbox.2.2.2
  · intro hstrong
    rw [← c_cast]
    exact_mod_cast of_decide_eq_true hstrong
  · exact fun u hu hv => hk u (hleft.trans hu) (hv.trans hright)
  · exact hp

theorem stripY_sound {uL uR : ℚ} : ∀ {n : ℕ} {yL yR : ℚ}, stripY r a b uL uR n yL yR = true →
    StripChecked r a b uL uR yL yR
  | 0, _, _, h => leafOK_sound hs hk h
  | n + 1, _, _, h => by
    simp only [stripY, Bool.or_eq_true, Bool.and_eq_true] at h
    rcases h with h | ⟨h₁, h₂⟩
    · exact leafOK_sound hs hk h
    · exact strip_y_split (stripY_sound h₁) (stripY_sound h₂)

theorem stripU_sound {dy : ℕ} : ∀ {n : ℕ} {uL uR : ℚ}, stripU r a b dy n uL uR = true →
    StripChecked r a b uL uR a.1 b.1
  | 0, _, _, h => stripY_sound hs hk h
  | n + 1, _, _, h => by
    simp only [stripU, Bool.or_eq_true, Bool.and_eq_true] at h
    rcases h with h | ⟨h₁, h₂⟩
    · exact stripY_sound hs hk h
    · exact strip_u_split (stripU_sound h₁) (stripU_sound h₂)
end

def stripsOK (r : Row) (dy du : ℕ) : List (ℚ × ℚ) → Bool
  | a :: b :: caps => stripU r a b dy du r.left r.upper && stripsOK r dy du (b :: caps)
  | _ => true

theorem stripsOK_sound {r : Row} {dy du : ℕ} (hs : Spectral r.width r.tilt)
    (hk : PositiveU (kappaF r) r.left r.upper) :
    ∀ (caps : List (ℚ × ℚ)), stripsOK r dy du caps = true → ∀ i, i + 1 < caps.length →
      StripChecked r (caps[i]?.getD (0, r.F)) (caps[i+1]?.getD (0, r.F)) r.left r.upper
        (caps[i]?.getD (0, r.F)).1 (caps[i+1]?.getD (0, r.F)).1
  | [], _, _, hi => by simp at hi
  | [_], _, _, hi => by simp at hi
  | a :: b :: caps, h, i, hi => by
    simp only [stripsOK, Bool.and_eq_true] at h
    cases i with
    | zero => simpa using stripU_sound hs hk h.1
    | succ i =>
      have hi' : i + 1 < (b :: caps).length := by simpa using hi
      simpa using stripsOK_sound hs hk (b :: caps) h.2 i hi'

/-- Depths 18 (ratio), 12 (depth inside a ratio cell) and 18 (kappa and tail). -/
def inwardOK (r : Row) : Bool :=
  let last := r.grid.getLast?.getD (0, r.F)
  spectralOK r && decide (r.grid.Pairwise (fun a b => a.1 < b.1)) && !r.inwardCaps.isEmpty &&
    autoU (kappaF r) 18 r.left r.upper && autoU (tailGapF r last false) 18 r.left r.upper &&
    autoU (tailGapF r last true) 18 r.left r.upper && decide (0 ≤ last.1 ∧ c < last.1 / r.upper) &&
    stripsOK r 12 18 r.grid

theorem inward_of_check (r : Row) (n : Row) (hn : {r with auxiliary := []} = n)
    (h : inwardOK n = true) : InwardArithmetic r := by
  subst hn
  simp only [inwardOK, Bool.and_eq_true, decide_eq_true_eq, Bool.not_eq_true',
    List.isEmpty_eq_false_iff] at h
  obtain ⟨⟨⟨⟨⟨⟨⟨hs, ho⟩, hne⟩, hk⟩, hI⟩, hS⟩, hlast⟩, hstrips⟩ := h
  obtain ⟨hsp, hl⟩ := spectral_of_ok hs
  have hk' := autoU_sound hk
  refine ⟨ho, hne, ?_, ?_⟩
  · intro u hu i hi
    dsimp only
    intro y
    exact stripsOK_sound hsp hk' _ hstrips i hi u y hu.1 hu.2
  · intro u hu
    apply tail_checked (hl.trans_le hu.1) hu.2
    · exact_mod_cast hlast.1
    · rw [← c_cast]
      exact_mod_cast hlast.2
    · exact autoU_sound hI u hu.1 hu.2
    · exact autoU_sound hS u hu.1 hu.2

end BoydClean.BelowCert29c
