import GodelMonodromy.BoydTeam.T5.SearchCert

/-!
# T5 / Rho: the start-up check of the search, checked by the Lean kernel; the field `search`

AI-written (Lean team member T5, 12 Dec 2026), unrefereed.

`rigor_search.js` uses the scale `ρ_d = p_d / 2^30` and checks at start-up, in BigInt, that
`y = (2^30/p_d)^{2d} − 1` satisfies `y ≥ 1` and `y³ − y − 1 ≥ 0` (`checkRho`).  The integers
`p_d` (`d = 1 … 31`) are copied from the `"p"` field of the program's state files:
`boyd-cowork/explore/rigor_code/runs/boyd-<d>[.w0].jsonl.state.json` for `d ≤ 27`,
`boyd-cowork/explore/f345_code/search/runs/boyd-<d>.w0.jsonl.state.json` for `d = 28 … 31`
(all workers of a degree carry the same `p`; the program refuses to resume with another `p`).

Here the same check is done by `decide` in the kernel (`rho_table_ok`), and turned into the
hypotheses `hy1`, `hyc` of `BoydAssembly.boyd_of_search` (`rho_startup`).  So the start-up check
is no longer a hypothesis.  The final theorem `search_field` produces the field
`BoydAssembly.RowInputs.search` from `SearchClass d ρ_d` for `d ≤ 31` (equivalently, via
`searchClass_of_cert`, from a Lean-checked certificate and the completeness of the program's list).
-/

namespace BoydTeam.T5

open Polynomial BoydAssembly

/-- `p_d` of the search runs (from the state files, see the module docstring); `0` outside `1 … 31`. -/
def pTab : ℕ → ℕ
  | 1 => 704230344 | 2 => 869575513 | 3 => 932906583 | 4 => 966281323 | 5 => 986876579
  | 6 => 1000850046 | 7 => 1010952066 | 8 => 1018595439 | 9 => 1024580215 | 10 => 1029393344
  | 11 => 1033348171 | 12 => 1036655465 | 13 => 1039462210 | 14 => 1041874039
  | 15 => 1043968818 | 16 => 1045805203 | 17 => 1047428226 | 18 => 1048873027
  | 19 => 1050167434 | 20 => 1051333765 | 21 => 1052390133 | 22 => 1053351389
  | 23 => 1054229824 | 24 => 1055035700 | 25 => 1055777650 | 26 => 1056462989
  | 27 => 1057097960 | 28 => 1057687917 | 29 => 1058237484 | 30 => 1058750670
  | 31 => 1059230973
  | _ => 0

/-- The scale `ρ_d = p_d / 2^30` of the search in degree `d`. -/
noncomputable def rhoTab (d : ℕ) : ℝ := (pTab d : ℝ) / 2 ^ 30

/-- `checkRho` of `rigor_search.js` in natural numbers: with `N = 2^{60d}`, `D = p^{2d}`
(so `y = N/D − 1`): `y ≥ 1 ⇔ 2D ≤ N`, and `y³ − y − 1 ≥ 0 ⇔ D³ + (N−D) D² ≤ (N−D)³`. -/
def rhoOK (d p : ℕ) : Bool :=
  decide (0 < p) && decide (2 * p ^ (2 * d) ≤ 2 ^ (60 * d)) &&
    decide ((p ^ (2 * d)) ^ 3 + (2 ^ (60 * d) - p ^ (2 * d)) * (p ^ (2 * d)) ^ 2
      ≤ (2 ^ (60 * d) - p ^ (2 * d)) ^ 3)

set_option exponentiation.threshold 4000 in
/-- **The start-up check for all `d = 1 … 31`, by kernel evaluation.** -/
theorem rho_table_ok : (List.range 31).all (fun i => rhoOK (i + 1) (pTab (i + 1))) = true := by
  decide

/-- From the natural-number check to the real hypotheses `0 < ρ`, `hy1`, `hyc`. -/
theorem rho_startup {d p : ℕ} (h : rhoOK d p = true) :
    0 < (p : ℝ) / 2 ^ 30 ∧ 1 ≤ (1 / ((p : ℝ) / 2 ^ 30)) ^ (2 * d) - 1 ∧
      0 ≤ ((1 / ((p : ℝ) / 2 ^ 30)) ^ (2 * d) - 1) ^ 3 - ((1 / ((p : ℝ) / 2 ^ 30)) ^ (2 * d) - 1) - 1 := by
  simp only [rhoOK, Bool.and_eq_true, decide_eq_true_eq] at h
  obtain ⟨⟨hp, h1⟩, h2⟩ := h
  set N : ℕ := 2 ^ (60 * d) with hN
  set D : ℕ := p ^ (2 * d) with hD
  have hDpos : (0 : ℝ) < D := by rw [hD]; push_cast; exact pow_pos (by exact_mod_cast hp) _
  have hDN : D ≤ N := by omega
  have hR : (1 / ((p : ℝ) / 2 ^ 30)) ^ (2 * d) - 1 = ((N - D : ℕ) : ℝ) / D := by
    rw [one_div_div, div_pow, Nat.cast_sub hDN, sub_div, div_self hDpos.ne']
    congr 1
    rw [hN, hD]; push_cast
    rw [← pow_mul]; ring_nf
  have hp' : (0 : ℝ) < p := by exact_mod_cast hp
  refine ⟨by positivity, ?_, ?_⟩
  · rw [hR, le_div_iff₀ hDpos, one_mul]
    have : D ≤ N - D := by omega
    exact_mod_cast this
  · rw [hR]
    set a : ℝ := ((N - D : ℕ) : ℝ)
    have h2' : (((D ^ 3 + (N - D) * D ^ 2 : ℕ)) : ℝ) ≤ (((N - D) ^ 3 : ℕ) : ℝ) := by
      exact_mod_cast h2
    simp only [Nat.cast_add, Nat.cast_mul, Nat.cast_pow] at h2'
    have e : (a / D) ^ 3 - a / D - 1 = (a ^ 3 - a * (D : ℝ) ^ 2 - (D : ℝ) ^ 3) / (D : ℝ) ^ 3 := by
      field_simp
    rw [e]
    exact div_nonneg (by linarith) (by positivity)

set_option exponentiation.threshold 4000 in
/-- The check is sharp: `p_31 + 2` fails it (as the program reports, `rhoTight`). -/
example : rhoOK 31 (pTab 31 + 2) = false := by decide

theorem rho_ok_tab {d : ℕ} (h1 : 1 ≤ d) (h31 : d ≤ 31) : rhoOK d (pTab d) = true := by
  have h := List.all_eq_true.mp rho_table_ok (d - 1) (List.mem_range.mpr (by omega))
  rwa [show d - 1 + 1 = d by omega] at h

/-- **The field `BoydAssembly.RowInputs.search`**, from the classification statement
`SearchClass d ρ_d` for each `d = 1 … 31` (the start-up check is proved, not assumed). -/
theorem search_field {θ : ℝ} (hθ : θ ^ 3 = θ + 1)
    (H : ∀ d : ℕ, 1 ≤ d → d ≤ 31 → SearchClass d (rhoTab d)) :
    ∀ d : ℕ, 1 ≤ d → d ≤ 31 → ∃ ρ : ℝ, 0 < ρ ∧ 1 ≤ (1 / ρ) ^ (2 * d) - 1 ∧
      0 ≤ ((1 / ρ) ^ (2 * d) - 1) ^ 3 - ((1 / ρ) ^ (2 * d) - 1) - 1 ∧ SearchOutput θ d ρ := by
  intro d h1 h31
  obtain ⟨hρ, hy1, hyc⟩ := rho_startup (rho_ok_tab h1 h31)
  exact ⟨rhoTab d, hρ, hy1, hyc, searchOutput_of_class hθ hρ hy1 hyc (H d h1 h31)⟩

/-- **The same, from certificates**: for each `d ≤ 31` a list of tagged survivors whose tags
pass `CertOK` (checked by `decide`) and whose list is complete for the search at `ρ_d`
(`SearchComplete`, the program's output — the one trusted statement). -/
theorem search_field_of_certs {θ : ℝ} (hθ : θ ^ 3 = θ + 1)
    (H : ∀ d : ℕ, 1 ≤ d → d ≤ 31 → ∃ cert : List (List ℤ × Tag),
      CertOK d cert = true ∧ SearchComplete d (rhoTab d) (cert.map Prod.fst)) :
    ∀ d : ℕ, 1 ≤ d → d ≤ 31 → ∃ ρ : ℝ, 0 < ρ ∧ 1 ≤ (1 / ρ) ^ (2 * d) - 1 ∧
      0 ≤ ((1 / ρ) ^ (2 * d) - 1) ^ 3 - ((1 / ρ) ^ (2 * d) - 1) - 1 ∧ SearchOutput θ d ρ :=
  search_field hθ fun d h1 h31 =>
    let ⟨cert, hC, hL⟩ := H d h1 h31
    searchClass_of_cert cert hC hL

end BoydTeam.T5

#print axioms BoydTeam.T5.rho_table_ok
#print axioms BoydTeam.T5.rho_startup
#print axioms BoydTeam.T5.search_field
#print axioms BoydTeam.T5.search_field_of_certs
