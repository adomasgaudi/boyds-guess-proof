"""Rebuild, in dependency order, every cone module downstream of the given
changed modules (inclusive), using the src/ copies, two guarded checks at once.

  python -B tools/rebuild.py MODULE [MODULE ...] [--jobs 2] [--skip-built]
Results go to results/rebuild.jsonl (one line per module)."""
import json, re, subprocess, sys, threading, time
from concurrent.futures import ThreadPoolExecutor, wait, FIRST_COMPLETED
from pathlib import Path
HERE = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(HERE / "tools"))
from cone import header, external

def modname(p):
    s = HERE / "src"
    rel = p.relative_to(s)
    if rel.parts[0] == "lean":
        return ".".join(Path(*rel.parts[1:]).with_suffix("").parts)
    return p.stem

def graph():
    files = list((HERE / "src").rglob("*.lean"))
    by = {modname(p): p for p in files}
    deps = {m: [d for d in header(p.read_text(encoding="utf-8-sig")) if not external(d)] for m, p in by.items()}
    return by, deps

def main():
    args = [a for a in sys.argv[1:] if not a.startswith("--")]
    jobs = int(sys.argv[sys.argv.index("--jobs") + 1]) if "--jobs" in sys.argv else 2
    if "--jobs" in sys.argv: args.remove(str(jobs))
    by, deps = graph()
    for m in args: assert m in by, m
    rdeps = {m: set() for m in by}
    for m, ds in deps.items():
        for d in ds: rdeps[d].add(m)
    todo = set(args); stack = list(args)
    while stack:
        for r in rdeps[stack.pop()]:
            if r not in todo: todo.add(r); stack.append(r)
    out = HERE / "results" / "rebuild.jsonl"; out.parent.mkdir(exist_ok=True)
    done = set()
    if "--skip-built" in sys.argv and out.exists():
        for l in out.read_text(encoding="utf-8").splitlines():
            r = json.loads(l)
            if r["exit"] == 0: done.add(r["module"])
    done &= todo
    failed = set(); running = {}
    print(f"{len(todo)} modules to rebuild, {len(done)} already built", flush=True)
    lock = threading.Lock()
    def build(m):
        t = time.monotonic()
        log = HERE / "logs" / f"rebuild-{m}.log"
        r = subprocess.run([sys.executable, "-B", str(HERE / "stage.py"), "--build", m, "--retry"], cwd=HERE,
                           capture_output=True, creationflags=getattr(subprocess, "CREATE_NO_WINDOW", 0), text=True, encoding="utf-8", errors="replace")
        text = "\n".join(l for l in (r.stdout + r.stderr).splitlines() if not l.startswith("Lean not started"))
        log.write_text(text, encoding="utf-8")
        peak = re.findall(r"Lean peak working set (\d+) MiB", text)
        rec = {"module": m, "exit": r.returncode, "seconds": round(time.monotonic() - t, 1),
               "peakMiB": int(peak[-1]) if peak else None}
        with lock:
            with out.open("a", encoding="utf-8") as f: f.write(json.dumps(rec) + "\n")
        print(json.dumps(rec), flush=True)
        return m, r.returncode
    with ThreadPoolExecutor(max_workers=jobs) as pool:
        futures = {}
        while True:
            ready = [m for m in todo - done - failed - set(futures.values())
                     if all(d in done or d not in todo for d in deps[m])
                     and not any(d in failed for d in deps[m])]
            # bigger fan-out first
            ready.sort(key=lambda m: -len(rdeps[m]))
            while ready and len(futures) < jobs:
                m = ready.pop(0); futures[pool.submit(build, m)] = m
            if not futures: break
            fin, _ = wait(futures, return_when=FIRST_COMPLETED)
            for f in fin:
                m, code = f.result(); del futures[f]
                (done if code == 0 else failed).add(m)
    blocked = todo - done - failed
    print(f"built {len(done)}, failed {sorted(failed)}, blocked {len(blocked)}", flush=True)
    return 1 if failed or blocked else 0

if __name__ == "__main__":
    raise SystemExit(main())
