# T6 (AI-only): text generator for one stage's Lean files.  Transcription only: every number is copied as the
# string "num/den" of the JSON file (split at "/"), no arithmetic on certificate data.
# usage: python T6_gen_stage.py <outdir> <json> <stage_name_T2> <tag> <R1> <kap_prefix> <side_prefix> [only_proved]
import sys, json
outdir, jf, stage, tag, R1, kapp, sidep = sys.argv[1:8]
raw = json.load(open(jf))
if len(sys.argv) > 8 and sys.argv[8] == 'only': raw = [c for c in raw if c.get('proved')]
FINE = set(int(x) for x in sys.argv[9].split(',')) if len(sys.argv) > 9 else set()
def qr(s):
    s = str(s); num, den = (s.split('/') + ['1'])[:2]
    return f"({num}, {den})"
def conds(i, kap):
    k0, k1 = (7, 8) if i in FINE else (5, 6)   # finer start grid for heavy certificates (memory per declaration)
    return [("c0", f"(cfg0L rl{i} (1, 8))", 14, k0, 1), ("c1", f"(cfg1L rl{i} {R1} {kap} (0, 0))", 14, k1, 1),
            ("c2", f"(cfg2L rl{i} (1, 8))", 14, k0, 1)]
def combine(names, ch):
    t = names[-1]
    for j in range(len(names) - 2, -1, -1):
        t = f"(rangeOK_split (m := {ch}) (n := {ch*(len(names)-1-j)}) {names[j]} {t} rfl)"
    return t
for i, c in enumerate(raw):
    n = c['n']; kap = f"{kapp}{n}"
    cl = ", ".join(f"({q}, {qr(v)})" for q, v in c['c'].items())
    lit = f"⟨{n}, {c['sig']}, [{cl}], {qr(c['lam'])}, {qr(c['a'])}, {qr(c['w0'])}, {qr(c['w1'])}⟩"
    L = [f"/- T6 (AI-only, unrefereed). Kernel checks for certificate #{i} of `{stage}` (light imports; data copied",
         "verbatim from the JSON; `S22/Cert*.lean` proves by `rfl` that it is T2's transcription). -/",
         "import GodelMonodromy.BoydTeam.T6.RawLight", "", f"namespace BoydTeam.T6.{tag}", "",
         "open BoydTeam.T6 BoydTeam.T6.Raw", "", f"def rl{i} : RawL := {lit}", "",
         "set_option maxRecDepth 100000", "set_option maxHeartbeats 0",
         "-- sequential kernel checks: with async elaboration the pending checks keep their memory", "set_option Elab.async false", "set_option profiler true", "set_option profiler.threshold 5000", ""]
    for (nm, cfg, fuel, k, ch) in conds(i, kap):
        for j in range(2 ** k // ch):
            L.append(f"theorem {nm}_{i}_{j} : rangeOK {cfg} {fuel} {k} {ch*j} {ch} = true := by decide +kernel")
    L += ["", f"end BoydTeam.T6.{tag}", ""]
    open(f"{outdir}/Chk{i}.lean", "w", encoding="utf-8").write("\n".join(L))
    comb = []
    for (nm, cfg, fuel, k, ch) in conds(i, kap):
        comb.append(combine([f"{nm}_{i}_{j}" for j in range(2 ** k // ch)], ch))
    H = [f"/- T6 (AI-only, unrefereed). Certificate #{i} of T2's list `{stage}` is valid (T4's `CertValid`). -/",
         f"import GodelMonodromy.BoydTeam.T6.{tag}.Chk{i}", "import GodelMonodromy.BoydTeam.T6.Side",
         "import GodelMonodromy.BoydTeam.T2.CertDataK2", "", f"namespace BoydTeam.T6.{tag}", "",
         "open BoydTeam.T6 BoydTeam.T6.Raw BoydTeam.T2.CertData", "",
         f"/-- Certificate #{i} of `{stage}` (T2's verbatim transcription). -/",
         f"def r{i} : BoydTeam.T2.CertRaw := {stage}.get ⟨{i}, by decide⟩", "",
         "set_option maxRecDepth 100000", "",
         f"theorem ok{i} : rawOKB r{i} {R1} {kap} (1, 8) (0, 0) (1, 8) = true := by decide +kernel",
         f"theorem e0_{i} : cfg0 r{i} (1, 8) = cfg0L rl{i} (1, 8) := rfl",
         f"theorem e1_{i} : cfg1 r{i} {R1} {kap} (0, 0) = cfg1L rl{i} {R1} {kap} (0, 0) := rfl",
         f"theorem e2_{i} : cfg2 r{i} (1, 8) = cfg2L rl{i} (1, 8) := rfl", "",
         f"theorem valid{i} : BoydTeam.T4.CertValid L0R (toCD r{i} {R1} {kap}) :=",
         f"  raw_valid L0R r{i} {R1} {kap} (1, 8) (0, 0) (1, 8) 14 {conds(i, kap)[0][3]} 14 {conds(i, kap)[1][3]} 14 {conds(i, kap)[2][3]} ok{i} {sidep}{n}",
         f"    (e0_{i} ▸ {comb[0]})", f"    (e1_{i} ▸ {comb[1]})", f"    (e2_{i} ▸ {comb[2]})", "",
         f"end BoydTeam.T6.{tag}", ""]
    open(f"{outdir}/Cert{i}.lean", "w", encoding="utf-8").write("\n".join(H))
print(len(raw), "certificates")
