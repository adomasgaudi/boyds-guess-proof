"""Compile the row 3–4 certificates using the project's guarded compiler."""
import argparse
import json
import os
from pathlib import Path
import sys

HERE = Path(__file__).resolve().parent
LEAN = HERE.parents[3] / "godel-monodromy" / "lean"
OBJECTS = HERE / "objects34"
MODULES = ("CircleRow3", "CircleRow4")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("modules", nargs="*")
    args = parser.parse_args()
    sys.dont_write_bytecode = True
    sys.path.insert(0, str(LEAN / "GodelMonodromy/BoydClean/Reciprocal"))
    from check import run

    os.chdir(LEAN)
    os.environ["LEAN_PATH"] = os.pathsep.join(map(str, [
        OBJECTS, HERE / "objects-rows12", HERE.parent / "Nine-integration" / "objects",
        LEAN / ".lake/build/lib/lean",
        *LEAN.glob(".lake/packages/*/.lake/build/lib/lean"),
    ]))
    os.environ["PATH"] = os.pathsep.join((str(Path.home() / ".elan/bin"), os.environ["PATH"]))
    OBJECTS.mkdir(exist_ok=True)
    commands = []
    for module in args.modules or MODULES:
        if module not in MODULES:
            parser.error(f"unknown module {module}")
        commands.append(["lean", "-j2", "--root=" + str(HERE), str(HERE / (module + ".lean")),
                         "-o", str(OBJECTS / (module + ".olean"))])

    # The outer guard holds both compiler slots while this process runs the batch.
    child = """
import json
import subprocess
import sys

for cmd in json.loads(sys.argv[1]):
    print(subprocess.list2cmdline(cmd), flush=True)
    status = subprocess.call(cmd)
    if status:
        raise SystemExit(status)
"""
    return run([sys.executable, "-c", child, json.dumps(commands)])


if __name__ == "__main__":
    raise SystemExit(main())
