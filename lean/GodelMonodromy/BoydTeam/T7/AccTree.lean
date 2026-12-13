/-
T7 (Lean team, AI-written, 13 Dec 2026, unrefereed).  Acceptance on ADAPTIVE stages (cells split by the program):
the unsplit grid cells and the leaves of the split cells (T10b's `Trees` data).

* `gridSkipB … skip i js`: for every x-cell j ∈ js of s-row i that is NOT in `skip` (the split cells), the cell is accepted.
* `leafAccB … ls`: every leaf (i, j, x1, x2) is accepted, on [s1, s2] of its s-row and [x1, x2].
Soundness: `gridSkipB_sound`, `leafAccB_sound` (Prop `CellAcc` of `Acc3`).
-/
import GodelMonodromy.BoydTeam.T7.Acc3

namespace BoydTeam.T7.Region3

open BoydTeam.T2

def gridSkipB (k : ℕ) (sp : StageSpec) (certs : List CertRaw) (ts : List Task) (skip : List (ℕ × ℕ)) (i : ℕ)
    (js : List ℕ) : Bool :=
  js.all (fun j => decide ((i, j) ∈ skip) ||
    (let c := cellOf k sp i j; cellAccB certs k c.1 c.2.1 c.2.2.1 c.2.2.2 i j ts))

theorem gridSkipB_sound {k : ℕ} {sp : StageSpec} {certs : List CertRaw} {ts : List Task} {skip : List (ℕ × ℕ)}
    {i : ℕ} {js : List ℕ} (h : gridSkipB k sp certs ts skip i js = true) :
    ∀ j ∈ js, (i, j) ∉ skip → CellAcc certs k (cellOf k sp i j).1 (cellOf k sp i j).2.1
      (cellOf k sp i j).2.2.1 (cellOf k sp i j).2.2.2 i j ts := by
  intro j hj hs
  unfold gridSkipB at h
  rw [List.all_eq_true] at h
  have := h j hj
  simp only [Bool.or_eq_true, decide_eq_true_eq] at this
  rcases this with h1 | h1
  · exact absurd h1 hs
  · exact cellAccB_sound h1

/-- Acceptance of a list of leaves `(i, j, x1, x2)`. -/
def leafAccB (k : ℕ) (sp : StageSpec) (certs : List CertRaw) (ts : List Task) (ls : List (ℕ × ℕ × ℚ × ℚ)) : Bool :=
  ls.all (fun l => cellAccB certs k (cellOf k sp l.1 l.2.1).1 (cellOf k sp l.1 l.2.1).2.1 l.2.2.1 l.2.2.2 l.1 l.2.1 ts)

theorem leafAccB_sound {k : ℕ} {sp : StageSpec} {certs : List CertRaw} {ts : List Task} {ls : List (ℕ × ℕ × ℚ × ℚ)}
    (h : leafAccB k sp certs ts ls = true) :
    ∀ l ∈ ls, CellAcc certs k (cellOf k sp l.1 l.2.1).1 (cellOf k sp l.1 l.2.1).2.1 l.2.2.1 l.2.2.2 l.1 l.2.1 ts := by
  intro l hl
  unfold leafAccB at h
  rw [List.all_eq_true] at h
  exact cellAccB_sound (h l hl)

theorem forall_of_append {α : Type} {P : α → Prop} {l1 l2 : List α} (h1 : ∀ a ∈ l1, P a) (h2 : ∀ a ∈ l2, P a) :
    ∀ a ∈ l1 ++ l2, P a := by
  intro a ha; rcases List.mem_append.mp ha with h | h
  · exact h1 a h
  · exact h2 a h

end BoydTeam.T7.Region3
