import GodelMonodromy.BoydClean.Rows.Search.Prune

namespace BoydClean

open Polynomial

noncomputable section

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

noncomputable def rhoTab (d : ℕ) : ℝ := (pTab d : ℝ) / 2 ^ 30

def rhoOK (d p : ℕ) : Bool :=
  decide (0 < p) && decide (2 * p ^ (2 * d) ≤ 2 ^ (60 * d)) &&
    decide ((p ^ (2 * d)) ^ 3 + (2 ^ (60 * d) - p ^ (2 * d)) * (p ^ (2 * d)) ^ 2
      ≤ (2 ^ (60 * d) - p ^ (2 * d)) ^ 3)

set_option exponentiation.threshold 4000 in
theorem rho_table_ok : (List.range 31).all (fun i => rhoOK (i + 1) (pTab (i + 1))) = true := by
  decide

theorem rho_startup {d p : ℕ} (h : rhoOK d p = true) : StartupOK ((p : ℝ) / 2 ^ 30) d := by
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
  set a : ℝ := ((N - D : ℕ) : ℝ)
  have h2' : (((D ^ 3 + (N - D) * D ^ 2 : ℕ)) : ℝ) ≤ (((N - D) ^ 3 : ℕ) : ℝ) := by
    exact_mod_cast h2
  simp only [Nat.cast_add, Nat.cast_mul, Nat.cast_pow] at h2'
  have e : (a / D) ^ 3 - a / D - 1 = (a ^ 3 - a * (D : ℝ) ^ 2 - (D : ℝ) ^ 3) / (D : ℝ) ^ 3 := by
    field_simp
  have hcub : 0 ≤ (a / D) ^ 3 - a / D - 1 := by
    rw [e]; exact div_nonneg (by linarith) (by positivity)
  have hy := plastic_le_of_cubic (div_nonneg (Nat.cast_nonneg _) hDpos.le) (by linarith)
  refine ⟨by positivity, ?_⟩
  rw [plastic_cube]
  linarith

set_option exponentiation.threshold 4000 in
example : rhoOK 31 (pTab 31 + 2) = false := by decide

theorem rho_ok_tab {d : ℕ} (h1 : 1 ≤ d) (h31 : d ≤ 31) : rhoOK d (pTab d) = true := by
  have h := List.all_eq_true.mp rho_table_ok (d - 1) (List.mem_range.mpr (by omega))
  rwa [show d - 1 + 1 = d by omega] at h

end

end BoydClean
