# T6 (AI-only): writes the stage theorem file (all certificates valid + obound on every cell). Text template only.
# usage: python T6_gen_stagethm.py <out.lean> <tag> <stage_T2> <ncerts> <d0> <json_desc>
import sys
out, tag, stage, ncert, d0, desc = sys.argv[1], sys.argv[2], sys.argv[3], int(sys.argv[4]), sys.argv[5], sys.argv[6]
imports = "\n".join(f"import GodelMonodromy.BoydTeam.T6.{tag}.Cert{i}" for i in range(ncert))
valids = ", ".join(f"valid{i}" for i in range(ncert))
s = f'''/-
T6 (AI-only, unrefereed, 13 Dec 2026).  **Stage `{stage}` closed in Lean**: all {ncert} Arb-proved certificates of
`{desc}` (T2's list `CertData.{stage}`) are valid (T4's `CertValid`, from the kernel checks in `{tag}/Chk*.lean`),
hence on every cell the programs' bound `cell_B` (T7's `cellBQstd`) bounds the actual outside sums `sg · O_n` of
every admissible `P` with `k = 2` and `d log house(P) < L0` (`obound`).
-/
{imports}
import GodelMonodromy.BoydTeam.T6.CellB

namespace BoydTeam.T6.{tag}

open BoydTeam.T6 BoydTeam.T6.Raw BoydTeam.T2 BoydTeam.T2.CertData BoydTeam.T7.Region3 Polynomial BoydAssembly

/-- `kap` used for a certificate with this `n`. -/
def kapOf (n : ℕ) : ℕ × ℕ := if n = 1 then kap_{d0}_1 else kap_{d0}_2

/-- Every certificate of the stage is valid. -/
theorem all_valid : ∀ c ∈ {stage}, BoydTeam.T4.CertValid L0R (toCD c R1_{d0} (kapOf c.n)) := by
  intro c hc
  obtain ⟨i, rfl⟩ := List.mem_iff_get.mp hc
  fin_cases i
  exacts [{valids}]

theorem shc_cast (y : ℚ) : ((shcUpQ y : ℚ) : ℝ) = 1 + (y : ℝ) ^ 2 / 6 + (y : ℝ) ^ 4 / 120 + 2 * (y : ℝ) ^ 6 / 5040 := by
  unfold shcUpQ; push_cast; ring

/-- **`obound` for stage `{stage}`**: `sg · O_n(P) ≤ cell_B` on every cell containing `(1/d, log M(P))`. -/
theorem obound {{P : ℤ[X]}} (hP : Admissible P) (hu : IsUnit (P.coeff 0)) (hnr : ¬ Reciprocal P)
    {{β0 : ℂ}} (hβ0 : β0 ∈ rts P) (hmax : ∀ β ∈ rts P, ‖β‖ ≤ ‖β0‖)
    (hL : (P.natDegree : ℝ) * Real.log ‖β0‖ < L0R) (hk : kIn P = 2)
    {{s1 s2 x1 x2 : ℚ}} (hs1 : (s1 : ℝ) ≤ 1 / (P.natDegree : ℝ)) (hs2 : 1 / (P.natDegree : ℝ) ≤ s2)
    (hx1 : (x1 : ℝ) ≤ xOut P) (hx2 : xOut P ≤ x2)
    {{n : ℕ}} (hn1 : 1 ≤ n) {{sg : ℤ}} (hsg : sg = 1 ∨ sg = -1) (hy : (n : ℚ) * L0q * s2 ≤ 1) :
    (sg : ℝ) * BoydTeam.T4.Oout P n ≤ ((cellBQstd {stage} 2 s1 s2 x1 x2 n sg : ℚ) : ℝ) := by
  have hL0 : (0 : ℝ) < L0R := by unfold L0R; norm_num
  have hd : (0 : ℝ) < P.natDegree := by exact_mod_cast natDegree_pos hP
  have hs2p : (0 : ℝ) < s2 := lt_of_lt_of_le (by positivity) hs2
  have hyR : (((n : ℚ) * L0q * s2 : ℚ) : ℝ) = (n : ℝ) * L0R * s2 := by rw [← L0q_cast]; push_cast; ring
  have hy0 : (0 : ℝ) < n * L0R * s2 := by
    have : (0 : ℝ) < n := by exact_mod_cast hn1
    positivity
  have hy1 : (n : ℝ) * L0R * s2 ≤ 1 := by rw [← hyR]; exact_mod_cast hy
  have hshc : Real.sinh (n * L0R * s2) / (n * L0R * s2) ≤ ((shcUpQ ((n : ℚ) * L0q * s2) : ℚ) : ℝ) := by
    rw [shc_cast, hyR]; exact BoydF345A.Elementary.sinh_div_le_up hy0 hy1
  rw [cellBQstd_eq (by decide)]
  apply BoydTeam.T4.obound_of_cell hP hu hnr hL0 hβ0 hmax hL hn1 (sig := (sg : ℝ))
    (by rcases hsg with h | h <;> simp [h]) hs1 hs2 hx1 hx2 hshc
  rcases cellBQ_choice {stage} 2 s1 s2 x1 x2 n sg with h | ⟨c, hc, hcn, hcs, hcd, hle⟩
  · left
    have := (Rat.cast_le (K := ℝ)).mpr h
    push_cast at this
    linarith
  · right
    refine ⟨toCD c R1_{d0} (kapOf c.n), all_valid c hc, hcn, by simp [toCD, hcs], ?_, ?_⟩
    · show s2 * (c.d0 : ℝ) ≤ 1
      exact_mod_cast hcd
    · have := (Rat.cast_le (K := ℝ)).mpr hle
      rw [cornerQ_cast] at this
      rw [hk]
      exact this

end BoydTeam.T6.{tag}

#print axioms BoydTeam.T6.{tag}.all_valid
#print axioms BoydTeam.T6.{tag}.obound
'''
open(out, "w", encoding="utf-8").write(s)
