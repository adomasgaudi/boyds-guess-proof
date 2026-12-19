"""Emit controlled Lean benchmarks for one cell and one frozen cap."""

import argparse
import json

from data import rdef, row_data
from emit_circles import emit
from generate import Box, DEN, OUTPUT, Q, SCALE, cayley, exp_box, jscale, log_upper, powers, source_rows


def box_literal(b):
    return f"⟨{b.lo}, {b.hi}⟩"


def jet_literal(j):
    return f"⟨{box_literal(j.base)}, {box_literal(j.current)}, {box_literal(j.slope)}⟩"


def power_literal(pw):
    return "#[" + ",\n  ".join(f"({jet_literal(x)}, {jet_literal(y)})" for x,y in pw) + "]"


def input_data(index,cap):
    row = source_rows()[index-1]
    y,limit = map(Q,row["caps"][cap])
    radius = exp_box(-y)
    target = (2*DEN*limit*SCALE).__floor__()
    leaves = json.loads((OUTPUT/f"row{index:02}_circle{cap:02}.json").read_text(encoding="utf-8"))
    weights = [(p[::-1],w) for p,w in row["weights"]]
    return radius,target,leaves,weights


def one_cell(index,cap):
    radius,target,leaves,weights = input_data(index,cap)
    a,b,centered = leaves[1][len(leaves[1])//2]
    X = Box(a,b)
    pw = powers(cayley(1,radius,X),64)
    qs = []
    for coefficients,_ in weights:
        r,i = pw[0][1],pw[0][1]
        for (pr,pi),k in zip(pw,coefficients):
            if k:
                r += jscale(pr,k)
                i += jscale(pi,k)
        qs.append(r*r+i*i)
    arguments = [max(1,(q.base if centered else q.current).hi) for q in qs]
    r = rdef(index)
    cf = str(centered).lower()
    common = [f"import {row_data(index)}",
              "namespace BoydClean.BelowCert.Profile", "open BoydClean.Nine Nine.CircleGrid",
              "set_option maxHeartbeats 0", "set_option maxRecDepth 8192",
              "set_option Elab.async false",
              f"private def R : Box := {box_literal(radius)}",
              f"private def X : Box := {box_literal(X)}",
              f"private def bound : ℤ := {target}",
              f"private def gs : List ℤ := {r}Harmonics",
              f"private def ws : Weights := {r}Weights",
              ""]
    baseline = [*common, "#time theorem baseline : cellBound 1 R X gs ws " + cf +
                " ≤ bound := by decide +kernel",
                "#print axioms baseline", "",
                f"#time #eval cellBound 1 R X gs ws {cf}", "",
                "set_option diagnostics true in",
                "set_option diagnostics.threshold 1000 in",
                f"theorem baseline_diagnostics : decide (cellBound 1 R X gs ws {cf} ≤ bound) = true := by rfl",
                "",
                "private def literalPowers : Array CJet := " + power_literal(pw),
                "#time theorem powers_literal : powers (jchart 1 R X) = literalPowers := by rfl",
                "",
                f"#time theorem with_literal_powers : ((harmonicEst literalPowers gs).add "
                f"(logEst literalPowers {cf} ws)).finish (X.sub (Box.at (midpoint X))) ≤ bound := "
                "by decide +kernel", "",
                "private def literalNorms : List Jet := ["+
                ",\n  ".join(map(jet_literal,qs))+"]",
                "#time theorem polynomial_norms : (ws.map fun p => jsqNorm (linear literalPowers 0 p.1)) = "
                "literalNorms := by rfl", "",
                f"#time theorem rational_logs : ({arguments} : List ℤ).map upLog = "
                f"{list(map(log_upper,arguments))} := by decide +kernel", "",
                "#print axioms with_literal_powers","end BoydClean.BelowCert.Profile",""]
    cbv = [*common,"set_option cbv.maxSteps 2000000",
           f"#time theorem by_value : cellBound 1 R X gs ws {cf} ≤ bound := by decide_cbv",
           "#print axioms by_value","end BoydClean.BelowCert.Profile",""]
    return "\n".join(baseline),"\n".join(cbv),X


def bool_cap(index,cap):
    row = source_rows()[index-1]
    radius,target,leaves,_ = input_data(index,cap)
    r = rdef(index)
    original = emit(index,cap,row,leaves,raw=True)
    theorem = f"{r}_circle{cap:02}_raw"
    suffix = original[original.index(f"theorem {theorem} "):]
    checks = """
private def cellsOK (R : Box) (gs : List ℤ) (ws : Weights) (b : ℤ)
    (cells : List (ℤ × ℤ × ℤ × Bool)) : Bool :=
  cells.all fun (sign,l,u,centered) =>
    decide (0 ≤ l) && decide (cellBound sign R ⟨l,u⟩ gs ws centered ≤ b)

private theorem cell_of_cellsOK {R : Box} {gs : List ℤ} {ws : Weights} {b : ℤ}
    {cells : List (ℤ × ℤ × ℤ × Bool)} {sign l u : ℤ} {centered : Bool}
    (hg : gs.length ≤ 64) (hw : ∀ p ∈ ws, p.1.length ≤ 64)
    (h : cellsOK R gs ws b cells = true) (hm : (sign,l,u,centered) ∈ cells) :
    Cell sign R ⟨l,u⟩ gs ws b := by
  have hh := List.all_eq_true.mp h (sign,l,u,centered) hm
  simp only [Bool.and_eq_true, decide_eq_true_eq] at hh
  exact cell_certificate hg hw hh.1 centered hh.2

""".lstrip()
    literal = [f"({sign},{l},{u},{str(c).lower()})"
               for sign,group in zip((-1,1),leaves,strict=True) for l,u,c in group]
    definitions = "\n".join([
        "private def witnesses : List (ℤ × ℤ × ℤ × Bool) := [",
        ",\n  ".join(literal)+"]",
        f"#time private theorem all_cells : cellsOK {box_literal(radius)} {r}Harmonics "
        f"{r}Weights ({target}) witnesses = true := by decide +kernel", "",
    ])
    pos = 0
    lines = original[:original.index("private theorem sector")].splitlines()
    lines += [checks,definitions]
    lines.insert(lines.index("set_option maxHeartbeats 0")+1,"set_option Elab.async false")
    for line in original[original.index("private theorem sector"):original.index(suffix)].splitlines():
        if "cell_certificate hHarm hWeights (by decide)" in line:
            line = (f"  cell_of_cellsOK hHarm hWeights (centered := {literal[pos].rsplit(',',1)[1][:-1]}) "
                    "all_cells (by decide)")
            pos += 1
        lines.append(line)
    assert pos == len(literal)
    return "\n".join(lines)+"\n"+suffix.replace(theorem,theorem+"_boolProfile")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--row",type=int,default=1)
    parser.add_argument("--cap",type=int,default=1)
    parser.add_argument("--bool-cap",type=int,default=63)
    args = parser.parse_args()
    baseline,cbv,X = one_cell(args.row,args.cap)
    (OUTPUT/"BelowCertCellProfile.lean").write_text(baseline,encoding="utf-8")
    (OUTPUT/"BelowCertCbvProfile.lean").write_text(cbv,encoding="utf-8")
    batch = bool_cap(args.row,args.bool_cap)
    (OUTPUT/"BelowCertBoolCapProfile.lean").write_text(batch,encoding="utf-8")
    fast = (batch.replace("import BelowCertCircle", "import BelowCertFastLog")
            .replace("cellBound sign R", "cellBoundInt sign R")
            .replace("exact cell_certificate hg", "exact cell_certificate_int hg")
            .replace("_boolProfile", "_intProfile"))
    (OUTPUT/"BelowCertIntCapProfile.lean").write_text(fast,encoding="utf-8")
    print(f"row {args.row:02}, cap {args.cap:02}, positive sign, cell [{X.lo}, {X.hi}]/2^48")


if __name__ == "__main__":
    main()
