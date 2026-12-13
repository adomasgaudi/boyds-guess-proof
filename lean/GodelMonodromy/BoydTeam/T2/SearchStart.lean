import GodelMonodromy.BoydAssembly

/-!
# T2: the start-up check of the exact search (`hy1`, `hyc`), in the Lean kernel (AI-only, unrefereed, 13 Dec 2026)

`rigor_search.js` uses `ρ = p / 2^30` with an integer `p` per degree `n`, and checks at start-up (BigInt,
`checkRho`): with `yn = 2^(60 n) − p^(2n)`, `yd = p^(2n)`, `yn ≥ yd` and `yn³ − yn yd² − yd³ ≥ 0`, i.e. for
`y = (1/ρ)^(2n) − 1`: `y ≥ 1` and `y³ − y − 1 ≥ 0` (these are `hy1`, `hyc` of `BoydAssembly.boyd_of_search`).

The `p` values are read from the run state files (field `"p"`): `boyd-explore/rigor_code/runs/boyd-<n>.jsonl.state.json`
(n = 1..21) and `boyd-<n>.w0.jsonl.state.json` (n = 22..27 there, n = 28..31 in `f345_code/search/runs/`).  The
program computes `p` with floating point, but only the exact check matters; it is redone here by `decide`
(kernel, GMP-accelerated `Nat` arithmetic).  `searchP_check` checks all 31 degrees.

`search_of_output`: the `search` field of `BoydAssembly.RowInputs` follows from `SearchOutput θ d (rhoD d)` alone.
-/

namespace BoydTeam.T2

open BoydAssembly

noncomputable section

/-- `p` of `rigor_search.js` for degree `n` (Boyd mode, `BB = 30`), from the runs' state files. -/
def searchP : ℕ → ℕ
  | 1 => 704230344 | 2 => 869575513 | 3 => 932906583 | 4 => 966281323 | 5 => 986876579
  | 6 => 1000850046 | 7 => 1010952066 | 8 => 1018595439 | 9 => 1024580215 | 10 => 1029393344
  | 11 => 1033348171 | 12 => 1036655465 | 13 => 1039462210 | 14 => 1041874039 | 15 => 1043968818
  | 16 => 1045805203 | 17 => 1047428226 | 18 => 1048873027 | 19 => 1050167434 | 20 => 1051333765
  | 21 => 1052390133 | 22 => 1053351389 | 23 => 1054229824 | 24 => 1055035700 | 25 => 1055777650
  | 26 => 1056462989 | 27 => 1057097960 | 28 => 1057687917 | 29 => 1058237484 | 30 => 1058750670
  | 31 => 1059230973
  | _ => 1

/-- `checkRho` of `rigor_search.js`, exactly. -/
def checkRho (n p : ℕ) : Bool :=
  let yd := p ^ (2 * n)
  let yn := 2 ^ (60 * n) - yd
  decide (0 < p) && decide (yd ≤ yn) && decide (yn * yd * yd + yd * yd * yd ≤ yn * yn * yn)

set_option exponentiation.threshold 4000 in
/-- **The start-up check passes for every degree 1..31** (kernel computation). -/
theorem searchP_check : (List.range 31).all (fun i => checkRho (i + 1) (searchP (i + 1))) = true := by
  decide

/-- `ρ_d = p_d / 2^30`. -/
def rhoD (d : ℕ) : ℝ := (searchP d : ℝ) / 2 ^ 30

/-- The exact check gives `hy1` and `hyc` for `ρ = p / 2^30`. -/
theorem startup_of_check {n p : ℕ} (h : checkRho n p = true) :
    0 < (p : ℝ) / 2 ^ 30 ∧ 1 ≤ (1 / ((p : ℝ) / 2 ^ 30)) ^ (2 * n) - 1 ∧
      0 ≤ ((1 / ((p : ℝ) / 2 ^ 30)) ^ (2 * n) - 1) ^ 3 - ((1 / ((p : ℝ) / 2 ^ 30)) ^ (2 * n) - 1) - 1 := by
  simp only [checkRho, Bool.and_eq_true, decide_eq_true_eq] at h
  obtain ⟨⟨hp, h1⟩, h2⟩ := h
  set B := p ^ (2 * n) with hB
  set A := 2 ^ (60 * n) with hA
  have hBpos : 0 < B := pow_pos hp _
  have hAB : B ≤ A := le_trans h1 (Nat.sub_le _ _)
  have hpR : (0 : ℝ) < p := by exact_mod_cast hp
  have hBR : (0 : ℝ) < (B : ℝ) := by exact_mod_cast hBpos
  -- (1/ρ)^(2n) = A / B
  have hpow : (1 / ((p : ℝ) / 2 ^ 30)) ^ (2 * n) = (A : ℝ) / B := by
    rw [hA, hB]; push_cast
    rw [one_div_div, div_pow, ← pow_mul]
    congr 1; ring_nf
  have hyn : ((A - B : ℕ) : ℝ) = (A : ℝ) - B := by push_cast [hAB]; ring
  -- y = (A - B) / B
  have hy : (A : ℝ) / B - 1 = ((A - B : ℕ) : ℝ) / B := by rw [hyn]; field_simp
  refine ⟨div_pos hpR (by positivity), ?_, ?_⟩
  · rw [hpow, hy, le_div_iff₀ hBR, one_mul]; exact_mod_cast h1
  · rw [hpow, hy]
    have h2R : ((A - B : ℕ) : ℝ) * B * B + (B : ℝ) * B * B ≤
        ((A - B : ℕ) : ℝ) * ((A - B : ℕ) : ℝ) * ((A - B : ℕ) : ℝ) := by
      exact_mod_cast h2
    set Y := ((A - B : ℕ) : ℝ)
    have e : (Y / B) ^ 3 - Y / B - 1 = (Y * Y * Y - (Y * B * B + (B : ℝ) * B * B)) / (B : ℝ) ^ 3 := by
      field_simp
      ring
    rw [e]
    exact div_nonneg (by linarith) (by positivity)

/-- **`hy1`, `hyc` for every degree 1..31**, with `ρ = rhoD d`. -/
theorem search_startup (d : ℕ) (h1 : 1 ≤ d) (h31 : d ≤ 31) :
    0 < rhoD d ∧ 1 ≤ (1 / rhoD d) ^ (2 * d) - 1 ∧
      0 ≤ ((1 / rhoD d) ^ (2 * d) - 1) ^ 3 - ((1 / rhoD d) ^ (2 * d) - 1) - 1 := by
  have h := List.all_eq_true.mp searchP_check (d - 1) (List.mem_range.mpr (by omega))
  rw [show d - 1 + 1 = d by omega] at h
  exact startup_of_check h

/-- **The `search` field of `BoydAssembly.RowInputs` from the search output alone**: only
`SearchOutput θ d ρ_d` (enumeration + classification at the program's `ρ_d = p_d/2^30`) remains a hypothesis. -/
theorem search_of_output {θ : ℝ} (H : ∀ d : ℕ, 1 ≤ d → d ≤ 31 → SearchOutput θ d (rhoD d)) :
    ∀ d : ℕ, 1 ≤ d → d ≤ 31 → ∃ ρ : ℝ, 0 < ρ ∧ 1 ≤ (1 / ρ) ^ (2 * d) - 1 ∧
      0 ≤ ((1 / ρ) ^ (2 * d) - 1) ^ 3 - ((1 / ρ) ^ (2 * d) - 1) - 1 ∧ SearchOutput θ d ρ := by
  intro d h1 h31
  obtain ⟨a, b, c⟩ := search_startup d h1 h31
  exact ⟨rhoD d, a, b, c, H d h1 h31⟩

end

end BoydTeam.T2

#print axioms BoydTeam.T2.searchP_check
#print axioms BoydTeam.T2.search_startup
#print axioms BoydTeam.T2.search_of_output
