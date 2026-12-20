"""Count generated and hand-written Lean in the import closure of a theorem module.

Generated: anything in a generated/ folder and the emitted shared factor modules.
Hand-written: everything else in the review folders. Mathlib and the project
library are not counted. Usage: python -B measure.py [RootModule]
"""

import json
import re
import sys
from collections import defaultdict
from pathlib import Path

HERE = Path(__file__).resolve().parent
REVIEW = HERE.parent
OLD = REVIEW / "Below-certificates-29"
SH = REVIEW / "Below-certificates"
DIRS = (HERE, HERE / "generated", OLD, OLD / "generated", SH, SH / "generated", SH / "factors",
        REVIEW / "Below-integration", REVIEW / "Nine-circles-lean")
EMITTED = re.compile(r"IntegerFactors|ModP|FactorIrreducibility")


def src(module):
    return next((d / f"{module}.lean" for d in DIRS if (d / f"{module}.lean").is_file()), None)


def generated(module, path):
    return path.parent.name == "generated" or (path.parent == SH / "factors" and EMITTED.search(module))


def closure(root):
    seen, stack = {}, [root]
    while stack:
        module = stack.pop()
        if module in seen or not (path := src(module)):
            continue
        seen[module] = path
        stack += re.findall(r"^import (\w+)", path.read_text(encoding="utf-8"), re.M)
    return seen


def main():
    root = sys.argv[1] if len(sys.argv) > 1 else "BelowCertificates29c"
    totals = {k: defaultdict(int) for k in ("generated", "hand")}
    files = {}
    for module, path in sorted(closure(root).items()):
        text = path.read_text(encoding="utf-8")
        kind = "generated" if generated(module, path) else "hand"
        t = totals[kind]
        t["files"] += 1
        t["characters"] += len(text)
        t["lines"] += text.count("\n")
        files[module] = {"kind": kind, "path": str(path.relative_to(REVIEW)), "characters": len(text)}
    report = {"root": root, **{k: dict(v) for k, v in totals.items()}, "files": files}
    (HERE / "measure.json").write_text(json.dumps(report, indent=1) + "\n", encoding="utf-8")
    for kind in ("generated", "hand"):
        t = totals[kind]
        print(f"{kind}: {t['files']} files, {t['characters']:,} characters, {t['lines']:,} lines")
    for module, f in sorted(files.items(), key=lambda x: -x[1]["characters"])[:15]:
        print(f"  {f['kind'][:4]} {f['characters']:>9,} {module}")


if __name__ == "__main__":
    main()
