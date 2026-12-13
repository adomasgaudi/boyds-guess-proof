# K45 (AI-only, 13 Dec 2026).  T6's per-certificate pipeline for the k = 4, 5 stages, with LEAF-LEVEL kernel
# checks: the planner (gen_plan.py, interpreter) records the leaves of the adaptive bisection tree of each condition;
# here every leaf becomes one `decide +kernel` declaration (`cellOKP … = true`, light file), and the tree is rebuilt
# by `bisectP_leaf` / `bisectP_node` / `rangeP_cons` (K45/ProgP.lean) into `rangeOKP cfg FUEL K0 0 (2^K0) = true`.
# The stage file then applies `raw_validP` (K45/SoundP.lean, T6's `raw_valid` for the spread-out program) and the `obound` template (T6_gen_stagethm.py / T2's gen_k3cert.py).
# Transcription only: numbers are copied verbatim from the JSON; a wrong plan can only make a kernel check fail.
#
# usage: python gen_k45.py chk   <TAG>            (writes K45/<TAG>/Chk<i>.lean from plans/<TAG>_<i>.out)
#        python gen_k45.py stage <TAG>            (writes K45/<TAG>.lean: valid<i>, all_valid, obound)
#        python gen_k45.py plan  <TAG> <i>        (writes plans/<TAG>_<i>.lean)
import sys, json, os, re, ast
HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.normpath(os.path.join(HERE, '..', '..', '..', '..', '..'))
CERTS = os.path.join(ROOT, 'boyd-cowork', 'explore', 'f345_code', 'certs')
LEAN = os.path.join(ROOT, 'lean', 'GodelMonodromy', 'BoydTeam', 'K45')
PLANS = os.path.join(HERE, 'plans')
RAD = json.load(open(os.path.join(HERE, 'ann_radii.json')))
K0, FUEL = 3, 20
# tag: (k, T2 list name, json file, d0, index offset of this file inside T2's list)
STAGES = {
    'K4S44': (4, 'k4_44', 'k4_d44_44_M_L.json', 44, 0),
    'K4S49': (4, 'k4_49_53', 'k4_d49_53_f7.json', 49, 0),
    'K4S54': (4, 'k4_54_55', 'k4_d54_55_L.json', 54, 0),
    'K4S56': (4, 'k4_56_60', 'k4_d56_60_L.json', 56, 0),
    'K4S60': (4, 'k4_60_66', 'k4_d60_66_L.json', 60, 0),
    'K4S66': (4, 'k4_66_76', 'k4_d66_76_L.json', 66, 0),
    'K4S76': (4, 'k4_76_95', 'k4_d76_95_L.json', 76, 0),
    'K4S95': (4, 'k4_95_130', 'k4_d95_130_L.json', 95, 0),
    'K4S130': (4, 'k4_130_inf', 'k4_d130_inf_L.json', 130, 0),
    'K5S75': (5, 'k5_75', 'k5_d75_75_M.json', 75, 0),
    'K5S76': (5, 'k5_76_77', 'k5_d76_77_M.json', 76, 0),
    'K5S78': (5, 'k5_78_80', 'k5_d78_80_M.json', 78, 0),
    'K5S81': (5, 'k5_81_84', 'k5_d81_84_L3.json', 81, 0),
    'K5S85': (5, 'k5_85_90', 'k5_d85_90_L3.json', 85, 0),
    'K5S91': (5, 'k5_91_100', 'k5_d91_100_M.json', 91, 0),
    'K5S101': (5, 'k5_101_120', 'k5_d101_120_M.json', 101, 0),
    'K5S121': (5, 'k5_121_160', 'k5_d121_160_L2.json', 121, 0),
    'K5S161': (5, 'k5_161_inf', 'k5_d161_inf_L2.json', 161, 0),
    # annulus certificates of k4_44 (T2's list k4_44 = 24 standard ++ these 10)
    'K4Ann': (4, 'k4_44', 'fc_k4_d44_t.json', 44, 24),
}

def qr(s):
    s = str(s); num, den = (s.split('/') + ['1'])[:2]
    return f"({num}, {den})"

def load(tag):
    k, st, jf, d0, off = STAGES[tag]
    raw = [c for c in json.load(open(os.path.join(CERTS, jf))) if c.get('proved')]
    for c in raw:
        assert int(c['d0']) == d0 and int(c['k']) == k
    return k, st, d0, off, raw

def lit(c):
    cl = ", ".join(f"({q}, {qr(v)})" for q, v in c['c'].items())
    return f"⟨{c['n']}, {c['sig']}, [{cl}], {qr(c['lam'])}, {qr(c['a'])}, {qr(c['w0'])}, {qr(c['w1'])}⟩"

def conds(tag, i, c, d0):
    """(name, light configuration) per condition, in the order of the plan file."""
    n = c['n']
    if c.get('ann'):
        ro, ri = c['ann']
        return [('c0', f"cfgA0L rl{i} (1, 8)"), ('c1', f"cfg1L rl{i} R1_{d0} kap_{d0}_{n} (0, 0)"),
                ('c2', f"cfgA2L rl{i} annR_{RAD[ro]} annL_{RAD[ro]} (1, 8)"),
                ('c3', f"cfgA2L rl{i} annR_{RAD[ri]} annL_{RAD[ri]} (1, 8)")]
    return [('c0', f"cfg0L rl{i} (1, 8)"), ('c1', f"cfg1L rl{i} R1_{d0} kap_{d0}_{n} (0, 0)"),
            ('c2', f"cfg2L rl{i} (1, 8)")]

HDR = ["import GodelMonodromy.BoydTeam.K45.Consts", "import GodelMonodromy.BoydTeam.K45.ProgP",
       "import GodelMonodromy.BoydTeam.K45.AnnLight"]

def plan_file(tag, i):
    k, st, d0, off, raw = load(tag)
    c = raw[i]
    L = HDR + ["", f"namespace BoydTeam.K45.Plan.{tag}", "",
         "open BoydTeam.T6 BoydTeam.T6.Raw BoydTeam.T6.P BoydTeam.K45", "",
         "partial def lv (c : Cfg) (f a k : ℕ) : Option (List (ℕ × ℕ)) :=",
         "  if cellOKP c a k then some [(a, k)] else if f = 0 then none else",
         "  match lv c (f - 1) (2 * a) (k + 1), lv c (f - 1) (2 * a + 1) (k + 1) with",
         "  | some l1, some l2 => some (l1 ++ l2)",
         "  | _, _ => none",
         f"def plan (c : Cfg) : Option (List (ℕ × ℕ)) := ((List.range (2 ^ {K0})).mapM (fun a => lv c {FUEL} a {K0})).map List.flatten",
         "", f"def rl{i} : RawL := {lit(c)}"]
    for nm, cfg in conds(tag, i, c, d0):
        L.append(f'#eval IO.println s!"PLAN {i} {nm} {{plan ({cfg})}}"')
    L += ["", f"end BoydTeam.K45.Plan.{tag}", ""]
    os.makedirs(PLANS, exist_ok=True)
    open(os.path.join(PLANS, f"{tag}_{i}.lean"), 'w', encoding='utf-8').write("\n".join(L))

def read_plan(tag, i):
    out = {}
    for line in open(os.path.join(PLANS, f"{tag}_{i}.out"), encoding='utf-8'):
        m = re.match(r'PLAN (\d+) (c\d) \(some (.*)\)\s*$', line)
        if m:
            out[m.group(2)] = ast.literal_eval(m.group(3))
        elif line.startswith('PLAN'):
            raise SystemExit(f"plan failed: {tag} #{i}: {line[:100]}")
    return out

def tree_term(cf, lname, leaves, a, k, f):
    """Proof term of `bisect cf f a k = true` from the leaf theorems."""
    if (a, k) in leaves:
        return f"(bisectP_leaf (c := {cf}) (a := {a}) (k := {k}) {f} {lname[(a, k)]})"
    if f == 0:
        raise SystemExit("plan deeper than fuel")
    t0 = tree_term(cf, lname, leaves, 2 * a, k + 1, f - 1)
    t1 = tree_term(cf, lname, leaves, 2 * a + 1, k + 1, f - 1)
    return f"(bisectP_node (c := {cf}) (f := {f - 1}) (a := {a}) (k := {k}) {t0} {t1} rfl rfl rfl)"

def chk_file(tag, i):
    k, st, d0, off, raw = load(tag)
    c = raw[i]
    P = read_plan(tag, i)
    NS = f"BoydTeam.K45.{tag}"
    L = [f"/- K45 (AI-only, unrefereed; T6's pipeline, leaf-level).  Kernel checks for certificate #{i} of the JSON file",
         f"of stage `{tag}` (T2 list `{st}`, index {off + i}); data copied verbatim; generated by K45_gen/gen_k45.py from the",
         f"planner output plans/{tag}_{i}.out.  Light imports. -/"] + HDR + ["",
         f"namespace {NS}", "", "open BoydTeam.T6 BoydTeam.T6.Raw BoydTeam.T6.P BoydTeam.K45", "",
         f"def rl{i} : RawL := {lit(c)}"]
    cs = conds(tag, i, c, d0)
    for nm, cfg in cs:
        L.append(f"def {nm}f{i} : Cfg := {cfg}")
    L += ["", "set_option maxRecDepth 100000", "set_option maxHeartbeats 0", "set_option Elab.async false", ""]
    for nm, cfg in cs:
        cf = f"{nm}f{i}"
        leaves = P[nm]
        lname = {}
        for j, (a, kk) in enumerate(leaves):
            lname[(a, kk)] = f"l{nm}_{i}_{j}"
            L.append(f"theorem l{nm}_{i}_{j} : cellOKP {cf} {a} {kk} = true := by decide +kernel")
        ls = set(map(tuple, leaves))
        for s in range(2 ** K0):
            L.append(f"theorem b{nm}_{i}_{s} : bisectP {cf} {FUEL} {s} {K0} = true :=")
            L.append("  " + tree_term(cf, lname, ls, s, K0, FUEL))
        t = "rangeP_nil"
        for s in reversed(range(2 ** K0)):
            t = f"(rangeP_cons (a := {s}) (m := {2 ** K0 - 1 - s}) b{nm}_{i}_{s} {t})"
        L.append(f"theorem r{nm}_{i} : rangeOKP {cf} {FUEL} {K0} 0 (2 ^ {K0}) = true :=")
        L.append(f"  {t}")
        L.append("")
    L += [f"end {NS}", ""]
    os.makedirs(os.path.join(LEAN, tag), exist_ok=True)
    open(os.path.join(LEAN, tag, f"Chk{i}.lean"), 'w', encoding='utf-8').write("\n".join(L))
    return sum(len(P[nm]) for nm, _ in cs)

def stage_file(tag):
    k, st, d0, off, raw = load(tag)
    NS = f"BoydTeam.K45.{tag}"
    N = len(raw)
    ns = sorted(set(c['n'] for c in raw))
    kapOf = " else ".join(f"if n = {m} then kap_{d0}_{m}" for m in ns[:-1]) + f" else kap_{d0}_{ns[-1]}"
    imps = "\n".join(f"import GodelMonodromy.BoydTeam.K45.{tag}.Chk{i}" for i in range(N))
    V = []
    for i, c in enumerate(raw):
        n = c['n']; j = off + i
        V.append(f"""/-- Certificate #{j} of `{st}` (T2's verbatim transcription). -/
def r{i} : CertRaw := {st}.get ⟨{j}, by decide⟩
theorem ok{i} : rawOKB r{i} R1_{d0} kap_{d0}_{n} (1, 8) (0, 0) (1, 8) = true := by decide +kernel
theorem e0_{i} : cfg0 r{i} (1, 8) = c0f{i} := rfl
theorem e1_{i} : cfg1 r{i} R1_{d0} kap_{d0}_{n} (0, 0) = c1f{i} := rfl
theorem e2_{i} : cfg2 r{i} (1, 8) = c2f{i} := rfl
theorem valid{i} : BoydTeam.T4.CertValid L0R (toCD r{i} R1_{d0} kap_{d0}_{n}) :=
  raw_validP L0R r{i} R1_{d0} kap_{d0}_{n} (1, 8) (0, 0) (1, 8) {FUEL} {K0} {FUEL} {K0} {FUEL} {K0} ok{i} side_{d0}_{n}
    (e0_{i} ▸ rc0_{i}) (e1_{i} ▸ rc1_{i}) (e2_{i} ▸ rc2_{i})
""")
    # all_valid over the standard certificates of T2's list (k4_44 also holds the 10 annulus certificates)
    full = 34 if st == 'k4_44' else N
    exs = []
    for j in range(full):
        if j < off or j >= off + N:
            exs.append("(absurd hc2 (by decide))")
        else:
            exs.append(f"valid{j - off}")
    s = f'''/-
K45 (AI-only, unrefereed, 13 Dec 2026; T6's pipeline and template, leaf-level kernel checks).
**Stage `{st}` (row k = {k}): all {N} standard Arb-proved certificates are valid** (T4's `CertValid`, from the
kernel checks in `K45/{tag}/Chk*.lean`), hence on every cell the programs' bound `cell_B` (T7's `cellBQstd`)
bounds the actual outside sums `sg · O_n` of every admissible `P` with `k = {k}` and `d log house(P) < L0` (`obound`).
Generated by `lean-team/K45_gen/gen_k45.py stage {tag}`.
-/
{imps}
import GodelMonodromy.BoydTeam.K45.Side{d0}
import GodelMonodromy.BoydTeam.K45.SoundP
import GodelMonodromy.BoydTeam.T6.CellB
import GodelMonodromy.BoydTeam.T2.CertDataK{k}

namespace {NS}

open BoydTeam.T6 BoydTeam.T6.Raw BoydTeam.T6.P BoydTeam.T2 BoydTeam.T2.CertData BoydTeam.T7.Region3 BoydTeam.K45 Polynomial
  BoydAssembly

set_option maxRecDepth 100000

{"".join(V)}
/-- `kap` used for a certificate with this `n`. -/
def kapOf (n : ℕ) : ℕ × ℕ := {kapOf}

/-- Every standard certificate of the stage is valid. -/
theorem all_valid : ∀ c ∈ stdCerts {st}, BoydTeam.T4.CertValid L0R (toCD c R1_{d0} (kapOf c.n)) := by
  intro c hc
  obtain ⟨hc1, hc2⟩ := List.mem_filter.mp hc
  obtain ⟨i, rfl⟩ := List.mem_iff_get.mp hc1
  fin_cases i
  exacts [{", ".join(exs)}]

theorem shc_cast (y : ℚ) : ((shcUpQ y : ℚ) : ℝ) = 1 + (y : ℝ) ^ 2 / 6 + (y : ℝ) ^ 4 / 120 + 2 * (y : ℝ) ^ 6 / 5040 := by
  unfold shcUpQ; push_cast; ring

/-- **`obound` for stage `{st}`**: `sg · O_n(P) ≤ cell_B` on every cell containing `(1/d, log M(P))`. -/
theorem obound {{P : ℤ[X]}} (hP : Admissible P) (hu : IsUnit (P.coeff 0)) (hnr : ¬ Reciprocal P)
    {{β0 : ℂ}} (hβ0 : β0 ∈ rts P) (hmax : ∀ β ∈ rts P, ‖β‖ ≤ ‖β0‖)
    (hL : (P.natDegree : ℝ) * Real.log ‖β0‖ < L0R) (hk : kIn P = {k})
    {{s1 s2 x1 x2 : ℚ}} (hs1 : (s1 : ℝ) ≤ 1 / (P.natDegree : ℝ)) (hs2 : 1 / (P.natDegree : ℝ) ≤ s2)
    (hx1 : (x1 : ℝ) ≤ xOut P) (hx2 : xOut P ≤ x2)
    {{n : ℕ}} (hn1 : 1 ≤ n) {{sg : ℤ}} (hsg : sg = 1 ∨ sg = -1) (hy : (n : ℚ) * L0q * s2 ≤ 1) :
    (sg : ℝ) * BoydTeam.T4.Oout P n ≤ ((cellBQstd {st} {k} s1 s2 x1 x2 n sg : ℚ) : ℝ) := by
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
  unfold cellBQstd
  apply BoydTeam.T4.obound_of_cell hP hu hnr hL0 hβ0 hmax hL hn1 (sig := (sg : ℝ))
    (by rcases hsg with h | h <;> simp [h]) hs1 hs2 hx1 hx2 hshc
  rcases cellBQ_choice (stdCerts {st}) {k} s1 s2 x1 x2 n sg with h | ⟨c, hc, hcn, hcs, hcd, hle⟩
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

end {NS}

#print axioms {NS}.all_valid
#print axioms {NS}.obound
'''
    open(os.path.join(LEAN, f"{tag}.lean"), 'w', encoding='utf-8').write(s)

def ann_stage_file(tag):
    k, st, d0, off, raw = load(tag)
    NS = f"BoydTeam.K45.{tag}"
    N = len(raw)
    imps = "\n".join(f"import GodelMonodromy.BoydTeam.K45.{tag}.Chk{i}" for i in range(N))
    V = []
    for i, c in enumerate(raw):
        n = c['n']; j = off + i
        ro, ri = c['ann']; a, b = RAD[ro], RAD[ri]
        V.append(f"""/-- Annulus certificate #{j} of `{st}` (T2's verbatim transcription). -/
def r{i} : CertRaw := {st}.get ⟨{j}, by decide⟩
theorem ok{i} : rawOKB r{i} R1_{d0} kap_{d0}_{n} (1, 8) (0, 0) (1, 8) = true := by decide +kernel
theorem an{i} : annOKB r{i} (1, 8) (1, 8) annR_{a} annR_{b} annL_{a} annL_{b} = true := by decide +kernel
theorem e0_{i} : cfgA0 r{i} (1, 8) = c0f{i} := rfl
theorem e1_{i} : cfg1 r{i} R1_{d0} kap_{d0}_{n} (0, 0) = c1f{i} := rfl
theorem e2_{i} : cfgA2 r{i} annR_{a} annL_{a} (1, 8) = c2f{i} := rfl
theorem e3_{i} : cfgA2 r{i} annR_{b} annL_{b} (1, 8) = c3f{i} := rfl
theorem valid{i} : BoydTeam.T4.CertValidAnn L0R (toCD r{i} R1_{d0} kap_{d0}_{n})
    (((annR_{a}).1 : ℝ) / (annR_{a}).2) (((annR_{b}).1 : ℝ) / (annR_{b}).2) :=
  raw_valid_annP L0R r{i} R1_{d0} kap_{d0}_{n} (1, 8) (0, 0) (1, 8) annR_{a} annR_{b} annL_{a} annL_{b}
    {FUEL} {K0} {FUEL} {K0} {FUEL} {K0} {FUEL} {K0} ok{i} an{i} side_{d0}_{n} annLog_{a} annLog_{b}
    (e0_{i} ▸ rc0_{i}) (e1_{i} ▸ rc1_{i}) (e2_{i} ▸ rc2_{i}) (e3_{i} ▸ rc3_{i})
theorem m{i} {{ro ri : QR}} (h : ({st}.get ⟨{j}, by decide⟩).ann = some (ro, ri)) :
    ∃ C : BoydTeam.T4.CertData, BoydTeam.T10b.CertMatch ({st}.get ⟨{j}, by decide⟩) C ∧
      BoydTeam.T4.CertValidAnn ((L0q : ℚ) : ℝ) C ((qv ro : ℚ) : ℝ) ((qv ri : ℚ) : ℝ) := by
  have h' : ({st}.get ⟨{j}, by decide⟩).ann = some (((annR_{a}.1 : ℤ), annR_{a}.2), ((annR_{b}.1 : ℤ), annR_{b}.2)) := rfl
  rw [h'] at h
  simp only [Option.some.injEq, Prod.mk.injEq] at h
  obtain ⟨⟨rfl, rfl⟩, rfl, rfl⟩ := h
  exact ann_of r{i} _ _ valid{i}
""")
    full = 34
    exs = []
    for j in range(full):
        if j < off or j >= off + N:
            exs.append(f"(absurd ((show ({st}.get ⟨{j}, by decide⟩).ann = none from rfl).symm.trans hann).symm (Option.some_ne_none _))")
        else:
            exs.append(f"(m{j - off} hann)")
    s = f'''/-
K45 (AI-only, unrefereed, 13 Dec 2026; T6's pipeline, leaf-level kernel checks; Lemma B variant `AnnGlue.raw_valid_ann`).
**The {N} confinement-annulus certificates of `{st}` (fc_k4_d44_t.json) satisfy Lemma B's conditions** (T4's
`CertValidAnn`: (C0') on `|z| = 1`, (C1), (C2') on both circles of the certificate's own annulus), from the kernel
checks in `K45/{tag}/Chk*.lean`.  `annValid44` and `k4_4448_annValid` have the shape of the field `annValid` of T10b's
`CellsEP` (k = 4, d = 44..48).  Generated by `lean-team/K45_gen/gen_k45.py annstage {tag}`.
-/
{imps}
import GodelMonodromy.BoydTeam.K45.AnnGlue
import GodelMonodromy.BoydTeam.K45.AnnSide
import GodelMonodromy.BoydTeam.K45.Side{d0}
import GodelMonodromy.BoydTeam.T6.CellB
import GodelMonodromy.BoydTeam.T10b.AnnStageP

namespace {NS}

open BoydTeam.T6 BoydTeam.T6.Raw BoydTeam.T6.P BoydTeam.T2 BoydTeam.T2.CertData BoydTeam.K45

set_option maxRecDepth 100000

/-- From the radii as natural pairs to T10b's statement (exact rationals, `L0q`). -/
theorem ann_of (a : CertRaw) (R1 kap : ℕ × ℕ) {{ro ri : ℕ × ℕ}}
    (hv : BoydTeam.T4.CertValidAnn L0R (toCD a R1 kap) ((ro.1 : ℝ) / ro.2) ((ri.1 : ℝ) / ri.2)) :
    ∃ C : BoydTeam.T4.CertData, BoydTeam.T10b.CertMatch a C ∧
      BoydTeam.T4.CertValidAnn ((L0q : ℚ) : ℝ) C ((qv ((ro.1 : ℤ), ro.2) : ℚ) : ℝ) ((qv ((ri.1 : ℤ), ri.2) : ℚ) : ℝ) := by
  refine ⟨toCD a R1 kap, ⟨rfl, rfl, rfl, qR_eq _, qR_eq _, qR_eq _, qR_eq _⟩, ?_⟩
  rw [L0q_cast]
  simpa [qv] using hv

{"".join(V)}
/-- **Lemma B for every annulus certificate of `{st}`** (the standard ones have `ann = none`). -/
theorem annValid44 : ∀ a ∈ {st}, ∀ ro ri : QR, a.ann = some (ro, ri) →
    ∃ C : BoydTeam.T4.CertData, BoydTeam.T10b.CertMatch a C ∧
      BoydTeam.T4.CertValidAnn ((L0q : ℚ) : ℝ) C ((qv ro : ℚ) : ℝ) ((qv ri : ℚ) : ℝ) := by
  intro a ha ro ri hann
  obtain ⟨i, rfl⟩ := List.mem_iff_get.mp ha
  fin_cases i
  exacts [{", ".join(exs)}]

/-- **Field `annValid` of T10b's `CellsEP θ (specsK4.take 5) (certsK4.take 5)`** (stages k = 4, d = 44..48 all use
the same certificate list). -/
theorem k4_4448_annValid : ∀ sp ∈ specsK4.take 5, ∀ a ∈ BoydTeam.T10.certsOf (specsK4.take 5) (certsK4.take 5) sp,
    ∀ ro ri : QR, a.ann = some (ro, ri) →
    ∃ C : BoydTeam.T4.CertData, BoydTeam.T10b.CertMatch a C ∧
      BoydTeam.T4.CertValidAnn ((L0q : ℚ) : ℝ) C ((qv ro : ℚ) : ℝ) ((qv ri : ℚ) : ℝ) := by
  intro sp hsp a ha
  have hc : BoydTeam.T10.certsOf (specsK4.take 5) (certsK4.take 5) sp = {st} := by
    simp only [specsK4, List.take, List.mem_cons, List.not_mem_nil, or_false] at hsp
    rcases hsp with rfl | rfl | rfl | rfl | rfl <;> rfl
  rw [hc] at ha
  exact annValid44 a ha

end {NS}

#print axioms {NS}.annValid44
#print axioms {NS}.k4_4448_annValid
'''
    open(os.path.join(LEAN, f"{tag}.lean"), 'w', encoding='utf-8').write(s)

if __name__ == '__main__':
    cmd, tag = sys.argv[1], sys.argv[2]
    if cmd == 'plan':
        plan_file(tag, int(sys.argv[3]))
    elif cmd == 'chk':
        idx = [int(sys.argv[3])] if len(sys.argv) > 3 else range(len(load(tag)[4]))
        for i in idx:
            print(tag, i, 'leaves', chk_file(tag, i))
    elif cmd == 'stage':
        stage_file(tag)
    elif cmd == 'annstage':
        ann_stage_file(tag)
    elif cmd == 'count':
        print(len(load(tag)[4]))
