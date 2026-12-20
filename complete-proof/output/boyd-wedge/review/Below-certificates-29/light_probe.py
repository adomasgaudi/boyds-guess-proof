"""Check one arithmetic module in the canonical and the light environment, into scratch objects.

Records Lean seconds and peak private commit for each, then compares the two objects declaration by
declaration. Nothing is written to objects/.   python -B light_probe.py <module> <scratch dir>
"""
import contextlib
import io
import json
import os
from pathlib import Path
import sys
import threading
import time

import psutil

HERE = Path(__file__).resolve().parent
os.chdir(HERE)
sys.path.insert(0, str(HERE))
import stage  # noqa: E402
import light_env  # noqa: E402

sys.path.insert(0, str(stage.LEAN / "GodelMonodromy/BoydClean/Reciprocal"))
import check  # noqa: E402


def lean_path(module):
    captured = {}
    real = check.run

    def capture(cmd, **_):
        captured["path"] = os.environ["LEAN_PATH"]
        captured["cwd"] = os.getcwd()
        return 1
    check.run = capture
    try:
        with contextlib.redirect_stdout(io.StringIO()):
            stage.guarded_compile(module, False, light=False)
    finally:
        check.run = real
    return captured


def measured(cmd, peak_mib):
    os.environ["BOYD_LEAN_PEAK_MIB"] = str(peak_mib)
    os.environ["BOYD_LEAN_WAIT"] = "3600"

    peak, first, stop, me = [0], [None], threading.Event(), psutil.Process()

    def sample():
        while not stop.is_set():
            try:
                ps = me.children(recursive=True)
                if first[0] is None and any(p.name().lower() == "lean.exe" for p in ps):
                    first[0] = time.monotonic()
                peak[0] = max(peak[0], sum(p.memory_info().private for p in ps))
            except psutil.Error:
                pass
            stop.wait(0.2)
    threading.Thread(target=sample, daemon=True).start()
    start = time.monotonic()
    code = check.run(cmd)
    stop.set()
    return {"exit": code, "lean_s": round(time.monotonic() - (first[0] or start), 1),
            "peak_private_mib": peak[0] >> 20}


def main():
    module, scratch = sys.argv[1], Path(sys.argv[2])
    scratch.mkdir(parents=True, exist_ok=True)
    if not light_env.valid():
        raise SystemExit("light environment receipt missing or stale")
    env = lean_path(module)
    src = stage.source(module)
    results = {}
    for name, path in (("canonical", env["path"]),
                       ("light", os.pathsep.join([str(light_env.LIGHT), env["path"]]))):
        os.environ["LEAN_PATH"] = path
        os.chdir(env["cwd"])
        out = scratch / name / f"{module}.olean"
        out.parent.mkdir(exist_ok=True)
        results[name] = measured(["lean", "-j2", f"--root={src.parent}", str(src), "-o", str(out)],
                                 3300 if name == "canonical" else 1500)
        print(name, json.dumps(results[name]), flush=True)
    os.environ["LEAN_PATH"] = str(light_env.LIGHT)
    results["compare_exit"] = measured(["lean", "-j1", "--run", str(light_env.LIGHT_SRC / "CompareOleans.lean"),
                                        str(scratch / "canonical" / f"{module}.olean"),
                                        str(scratch / "light" / f"{module}.olean")], 2600)["exit"]
    print(json.dumps({"module": module, **results}), flush=True)


if __name__ == "__main__":
    main()
