# K45 (AI-only): writes K45/K45Done.lean, the bridge from the landed stage theorems `K45.<TAG>.obound` to T10b's
# row fields: `k4_4448_obound` (field `obound` of `CellsEP θ (specsK4.take 5) (certsK4.take 5)`), and for the other
# stages `OBoundOn` + the lists `k4DoneO`, `k5DoneO` with `k4_doneO`, `k5_doneO` (shape of T2's `k3_doneO`).
# usage: python gen_done.py [TAG ...]   (default: every tag with logs/<TAG>.stage_ok)
import os, sys
HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.normpath(os.path.join(HERE, '..', '..', '..', '..', '..'))
LEAN = os.path.join(ROOT, 'lean', 'GodelMonodromy', 'BoydTeam', 'K45')
# tag -> (k, index in specsKk, T2 list, d0)
IDX = {'K4S49': (4, 5, 'k4_49_53', 49), 'K4S54': (4, 6, 'k4_54_55', 54), 'K4S56': (4, 7, 'k4_56_60', 56),
       'K4S60': (4, 8, 'k4_60_66', 60), 'K4S66': (4, 9, 'k4_66_76', 66), 'K4S76': (4, 10, 'k4_76_95', 76),
       'K4S95': (4, 11, 'k4_95_130', 95), 'K4S130': (4, 12, 'k4_130_inf', 130),
       'K5S75': (5, 0, 'k5_75', 75), 'K5S76': (5, 1, 'k5_76_77', 76), 'K5S78': (5, 2, 'k5_78_80', 78),
       'K5S81': (5, 3, 'k5_81_84', 81), 'K5S85': (5, 4, 'k5_85_90', 85), 'K5S91': (5, 5, 'k5_91_100', 91),
       'K5S101': (5, 6, 'k5_101_120', 101), 'K5S121': (5, 7, 'k5_121_160', 121), 'K5S161': (5, 8, 'k5_161_inf', 161)}
tags = sys.argv[1:] or [t for t in ['K4S44'] + list(IDX) if os.path.exists(os.path.join(HERE, 'logs', f'{t}.stage_ok'))]
def specs(k): return 'specsK4.drop 5' if k == 4 else 'specsK5'
def certs(k): return 'certsK4.drop 5' if k == 4 else 'certsK5'
imps = "\n".join(f"import GodelMonodromy.BoydTeam.K45.{t}" for t in tags)
B = []
for t in tags:
    if t == 'K4S44':
        B.append('''/-- **Field `obound` of `T10b.CellsEP θ (specsK4.take 5) (certsK4.take 5)`** (k = 4, d = 44..48): the five stage
lists are the same certificates (`k4_45 … k4_48` equal `k4_44` by `rfl`), all kernel-checked in `K45.K4S44`. -/
theorem k4_4448_obound {θ : ℝ} (hθ : θ ^ 3 = θ + 1) (Ts : StageSpec → ℕ → ℕ → SplitTree) :
    ∀ sp ∈ specsK4.take 5, ∀ P : ℤ[X], Admissible P → IsUnit (P.coeff 0) → ¬ Reciprocal P → kIn P = 4 →
      ¬ BoydIneq θ P → ∀ c, progMem 4 sp.slo sp.shi sp.ns sp.nx (Ts sp) c →
        (c.s1 : ℝ) ≤ 1 / (P.natDegree : ℝ) → 1 / (P.natDegree : ℝ) ≤ c.s2 →
        (c.x1 : ℝ) ≤ xOut P → xOut P ≤ c.x2 →
        ∀ n, 1 ≤ n → n ≤ 4 → ∀ sg : ℤ, (sg = 1 ∨ sg = -1) →
          (sg : ℝ) * BoydTeam.T4.Oout P n ≤ progBQ 4 (specsK4.take 5) (certsK4.take 5) sp c n sg := by
  intro sp hsp P hP hu hr hk hB c hc a1 a2 a3 a4 n hn1 hn4 sg hsg
  obtain ⟨β0, hβ0, hmax, hL⟩ := L_lt_of_not_boyd hθ hP hu hB
  have hL' : (P.natDegree : ℝ) * Real.log ‖β0‖ < BoydTeam.T6.Raw.L0R := by
    rw [← BoydTeam.T6.Raw.L0q_cast]; exact hL
  have hsp' := hsp
  simp only [specsK4, List.take, List.mem_cons, List.not_mem_nil, or_false] at hsp'
  have hsh : sp.slo ≤ sp.shi ∧ sp.shi ≤ 1 / 44 := by
    rcases hsp' with rfl | rfl | rfl | rfl | rfl <;> norm_num [StageSpec.slo, StageSpec.shi, progSpec]
  have hs2 : c.s2 ≤ 1 / 44 := le_trans (s2_le_shi hc hsh.1) hsh.2
  have key := K4S44.obound hP hu hr hβ0 hmax hL' hk a1 a2 a3 a4 hn1 hsg (nL0s2_le5 (by omega) hs2)
  have hcs : certsOf (specsK4.take 5) (certsK4.take 5) sp = k4_44 := by
    rcases hsp' with rfl | rfl | rfl | rfl | rfl <;> rfl
  unfold progBQ
  rw [hcs]
  exact key
''')
        continue
    k, ix, st, d0 = IDX[t]
    sp = f"k{k}sp{d0}"
    B.append(f'''/-- Stage `{st}` (`specsK{k}[{ix}]`). -/
def {sp} : StageSpec := specsK{k}.getD {ix} ⟨1, none, 1, 1⟩

theorem {sp}_mem : {sp} ∈ {specs(k)} := by simp [{sp}, specsK{k}]

/-- **Stage `{st}`: the certificate bounds on the actual outside sums** (all certificates kernel-checked, `K45.{t}`). -/
theorem k{k}_{d0}_obound {{θ : ℝ}} (hθ : θ ^ 3 = θ + 1) (Ts : StageSpec → ℕ → ℕ → SplitTree) :
    OBoundOn θ {k} ({specs(k)}) ({certs(k)}) Ts {sp} := by
  intro P hP hu hr hk hB c hc a1 a2 a3 a4 n hn1 hnk sg hsg
  obtain ⟨β0, hβ0, hmax, hL⟩ := L_lt_of_not_boyd hθ hP hu hB
  have hL' : (P.natDegree : ℝ) * Real.log ‖β0‖ < BoydTeam.T6.Raw.L0R := by
    rw [← BoydTeam.T6.Raw.L0q_cast]; exact hL
  have hs2 : c.s2 ≤ 1 / 44 := by
    have := s2_le_shi hc (by simp [{sp}, specsK{k}, StageSpec.slo, StageSpec.shi, progSpec]; norm_num)
    have h' : c.s2 ≤ 1 / {d0} := by simpa [{sp}, specsK{k}, StageSpec.shi, progSpec] using this
    linarith
  have key := {t}.obound hP hu hr hβ0 hmax hL' hk a1 a2 a3 a4 hn1 hsg (nL0s2_le5 (by omega) hs2)
  have hcs : certsOf ({specs(k)}) ({certs(k)}) {sp} = {st} := by rfl
  unfold progBQ
  rw [hcs]
  exact key
''')
done = {4: [], 5: []}
for t in tags:
    if t in IDX: done[IDX[t][0]].append(t)
for k in (4, 5):
    L = done[k]
    sps = ", ".join(f"k{k}sp{IDX[t][3]}" for t in L)
    if L:
        cases = "\n".join(f"  · exact k{k}_{IDX[t][3]}_obound hθ Ts" for t in L)
        pre = "  rcases hsp with " + " | ".join(["rfl"] * len(L)) if len(L) > 1 else "  subst hsp"
        B.append(f'''/-- The stages of row k = {k} whose certificate bounds are kernel-checked (K45). -/
def k{k}DoneO : List StageSpec := [{sps}]

/-- **`obound` of row k = {k} on every stage of `k{k}DoneO`.** -/
theorem k{k}_doneO {{θ : ℝ}} (hθ : θ ^ 3 = θ + 1) :
    ∀ Ts, ∀ sp ∈ k{k}DoneO, OBoundOn θ {k} ({specs(k)}) ({certs(k)}) Ts sp := by
  intro Ts sp hsp
  simp only [k{k}DoneO, List.mem_cons, List.not_mem_nil, or_false] at hsp
{pre}
{cases if len(L) > 1 else "  exact k%d_%d_obound hθ Ts" % (k, IDX[L[0]][3])}
''')
    else:
        B.append(f'''def k{k}DoneO : List StageSpec := []

theorem k{k}_doneO {{θ : ℝ}} (_hθ : θ ^ 3 = θ + 1) :
    ∀ Ts, ∀ sp ∈ k{k}DoneO, OBoundOn θ {k} ({specs(k)}) ({certs(k)}) Ts sp := by
  intro Ts sp hsp; simp [k{k}DoneO] at hsp
''')
s = f'''/-
K45 (AI-only, unrefereed, 13 Dec 2026).  Rows k = 4, 5: stages whose certificate bounds are kernel-checked (T6's
pipeline, `K45.<TAG>.obound`), in the shapes T10b needs (as T2's `K3Done` for k = 3):
* `k4_4448_obound`: field `obound` of `T10b.CellsEP θ (specsK4.take 5) (certsK4.take 5)` (if K4S44 has landed);
* `k4DoneO`/`k4_doneO`, `k5DoneO`/`k5_doneO`: the `doneO` lists of `CellsKB θ 4 (specsK4.drop 5) (certsK4.drop 5) …`
  and `CellsKB θ 5 specsK5 certsK5 …`.
`n · L0 · s2 ≤ 1` holds because `n ≤ 5` and `s2 ≤ 1/44`.  Generated by `lean-team/K45_gen/gen_done.py`.
Landed stages included: {", ".join(tags) or "none"}.
-/
import GodelMonodromy.BoydTeam.T10b.AnnStageP
import GodelMonodromy.BoydTeam.T10b.RowsB
{imps}

namespace BoydTeam.K45

open Polynomial BoydAssembly BoydTeam.T2 BoydTeam.T2.CertData BoydTeam.T10 BoydTeam.T10b

/-- `n · L0 · s2 ≤ 1` for `n ≤ 5`, `s2 ≤ 1/44`. -/
theorem nL0s2_le5 {{n : ℕ}} {{s2 : ℚ}} (hn : n ≤ 5) (hs : s2 ≤ 1 / 44) : (n : ℚ) * L0q * s2 ≤ 1 := by
  have hn' : (n : ℚ) ≤ 5 := by exact_mod_cast hn
  have hn0 : (0 : ℚ) ≤ n := Nat.cast_nonneg n
  unfold L0q
  rcases le_total s2 0 with h0 | h0
  · nlinarith
  · nlinarith

{"".join(B)}
end BoydTeam.K45

#print axioms BoydTeam.K45.k4_doneO
#print axioms BoydTeam.K45.k5_doneO
''' + ("#print axioms BoydTeam.K45.k4_4448_obound\n" if 'K4S44' in tags else "")
open(os.path.join(LEAN, 'K45Done.lean'), 'w', encoding='utf-8').write(s)
print("K45Done:", tags)
