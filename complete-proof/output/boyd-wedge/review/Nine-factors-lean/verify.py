"""Compile the factor certificates using the project's guarded Lean launcher."""

import argparse
import os
from pathlib import Path
import sys


HERE = Path(__file__).resolve().parent
LEAN = HERE.parents[3] / "godel-monodromy" / "lean"
OBJECTS = HERE / "objects"
MODULES = ("NineSchur", "NineRemainingFactors")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--only", choices=MODULES, help="check one module against existing objects")
    args = parser.parse_args()

    sys.path.insert(0, str(LEAN / "GodelMonodromy/BoydClean/Reciprocal"))
    from check import run

    os.chdir(LEAN)
    OBJECTS.mkdir(exist_ok=True)
    libs = [OBJECTS, HERE.parent / "Nine-integration" / "objects",
            LEAN / ".lake/build/lib/lean",
            *LEAN.glob(".lake/packages/*/.lake/build/lib/lean")]
    os.environ["LEAN_PATH"] = os.pathsep.join(map(str, libs))
    os.environ["PATH"] = os.pathsep.join(
        (str(Path.home() / ".elan/bin"), os.environ["PATH"]))
    for module in (args.only,) if args.only else MODULES:
        source = HERE / (module + ".lean")
        target = OBJECTS / (module + ".olean")
        command = ["lean", "-j2", "--root=" + str(HERE), str(source), "-o", str(target)]
        print(f"Guarded Lean check of {source}", flush=True)
        if result := run(command):
            return result
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
