"""Check the L2 sources through the project's guarded Windows Lean runner."""

import os
from pathlib import Path
import sys


HERE = Path(__file__).resolve().parent
REVIEW = HERE.parent
LEAN = HERE.parents[3] / "godel-monodromy" / "lean"
MODULES = ["Resultant", "Fejer", "INTERFACES", "RadialCosts", "CrossCosts", "Energy"]


def source_file(module):
    directory = REVIEW / "Below-integration" if module == "INTERFACES" else HERE
    return directory / (module + ".lean")


def combined_source(objects):
    """Combine the sources for one admission to a busy compiler queue."""
    imports = {}
    bodies = []
    for module in MODULES:
        body = []
        for line in source_file(module).read_text(encoding="utf-8-sig").splitlines():
            if line.startswith("import "):
                if line.removeprefix("import ").strip() not in MODULES:
                    imports[line] = None
            else:
                body.append(line)
        if module == "INTERFACES":
            # Keep the actual declarations and omit the upstream stub implementations.
            body = body[:body.index("namespace Skeleton")] + ["end", "end BoydClean.Below"]
        bodies.append("\n".join(body))
    source = objects / "Combined.lean"
    source.write_text("\n".join(imports) + "\n\n" + "\n\n".join(bodies) + "\n", encoding="utf-8")
    return source


def main():
    sys.dont_write_bytecode = True
    sys.path.insert(0, str(LEAN / "GodelMonodromy/BoydClean/Reciprocal"))
    from check import run

    os.chdir(LEAN)
    objects = HERE / "objects"
    objects.mkdir(exist_ok=True)
    paths = [objects, REVIEW / "Below-integration/objects", REVIEW / "Nine-integration/objects",
             LEAN / ".lake/build/lib/lean",
             *LEAN.glob(".lake/packages/*/.lake/build/lib/lean")]
    os.environ["LEAN_PATH"] = os.pathsep.join(map(str, paths))
    os.environ["PATH"] = os.pathsep.join((str(Path.home() / ".elan/bin"), os.environ["PATH"]))
    if sys.argv[1:] == ["--combined"]:
        source = combined_source(objects)
        print(f"Guarded Lean check of {source}", flush=True)
        return run(["lean", "-j2", "--root=" + str(source.parent), str(source)])
    modules = sys.argv[1:] or [*MODULES, "Verify"]
    for module in modules:
        source = source_file(module)
        print(f"Guarded Lean check of {source}", flush=True)
        status = run(["lean", "-j2", "--root=" + str(source.parent), str(source),
                      "-o", str(objects / (module + ".olean"))])
        if status:
            return status
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
