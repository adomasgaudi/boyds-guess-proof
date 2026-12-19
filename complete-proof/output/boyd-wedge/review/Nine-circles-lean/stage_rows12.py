"""Compile the row 1–2 circle certificates under the Boyd compiler guard."""
import argparse
import os
from pathlib import Path
import sys

HERE = Path(__file__).resolve().parent
LEAN = HERE.parents[3] / "godel-monodromy" / "lean"
OBJECTS = HERE / "objects-rows12"
INTEGRATION = HERE.parent / "Nine-integration" / "objects"


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("modules", nargs="*",
                        default=["CircleCommon", "CircleExpanded", "CircleRow1", "CircleRow2"])
    args = parser.parse_args()
    sys.path.insert(0, str(LEAN / "GodelMonodromy/BoydClean/Reciprocal"))
    from check import run

    os.chdir(LEAN)
    OBJECTS.mkdir(exist_ok=True)
    libs = [OBJECTS, INTEGRATION, LEAN / ".lake/build/lib/lean",
            *LEAN.glob(".lake/packages/*/.lake/build/lib/lean")]
    os.environ["LEAN_PATH"] = os.pathsep.join(map(str, libs))
    os.environ["PATH"] = os.pathsep.join(
        (str(Path.home() / ".elan/bin"), os.environ["PATH"]))
    for module in args.modules:
        source = HERE / (module + ".lean")
        command = ["lean", "-j2", "--root=" + str(HERE), str(source),
                   "-o", str(OBJECTS / (module + ".olean"))]
        print(f"Guarded Lean check of {source}", flush=True)
        if result := run(command):
            return result
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
