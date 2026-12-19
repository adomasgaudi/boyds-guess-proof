"""Use the project's exclusive Windows checker to stage review-only modules."""

import argparse
import os
from pathlib import Path
import sys


HERE = Path(__file__).resolve().parent
REVIEW = HERE.parent
LEAN = HERE.parents[3] / "godel-monodromy" / "lean"
OBJECTS = HERE / "objects"
SOURCES = {
    "NineQuartic": REVIEW / "Nine-quartic" / "NineQuartic.lean",
    "NineWeighted": REVIEW / "Nine-weighted" / "NineWeighted.lean",
    "NineEnergy": REVIEW / "Nine-energy" / "NineEnergy.lean",
    "Scalar": REVIEW / "Nine-scalar" / "Scalar.lean",
    "NineTrace": REVIEW / "Nine-trace" / "NineTrace.lean",
    "NineTraceExclusion": REVIEW / "Nine-trace" / "NineTraceExclusion.lean",
    "NineData": HERE / "NineData.lean",
    "NineRow": HERE / "NineRow.lean",
    "NineFactors": HERE / "NineFactors.lean",
    "NineUnconditional": HERE / "NineUnconditional.lean",
    "Verify": HERE / "Verify.lean",
}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("modules", choices=SOURCES, nargs="+")
    parser.add_argument("--check", action="store_true", help="omit olean output")
    args = parser.parse_args()

    guard = LEAN / "GodelMonodromy" / "BoydClean" / "Reciprocal"
    sys.path.insert(0, str(guard))
    from check import run

    os.chdir(LEAN)
    circles = REVIEW / "Nine-circles-lean"
    libs = [OBJECTS, REVIEW / "Nine-factors-lean" / "objects",
            circles / "objects-rows12", circles / "objects34", LEAN / ".lake/build/lib/lean",
            *LEAN.glob(".lake/packages/*/.lake/build/lib/lean")]
    os.environ["LEAN_PATH"] = os.pathsep.join(map(str, libs))
    elan = Path.home() / ".elan/bin"
    os.environ["PATH"] = os.pathsep.join((str(elan), os.environ["PATH"]))
    if not args.check:
        OBJECTS.mkdir(exist_ok=True)

    for module in args.modules:
        source = SOURCES[module]
        command = ["lean", "-j2", "--root=" + str(source.parent), str(source)]
        if not args.check:
            command.extend(["-o", str(OBJECTS / (module + ".olean"))])
        print(f"Guarded Lean check of {source}", flush=True)
        if result := run(command):
            return result
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
