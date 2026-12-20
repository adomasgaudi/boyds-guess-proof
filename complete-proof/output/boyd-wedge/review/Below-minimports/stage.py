"""Guarded Lean checks for the import-minimized copy of the 29-row cone.

Every compile goes through the shared Windows guard (check.run). Exit 75 means
the guard deferred admission; with --retry the script waits and tries again.
Each Lean process is killed if its working set exceeds 4 GiB.

  python -B stage.py --probe PATH            # compile PATH against the original objects, print output
  python -B stage.py --build MODULE [--retry] # compile src/ copy of MODULE into objects/
"""
import argparse, json, os, subprocess, sys, threading, time
from pathlib import Path

HERE = Path(__file__).resolve().parent
CODING = HERE.parents[3]
REVIEW = HERE.parent
LEAN = CODING / "godel-monodromy" / "lean"
C29 = REVIEW / "Below-certificates-29"
SHARED = REVIEW / "Below-certificates"
OBJECTS = HERE / "objects"
SRC = HERE / "src"
LIMIT = 4 * 1024**3

def original_libraries():
    # Same order as Below-certificates-29/stage.py for a native check.
    libs = [C29 / "objects-native", C29 / "objects-native" / "kernel", C29 / "objects",
            C29 / "factors" / "objects",
            SHARED / "objects", SHARED / "factors" / "objects",
            REVIEW / "Below-integration" / "objects", REVIEW / "Below-energy" / "objects",
            REVIEW / "Below-coefficients", REVIEW / "Below-radial" / "objects",
            REVIEW / "Below-smyth" / "objects", REVIEW / "Nine-circles-lean" / "objects34",
            REVIEW / "Nine-integration" / "objects", REVIEW / "Nine-circles-lean" / "objects-rows12",
            REVIEW / "Nine-factors-lean" / "objects",
            LEAN / ".lake/build/lib/lean", *sorted(LEAN.glob(".lake/packages/*/.lake/build/lib/lean")),
            C29 / "native-code" / "oleans"]
    return list(dict.fromkeys(map(str, libs)))

def guarded(cmd, retry):
    sys.path.insert(0, str(LEAN / "GodelMonodromy/BoydClean/Reciprocal"))
    import check
    import psutil
    real_call = subprocess.call

    def capped_call(command, **kw):
        if os.name == "nt":
            kw["creationflags"] = kw.get("creationflags", 0) | subprocess.CREATE_NO_WINDOW
        # Without a console the child cannot inherit ours, so relay its output explicitly.
        proc = subprocess.Popen(command, stdout=subprocess.PIPE, stderr=subprocess.STDOUT,
                                text=True, encoding="utf-8", errors="replace", **kw)
        relay = threading.Thread(target=lambda: [print(l, end="", flush=True) for l in proc.stdout], daemon=True)
        relay.start()
        peak = [0]
        def watch():
            p = psutil.Process(proc.pid)
            while proc.poll() is None:
                try:
                    ws = sum(q.memory_info().rss for q in [p, *p.children(recursive=True)])
                    peak[0] = max(peak[0], ws)
                    if ws > LIMIT:
                        print(f"Killing Lean: working set {ws/2**20:.0f} MiB exceeds 4 GiB", flush=True)
                        proc.kill()
                        return
                except psutil.Error:
                    pass
                time.sleep(0.2)
        t = threading.Thread(target=watch, daemon=True); t.start()
        code = proc.wait(); t.join(1); relay.join(5)
        print(f"Lean peak working set {peak[0]/2**20:.0f} MiB", flush=True)
        return code

    check.subprocess.call = capped_call
    while True:
        code = check.run(cmd)
        if code != 75 or not retry:
            return code
        time.sleep(30)

def env(libs):
    os.environ["LEAN_PATH"] = os.pathsep.join(libs)
    os.environ["PATH"] = os.pathsep.join((str(Path.home() / ".elan/bin"), os.environ["PATH"]))

def source_of(module):
    if "." in module:
        return SRC / "lean" / Path(*module.split(".")).with_suffix(".lean"), SRC / "lean"
    hits = list((SRC / "review").glob(f"*/**/{module}.lean")) + list((SRC / "review").glob(f"*/{module}.lean"))
    hits = list(dict.fromkeys(hits))
    if len(hits) != 1:
        raise SystemExit(f"{module}: {len(hits)} sources")
    return hits[0], hits[0].parent

def main():
    sys.stdout.reconfigure(encoding="utf-8")
    sys.stderr.reconfigure(encoding="utf-8")
    ap = argparse.ArgumentParser()
    ap.add_argument("--probe", type=Path)
    ap.add_argument("--root", type=Path)
    ap.add_argument("--build")
    ap.add_argument("--retry", action="store_true")
    ap.add_argument("--original", action="store_true", help="build against original objects only")
    ap.add_argument("--helper", action="store_true", help="compile tools/lean/PlainMinImports.lean into objects")
    a = ap.parse_args()
    start = time.monotonic()
    if a.helper:
        env(original_libraries())
        out = HERE / "tools" / "objects" / "PlainMinImports.olean"
        out.parent.mkdir(parents=True, exist_ok=True)
        code = guarded(["lean", f"--root={HERE/'tools'/'lean'}", str(HERE/'tools'/'lean'/'PlainMinImports.lean'), "-o", str(out)], a.retry)
    elif a.probe:
        env([str(HERE / "tools" / "objects")] + ([] if a.original else [str(OBJECTS)]) + original_libraries())
        cmd = ["lean", "-j2", str(a.probe)]
        if a.root: cmd.insert(2, f"--root={a.root}")
        code = guarded(cmd, a.retry)
    else:
        src, root = source_of(a.build)
        target = OBJECTS / Path(*a.build.split(".")).with_suffix(".olean")
        target.parent.mkdir(parents=True, exist_ok=True)
        pending = target.with_suffix(f".{os.getpid()}.pending")
        env(([] if a.original else [str(OBJECTS)]) + original_libraries())
        code = guarded(["lean", "-j2", f"--root={root}", str(src), "-o", str(pending)], a.retry)
        if code == 0:
            pending.replace(target)
        else:
            pending.unlink(missing_ok=True)
    print(f"exit {code}, elapsed {time.monotonic()-start:.1f} s", flush=True)
    return code

if __name__ == "__main__":
    raise SystemExit(main())
