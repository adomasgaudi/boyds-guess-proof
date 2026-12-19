"""Check Smyth.lean with the project's Windows compiler guard."""

import argparse
import os
from pathlib import Path
import sys


HERE = Path(__file__).resolve().parent
REVIEW = HERE.parent
LEAN = HERE.parents[3] / "godel-monodromy" / "lean"
OBJECTS = HERE / "objects"


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    mode = parser.add_mutually_exclusive_group()
    mode.add_argument("--build", action="store_true", help="write objects/Smyth.olean")
    mode.add_argument("--interface", action="store_true", help="check the adapter against INTERFACES")
    args = parser.parse_args()

    guard = LEAN / "GodelMonodromy" / "BoydClean" / "Reciprocal"
    sys.dont_write_bytecode = True
    sys.path.insert(0, str(guard))
    from check import run

    os.chdir(LEAN)
    libraries = [OBJECTS, LEAN / ".lake/build/lib/lean",
                 *LEAN.glob(".lake/packages/*/.lake/build/lib/lean")]
    if args.interface:
        circles = REVIEW / "Nine-circles-lean"
        libraries[:0] = [
            REVIEW / "Below-integration" / "objects",
            REVIEW / "Nine-integration" / "objects",
            REVIEW / "Nine-factors-lean" / "objects",
            circles / "objects-rows12",
            circles / "objects34",
        ]
    os.environ["LEAN_PATH"] = os.pathsep.join(map(str, libraries))
    os.environ["PATH"] = os.pathsep.join((str(Path.home() / ".elan/bin"), os.environ["PATH"]))
    source = HERE / ("Verify.lean" if args.interface else "Smyth.lean")
    command = ["lean", "-j2", "--root=" + str(HERE), str(source)]
    if args.build:
        OBJECTS.mkdir(exist_ok=True)
        command.extend(["-o", str(OBJECTS / "Smyth.olean")])
    print(f"Guarded Lean check of {source}", flush=True)
    print(f"Toolchain pin {Path('lean-toolchain').read_text(encoding='ascii').strip()}", flush=True)
    result = run(command)
    print(f"Guarded Lean exit code {result}", flush=True)
    return result


if __name__ == "__main__":
    raise SystemExit(main())
