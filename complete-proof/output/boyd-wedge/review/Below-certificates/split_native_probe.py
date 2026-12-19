"""Compare a pure native check module and a separate analytic wrapper on 285 cells."""

import json

from emit_circles import cell_tree, emit
from generate import DEN, OUTPUT, Q, SCALE, exp_box, source_rows
from pack_circles import END, write_changed


def main():
    row = source_rows()[64]
    caps = range(62,54,-1)
    name = "BelowCertR65PilotSplitCalcNative"
    gs = [0,2*DEN,*(2*c for c in row["gamma"])]
    ws = ", ".join(f"({p[::-1]}, {w})" for p,w in row["weights"])
    calc = ["import BelowCertNativeRuntime", "", "namespace BoydClean.BelowCert.SPL65",
            "open NativeRuntime", "set_option maxHeartbeats 0", "set_option maxRecDepth 8192", "",
            f"def gs : List Int := {gs}",f"def ws : Weights := [{ws}]", ""]
    checks, bodies, audits = [], [], []
    for j in caps:
        witness = json.loads((OUTPUT/f"row65_circle{j:02}.json").read_text(encoding="utf-8"))
        y,b = map(Q,row["caps"][j])
        radius = exp_box(-y)
        target = (2*DEN*b*SCALE).__floor__()
        names = []
        for sign,group in zip((-1,1),witness,strict=True):
            lines,label = cell_tree(group,sign,radius,target,"ws","gs",f"c{j:02}",native=True,paired=True)
            calc.append(lines[0].removeprefix("private "))
            names.append(label+"Tree")
        l,r = names
        pair = (f"({l}.checkLinked (-1) ⟨{radius.lo}, {radius.hi}⟩ gs ws ({target}) 0 scale &&\n    "
                f"{r}.checkLinked 1 ⟨{radius.lo}, {radius.hi}⟩ gs ws ({target}) 0 scale)")
        checks.append((j,pair))
        source = emit(65,j,row,witness,native=True,compiled=True)
        first_radius = source.index("private theorem hExp0 ")
        if j==62:
            header = source[:first_radius].replace("import BelowCertNativeRuntimeSoundNative",
                       f"import BelowCertNativeRuntimeLiftNative\nimport {name}")
        body,tail = source[first_radius:].split(END,1)
        start = body.index("private def sectorNTree")
        pair_lead = body.index("private theorem sectorPair",start)
        proof_start = body.index("  CircleTree.soundPairCompiled ",pair_lead)
        proof_end = body.index("\n",proof_start)
        proof = f"  NativeRuntime.CircleTree.soundPairLinked hHarm hWeights SPL65.{l} SPL65.{r} SPL65.checked{j:02}"
        body = body[:start]+body[pair_lead:proof_start]+proof+body[proof_end:]
        bodies.append(f"-- Cap {j:02}\n"+body.replace("hExp",f"c{j:02}Exp").replace("sectorPair",f"c{j:02}Pair"))
        audits.extend(line for line in tail.splitlines() if line.startswith("#print axioms"))
    calc += ["private def checks : Array Bool := #[\n  "+",\n  ".join(term for _,term in checks)+"]", "",
             "#time private theorem audited : checks.all id = true := by native_decide", ""]
    for k,(j,term) in enumerate(checks):
        calc += [f"theorem checked{j:02} : {term} = true :=",
                 f"  Array.all_eq_true.mp audited {k} (by decide)", ""]
    calc += ["#print axioms audited", "", "end BoydClean.BelowCert.SPL65", ""]
    write_changed(OUTPUT/f"{name}.lean","\n".join(calc))
    write_changed(OUTPUT/"BelowCertR65PilotSplitNative.lean",header+"".join(bodies)+END+"\n\n"+"\n".join(audits)+"\n")


if __name__ == "__main__":
    main()
