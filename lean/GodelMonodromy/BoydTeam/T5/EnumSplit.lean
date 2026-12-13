import GodelMonodromy.BoydTeam.T5.Enum

/-!
# T5 / EnumSplit: the kernel search cut into parts (memory)

AI-written (Lean team member T5, 13 Dec 2026), unrefereed.

One `decide +kernel` over the whole tree of degree 7 used 14 GB.  Here the tree is cut at level `j`:
`prefixes d p B j` lists every prefix `[a₁, …, a_j]` that the search reaches, and part `i` is the
check of the subtree below the `i`-th prefix (`partCheck`).  Each part is its own theorem, so the
kernel's memory is released between parts.  `searchClass_of_split` assembles the parts; it uses
only `enumT_complete`, `node_mem` and `searchClass_of_cert`.
-/

namespace BoydTeam.T5

open Polynomial BoydAssembly

/-- All prefixes `[a₁, …, a_j]` reached by the search at level `j`. -/
def prefixes (d p B : ℕ) : ℕ → List (List ℤ)
  | 0 => [[]]
  | j + 1 => (prefixes d p B j).flatMap (fun A => (nodeRange d p B (j + 1) A).map (fun a => A ++ [a]))

/-- The tagged survivors below the prefix `A0` (of length `j`). -/
def certPart (d p B K nMax j : ℕ) (A0 : List ℤ) : List (List ℤ × Tag) :=
  ((enumT d p B K nMax (d - j) (j + 1) A0).map (candOf d)).map (fun e => (e, mkTag nMax d e))

/-- The check of one part. -/
def partCheck (d p B K nMax j : ℕ) (A0 : List ℤ) : Bool := CertOK d (certPart d p B K nMax j A0)

/-- Part `i` (vacuous beyond the number of prefixes). -/
def partOK (d p B K nMax j i : ℕ) : Bool :=
  if i < (prefixes d p B j).length then partCheck d p B K nMax j ((prefixes d p B j).getD i []) else true

theorem take_aList_succ (P : ℤ[X]) {d k : ℕ} (hk1 : 1 ≤ k) (hkd : k ≤ d) :
    (aList P d).take (k - 1) ++ [acoef P d k] = (aList P d).take k := by
  rw [show k = (k - 1) + 1 by omega, List.take_succ]
  congr 1
  simp [aList, List.getElem?_range, show k - 1 < d by omega, show k - 1 + 1 = k by omega]

theorem take_mem_prefixes {P : ℤ[X]} {d p B : ℕ} {s : ℕ → ℤ} (hs : NewtonSeq P d s)
    (hpr : IntPrune ((p : ℝ) / 2 ^ B) s) (hp : 0 < p)
    (ha1 : 2 ≤ d → 0 ≤ acoef P d 1) (had : acoef P d d = 1 ∨ acoef P d d = -1) :
    ∀ j, j ≤ d → (aList P d).take j ∈ prefixes d p B j := by
  intro j
  induction j with
  | zero => intro _; simp [prefixes]
  | succ j ih =>
    intro hj
    rw [prefixes, List.mem_flatMap]
    refine ⟨(aList P d).take j, ih (by omega), List.mem_map.mpr ⟨acoef P d (j + 1), ?_, ?_⟩⟩
    · exact node_mem hs hpr hp (by omega) hj (fun i h1 h2 => aOf_take P d h1 (by omega))
        (fun h1 _ => by rw [show j + 1 = 1 by omega]; exact ha1 (by omega))
        (fun h => by rw [h]; exact had)
    · have := take_aList_succ P (k := j + 1) (by omega) hj
      simpa using this

/-- **Assembly of the parts.**  If every part below the level-`j` prefixes passes, then
`SearchClass d (p/2^B)`. -/
theorem searchClass_of_split {d p B K nMax j N : ℕ} (hd : 1 ≤ d) (hdK : d ≤ K) (hp : 0 < p)
    (hj : j ≤ d) (hN : (prefixes d p B j).length ≤ N)
    (h : ∀ i, i < N → partOK d p B K nMax j i = true) :
    SearchClass d ((p : ℝ) / 2 ^ B) := by
  set cert := (List.range (prefixes d p B j).length).flatMap
    (fun i => certPart d p B K nMax j ((prefixes d p B j).getD i []))
  have hC : CertOK d cert = true := by
    unfold CertOK
    rw [List.all_flatMap, List.all_eq_true]
    intro i hi
    have hi' := List.mem_range.mp hi
    have := h i (by omega)
    unfold partOK partCheck CertOK at this
    rw [if_pos hi'] at this
    exact this
  refine searchClass_of_cert cert hC ?_
  intro P hm hdeg ha1 had s hs hpr
  have h1 : 2 ≤ d → 0 ≤ acoef P d 1 := fun _ => by simpa [acoef, hd] using ha1
  have h2 : acoef P d d = 1 ∨ acoef P d d = -1 := by simpa [acoef] using had
  have hpre := take_mem_prefixes hs hpr hp h1 h2 j hj
  obtain ⟨i, hi, hget⟩ := List.mem_iff_getElem.mp hpre
  have hgetD : (prefixes d p B j).getD i [] = (aList P d).take j := by
    rw [List.getD_eq_getElem _ _ hi, hget]
  have hen := enumT_complete (nMax := nMax) (K := K) hs hpr hp hdK h1 h2 (d - j) (j + 1) (by omega)
    (by omega)
  simp only [Nat.add_sub_cancel] at hen
  rw [List.map_flatMap, List.mem_flatMap]
  refine ⟨i, List.mem_range.mpr hi, ?_⟩
  rw [hgetD, certPart, List.map_map, List.map_map]
  exact List.mem_map.mpr ⟨aList P d, hen, by simp [Function.comp, candOf_aList hm hdeg]⟩

end BoydTeam.T5

#print axioms BoydTeam.T5.searchClass_of_split
