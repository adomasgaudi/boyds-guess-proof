"""Emit kernel TK circle certificates for the 29-row candidate.

Uses the shared, proved TK checker (`BelowCertTKCompute`, `BelowCertTKData`,
`BelowCertTKSound`) and the shared `emit_tk` witness generator on `columns-29.json`.
Writes `BelowCert29TKRNN*` modules, the kernel bundle `BelowCert29RNNCircles`
(`row29_NN_circles`), and the status map `BelowCert29RNNPacks.json`.
"""

import argparse
import json
from pathlib import Path
import re
import sys
from tempfile import TemporaryDirectory

from common import COUNT, GENERATED, HERE, below_normal, dump, isolated, load, write

import emit_tk as tk


def rename(text):
    text = isolated(text)
    text = re.sub(r"\bBelowCertTKR(?=\d)", "BelowCert29TKR", text)
    return re.sub(r"\bTKR(?=\d{2}C)", "TK29R", text)


TDATA = re.compile(
    r"#time private theorem tData_eq :\n"
    r"    \(TK\.harmonicData tPowers (\w+)Harmonics, TK\.weightData tPowers \w+Weights\) =\n"
    r"      \(tHarm\.val, TK\.weightsVal tWeights\) := by decide \+kernel\n")


def split_data(text, count):
    """Reduce the harmonic and each weight polynomial in separate declarations."""
    def replace(m):
        row = m[1]
        p = f"(P := fun j => TK29.weightAt tPowers {row}Weights tWeights j = true)"
        chain = "TK29.forall_lt_zero"
        for j in range(count):
            chain = f"(TK29.forall_lt_succ {p}\n      {chain} tW{j})"
        lines = [f"private theorem tHarm_eq : TK.harmonicData tPowers {row}Harmonics = tHarm.val := by",
                 "  decide +kernel"]
        lines += [f"private theorem tW{j} : TK29.weightAt tPowers {row}Weights tWeights {j} = true := by\n"
                  "  decide +kernel" for j in range(count)]
        lines += [f"private theorem tWeights_eq : TK.weightData tPowers {row}Weights = TK.weightsVal tWeights :=",
                  f"  TK29.weightData_of_each _ _ _ {count} (by decide +kernel)", f"    {chain}", ""]
        return "\n".join(lines)
    text, n = TDATA.subn(replace, text)
    text = re.sub(r"\.symm\.trans \(congrArg Prod\.fst tData_eq\)", ".symm.trans tHarm_eq", text)
    text = re.sub(r"\.symm\.trans \(congrArg Prod\.snd tData_eq\)", ".symm.trans tWeights_eq", text)
    assert not re.search(r"\btData_eq", text)
    return text.replace("import BelowCertTKData\n", "import BelowCertTKData\nimport BelowCert29TKSplit\n"), n


def emit_row(index, row, pack_cells, chunk):
    with TemporaryDirectory(dir=HERE) as scratch:
        tk.OUTPUT = Path(scratch)
        tk.write_row(index, row, pack_cells, chunk, None)
        manifest = json.loads((tk.OUTPUT / f"BelowCertTKR{index:02}Packs.json").read_text(encoding="utf-8"))
        for path in tk.OUTPUT.glob("*.lean"):
            text = rename(path.read_text(encoding="utf-8"))
            if re.search(r"\btData_eq", text):
                text, _ = split_data(text, len(row["weights"]))
            write(GENERATED / (rename(path.stem) + ".lean"), text)
        bundle = rename((tk.OUTPUT / f"BelowCertTKR{index:02}Circles.lean").read_text(encoding="utf-8"))
    name = f"BelowCert29R{index:02}Circles"
    write(GENERATED / f"{name}.lean", bundle.replace(f"row29_{index:02}_circles_tk",
                                                   f"row29_{index:02}_circles"))
    (GENERATED / f"BelowCert29TKR{index:02}Circles.lean").unlink(missing_ok=True)
    caps = {str(cap): rename(entry["cap_module"]) for entry in manifest for cap in entry["caps"]}
    dump(GENERATED / f"BelowCert29R{index:02}Packs.json", {"caps": caps})
    dump(GENERATED / f"BelowCert29TKR{index:02}Packs.json",
         [{**entry, "cap_module": rename(entry["cap_module"]),
           "arithmetic_module": rename(entry["arithmetic_module"])} for entry in manifest])
    return sum(map(int, (n for e in manifest for n in e["caps"].values()))), len(caps), len(manifest)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("rows", nargs="*", type=int)
    parser.add_argument("--pack-cells", type=int, default=512)
    parser.add_argument("--chunk", type=int, default=8)
    args = parser.parse_args()
    below_normal()
    rows = load(HERE / "columns-29.json")
    for index in args.rows or range(1, COUNT + 1):
        cells, caps, packs = emit_row(index, rows[index - 1], args.pack_cells, args.chunk)
        print(f"row {index:02}: {caps} caps, {cells} cells, {packs} packs", flush=True)


if __name__ == "__main__":
    sys.exit(main())
