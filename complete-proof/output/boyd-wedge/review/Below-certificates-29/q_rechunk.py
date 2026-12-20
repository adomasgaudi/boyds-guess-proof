"""Rewrite TK circle arithmetic modules to N cells per kernel decision (default 1).

Only the cell blocks change; `tHarm`, `tWeights`, `tTarget`, `tCells` and the exported
`tArithmetic : TK.cellsOK tHarm tWeights tTarget tCells = true` keep their statements, so
the cap modules and everything downstream are unchanged. Modules whose object is already
current are skipped. Usage: python -B q_rechunk.py BelowCert29TKR08C01Arithmetic ... [--chunk 1]
"""
import argparse, re, sys
from common import GENERATED, HERE, write
from stage import current

CELL = re.compile(r"\((\.(?:pos|neg) \d+), (\.(?:pos|neg) \d+)\)")
BLOCK = re.compile(r"(namespace (TK29R\d\dC\d\d)\n.*?\ndef tTarget : TK\.Signed := [^\n]*\n)(.*?)(\nend \2\n)", re.S)


def rewrite(body, chunk):
    cells = CELL.findall(body.split("theorem tArithmetic")[0])
    groups = [cells[i:i + chunk] for i in range(0, len(cells), chunk)]
    out = []
    for k, g in enumerate(groups):
        out.append(f"def tCells{k} : List TK.Cell := [\n  " +
                   ",\n  ".join(f"({a}, {b})" for a, b in g) + "]")
        out.append(f"#time theorem tCheck{k} : TK.cellsOK tHarm tWeights tTarget tCells{k} = true := by\n"
                   "  decide +kernel")
    names = [f"tCells{k}" for k in range(len(groups))]
    out.append("def tCells : List TK.Cell := " + " ++ ".join(names))
    hs = [f"h{k}" for k in range(len(groups))]
    out.append("theorem tArithmetic : TK.cellsOK tHarm tWeights tTarget tCells = true := by\n" +
               "".join(f"  have h{k} := tCheck{k}\n" for k in range(len(groups))) +
               f"  simp only [TK.cellsOK] at {' '.join(hs)}\n"
               f"  simp only [TK.cellsOK, tCells, List.all_append, {', '.join(hs)}, Bool.and_self]")
    return "\n".join(out), len(cells)


def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("modules", nargs="+")
    p.add_argument("--chunk", type=int, default=1)
    p.add_argument("--force", action="store_true", help="rewrite even if the object is current")
    a = p.parse_args()
    for m in a.modules:
        path = next(p for p in (GENERATED / f"{m}.lean", HERE / f"{m}.lean") if p.is_file())
        if not a.force and current(m):
            print(f"{m}: current, skipped")
            continue
        text = path.read_text(encoding="utf-8")
        total = 0
        def sub(mm):
            nonlocal total
            body, n = rewrite(mm[3], a.chunk)
            total += n
            return mm[1] + body + mm[4]
        new = BLOCK.sub(sub, text)
        write(path, new)
        print(f"{m}: {total} cells, {a.chunk} per decision")


if __name__ == "__main__":
    sys.exit(main())
