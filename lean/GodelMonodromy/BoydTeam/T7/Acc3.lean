/-
T7 (Lean team, AI-written, 12 Dec 2026, unrefereed).  Per-cell acceptance of the region check
(`spec_region.cell_ok` on the uniform grid), as a Boolean the kernel can evaluate, and its meaning.

For a cell with bounds B(n, sig) = `cellBQ`, sh = R(sinh_up(x2)), T(m, sig) = m − B(m, sig) − 2 m sh and the
program's remainder rem(m, sig) (0 for m = 1 and for m = 2, sig = +1; (x2/2)·Bmax_1² for m = 2, sig = −1;
`crudeQ m Bmax` for m ≥ 3), `cellAccB … ts` says:
  4 sh < 1,  or for every m ≤ k and sig = ±1:  rem < T,  or  (m ≥ 3, T > 0 and the B&B task of (cell, m, sig) is in
  the list `ts`).
`cellAccB_sound` turns this into the Prop `CellAcc`; `stageAccB_sound` does it for all cells of a stage.
Together with a proof that every task of `ts` satisfies `RemBound3` (e.g. `K3S10.All.all_ok`), this gives, at
every cell, one of the three modes skip / direct / bb of `BoydF345Chain.Mode` (via T3's `datum_mode_direct` and
`datum_bb3`).
-/
import GodelMonodromy.BoydTeam.T7.Region3

namespace BoydTeam.T7.Region3

open BoydTeam.T2

deriving instance DecidableEq for Task

/-- sh = R(sinh_up(x2)). -/
def shQ (x2 : ℚ) : ℚ := Rup (sinhUpQ x2)

/-- Bmax_n = max(B(n, +), B(n, −)), n = 1..k. -/
def bmaxQ (certs : List CertRaw) (k : ℕ) (s1 s2 x1 x2 : ℚ) : List ℚ :=
  (List.range k).map (fun n => qmax (cellBQ certs k s1 s2 x1 x2 (n + 1) 1) (cellBQ certs k s1 s2 x1 x2 (n + 1) (-1)))

/-- T(m, sig) = m − B(m, sig) − 2 m sh. -/
def TQ (certs : List CertRaw) (k : ℕ) (s1 s2 x1 x2 : ℚ) (m : ℕ) (sg : ℤ) : ℚ :=
  m - cellBQ certs k s1 s2 x1 x2 m sg - 2 * m * shQ x2

/-- The program's remainder. -/
def remQ (certs : List CertRaw) (k : ℕ) (s1 s2 x1 x2 : ℚ) (m : ℕ) (sg : ℤ) : ℚ :=
  if m = 1 ∨ (m = 2 ∧ sg = 1) then 0 else
    if m = 2 then x2 / 2 * ((bmaxQ certs k s1 s2 x1 x2).getD 0 0) ^ 2
    else crudeQ m ((bmaxQ certs k s1 s2 x1 x2).take (m - 1))

/-- The B&B task of (cell (i, j), m, sig), with the I-box I_n ∈ [−B(n, +), B(n, −)], n < m. -/
def taskOf (certs : List CertRaw) (k : ℕ) (s1 s2 x1 x2 : ℚ) (i j m : ℕ) (sg : ℤ) : Task :=
  ⟨i, j, m, sg, x1, x2, (List.range (m - 1)).map (fun n => -(cellBQ certs k s1 s2 x1 x2 (n + 1) 1)),
    (List.range (m - 1)).map (fun n => cellBQ certs k s1 s2 x1 x2 (n + 1) (-1)), TQ certs k s1 s2 x1 x2 m sg⟩

/-- Acceptance of one cell (Boolean). -/
def cellAccB (certs : List CertRaw) (k : ℕ) (s1 s2 x1 x2 : ℚ) (i j : ℕ) (ts : List Task) : Bool :=
  decide (4 * shQ x2 < 1) ||
  (List.range k).all (fun m0 => [(1 : ℤ), -1].all (fun sg =>
    decide (remQ certs k s1 s2 x1 x2 (m0 + 1) sg < TQ certs k s1 s2 x1 x2 (m0 + 1) sg) ||
    (decide (3 ≤ m0 + 1) && decide (0 < TQ certs k s1 s2 x1 x2 (m0 + 1) sg) &&
      decide (taskOf certs k s1 s2 x1 x2 i j (m0 + 1) sg ∈ ts))))

/-- Acceptance of one cell (Prop). -/
def CellAcc (certs : List CertRaw) (k : ℕ) (s1 s2 x1 x2 : ℚ) (i j : ℕ) (ts : List Task) : Prop :=
  4 * shQ x2 < 1 ∨
  ∀ m, 1 ≤ m → m ≤ k → ∀ sg : ℤ, (sg = 1 ∨ sg = -1) →
    remQ certs k s1 s2 x1 x2 m sg < TQ certs k s1 s2 x1 x2 m sg ∨
    (3 ≤ m ∧ 0 < TQ certs k s1 s2 x1 x2 m sg ∧ taskOf certs k s1 s2 x1 x2 i j m sg ∈ ts)

theorem cellAccB_sound {certs : List CertRaw} {k : ℕ} {s1 s2 x1 x2 : ℚ} {i j : ℕ} {ts : List Task}
    (h : cellAccB certs k s1 s2 x1 x2 i j ts = true) : CellAcc certs k s1 s2 x1 x2 i j ts := by
  unfold cellAccB at h
  simp only [Bool.or_eq_true, decide_eq_true_eq, List.all_eq_true, List.mem_range, List.mem_cons,
    List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq, Bool.and_eq_true] at h
  rcases h with h | h
  · exact Or.inl h
  · right
    intro m hm1 hmk sg hsg
    obtain ⟨m0, rfl⟩ : ∃ m0, m = m0 + 1 := ⟨m - 1, by omega⟩
    have := h m0 (by omega)
    rcases hsg with rfl | rfl
    · rcases this.1 with h' | ⟨⟨h1, h2⟩, h3⟩
      · exact Or.inl h'
      · exact Or.inr ⟨h1, h2, h3⟩
    · rcases this.2 with h' | ⟨⟨h1, h2⟩, h3⟩
      · exact Or.inl h'
      · exact Or.inr ⟨h1, h2, h3⟩

/-- The cell (i, j) of a stage, exactly as `spec_region.region`: s-cell i of ns, x-cell j of nx over
[0, L0 (1 − k s1)]. -/
def cellOf (k : ℕ) (sp : StageSpec) (i j : ℕ) : ℚ × ℚ × ℚ × ℚ :=
  let s1 := sp.slo + (sp.shi - sp.slo) * i / sp.ns
  let s2 := sp.slo + (sp.shi - sp.slo) * (i + 1) / sp.ns
  let xtop := L0q * (1 - k * s1)
  (s1, s2, xtop * j / sp.nx, xtop * (j + 1) / sp.nx)

/-- Acceptance of every cell of a stage (Boolean). -/
def stageAccB (k : ℕ) (sp : StageSpec) (certs : List CertRaw) (ts : List Task) : Bool :=
  (List.range sp.ns).all (fun i => (List.range sp.nx).all (fun j =>
    let c := cellOf k sp i j
    cellAccB certs k c.1 c.2.1 c.2.2.1 c.2.2.2 i j ts))

theorem stageAccB_sound {k : ℕ} {sp : StageSpec} {certs : List CertRaw} {ts : List Task}
    (h : stageAccB k sp certs ts = true) :
    ∀ i < sp.ns, ∀ j < sp.nx, CellAcc certs k (cellOf k sp i j).1 (cellOf k sp i j).2.1
      (cellOf k sp i j).2.2.1 (cellOf k sp i j).2.2.2 i j ts := by
  intro i hi j hj
  unfold stageAccB at h
  simp only [List.all_eq_true, List.mem_range] at h
  exact cellAccB_sound (h i hi j hj)

/-- Acceptance of the cells j ∈ js of s-row i (Boolean; for splitting the kernel work into chunks). -/
def rowAccB (k : ℕ) (sp : StageSpec) (certs : List CertRaw) (ts : List Task) (i : ℕ) (js : List ℕ) : Bool :=
  js.all (fun j => let c := cellOf k sp i j; cellAccB certs k c.1 c.2.1 c.2.2.1 c.2.2.2 i j ts)

theorem rowAccB_sound {k : ℕ} {sp : StageSpec} {certs : List CertRaw} {ts : List Task} {i : ℕ} {js : List ℕ}
    (h : rowAccB k sp certs ts i js = true) :
    ∀ j ∈ js, CellAcc certs k (cellOf k sp i j).1 (cellOf k sp i j).2.1
      (cellOf k sp i j).2.2.1 (cellOf k sp i j).2.2.2 i j ts := by
  intro j hj
  unfold rowAccB at h
  rw [List.all_eq_true] at h
  exact cellAccB_sound (h j hj)

/-- Chunks of width w cover [0, w·c). -/
theorem chunks_cover {P : ℕ → Prop} (w c : ℕ) (h : ∀ q < c, ∀ j ∈ List.range' (w * q) w, P j) :
    ∀ j < w * c, P j := by
  intro j hj
  have hw : 0 < w := by
    rcases Nat.eq_zero_or_pos w with h0 | h0
    · subst h0; simp at hj
    · exact h0
  refine h (j / w) ((Nat.div_lt_iff_lt_mul hw).mpr (by rw [mul_comm]; exact hj)) j ?_
  rw [List.mem_range']
  refine ⟨j % w, Nat.mod_lt _ hw, ?_⟩
  rw [one_mul, Nat.div_add_mod]

end BoydTeam.T7.Region3
