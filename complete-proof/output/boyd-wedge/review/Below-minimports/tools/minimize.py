"""Bottom-up import minimization for one cone module.

  python -B tools/minimize.py MODULE [--no-probe] [--keep-original-on-failure]

1. Probe the ORIGINAL source (original imports) against objects/ (already
   minimized upstream) with the PlainMinImports linter.
2. Rewrite the src/ copy's import block to the suggested set minus known
   spurious simp-attribute/tactic-extension modules, and compile it.
3. If that fails, retry with the full suggested set; if that fails, restore the
   original import block and compile that (reported as resisting)."""
import json, re, subprocess, sys
from pathlib import Path
HERE = Path(__file__).resolve().parents[1]
CODING = HERE.parents[3]
sys.path.insert(0, str(HERE / "tools"))
from cone import header, external

SUSPECT = {
    "Mathlib.RingTheory.WittVector.IsPoly", "Mathlib.Topology.Sheaves.Presheaf",
    "Mathlib.Combinatorics.SimpleGraph.Basic", "Mathlib.Analysis.CStarAlgebra.Classes",
    "Mathlib.RingTheory.SimpleRing.Principal", "Mathlib.Tactic.Basify", "Mathlib.Tactic.ENatToNat",
    "Mathlib.Tactic.ReduceModChar", "Mathlib.Tactic.Polynomial.Basic", "Mathlib.Tactic.Monotonicity.Lemmas",
}

def src_path(module):
    if "." in module:
        return HERE / "src/lean" / Path(*module.split(".")).with_suffix(".lean")
    hits = sorted((HERE / "src/review").rglob(f"{module}.lean"))
    assert len(hits) == 1, (module, hits)
    return hits[0]

def original_path(module):
    s = src_path(module)
    if "." in module:
        return CODING / "godel-monodromy/lean" / s.relative_to(HERE / "src/lean")
    return CODING / "output/boyd-wedge/review" / s.relative_to(HERE / "src/review")

def split_header(text):
    lines = text.split("\n")
    idx = [i for i, l in enumerate(lines) if re.match(r"^import\s+\S+\s*$", l)]
    last = idx[-1] if idx else -1
    # imports must be one contiguous block at the top (possibly preceded by nothing)
    assert idx == list(range(len(idx))), "non-contiguous import block"
    return lines[:last + 1], "\n".join(lines[last + 1:])

def write_imports(module, imports):
    orig = original_path(module).read_text(encoding="utf-8-sig")
    _, rest = split_header(orig)
    body = "".join(f"import {m}\n" for m in imports) + rest
    src_path(module).write_text(body, encoding="utf-8")

def run(args, log):
    r = subprocess.run([sys.executable, "-B", str(HERE / "stage.py"), *args, "--retry"], cwd=HERE,
                       capture_output=True, creationflags=getattr(subprocess, "CREATE_NO_WINDOW", 0), text=True, encoding="utf-8", errors="replace")
    out = "\n".join(l for l in (r.stdout + r.stderr).splitlines() if not l.startswith("Lean not started"))
    log.write_text(out, encoding="utf-8")
    return r.returncode, out

def main():
    module = sys.argv[1]
    record = HERE / "results" / f"{module}.json"
    record.parent.mkdir(exist_ok=True)
    orig_text = original_path(module).read_text(encoding="utf-8-sig")
    orig_imports = [l.split()[1] for l in split_header(orig_text)[0]]
    probe = HERE / "probes" / f"{module}.lean"
    probe.parent.mkdir(exist_ok=True)
    probe.write_text("import PlainMinImports\n" + orig_text, encoding="utf-8")
    plog = HERE / "logs" / f"probe-{module}.log"
    if "--reuse-probe" in sys.argv and plog.exists() and "PLAIN-MIN-IMPORTS" in plog.read_text(encoding="utf-8"):
        code, out = 0, plog.read_text(encoding="utf-8")
    else:
        code, out = run(["--probe", str(probe)], plog)
    m = re.findall(r"^PLAIN-MIN-IMPORTS ?(.*)$", out, re.M)
    if code or not m:
        print(f"{module}: probe failed ({code})"); suggested = None
    else:
        suggested = m[-1].split()
    attempts = []
    if suggested is not None:
        # Project imports stay as written: `#print axioms` audits use them, and
        # they add no external closure beyond what the theorem bodies need.
        project = [x for x in orig_imports if not external(x)]
        ext_s = [x for x in suggested if external(x)]
        pruned = project + [x for x in ext_s if x not in SUSPECT]
        attempts.append(("pruned", pruned))
        if len(pruned) != len(project) + len(ext_s):
            attempts.append(("suggested", project + ext_s))
    attempts.append(("original", orig_imports))
    tried = []
    for label, imps in attempts:
        write_imports(module, imps)
        code, out = run(["--build", module], HERE / "logs" / f"build-{module}-{label}.log")
        tried.append({"label": label, "imports": imps, "exit": code})
        print(f"{module}: {label} -> exit {code}", flush=True)
        if code == 0:
            break
    record.write_text(json.dumps({"module": module, "original": orig_imports, "suggested": suggested,
                                  "attempts": tried, "final": tried[-1]["imports"] if tried[-1]["exit"] == 0 else None},
                                 indent=1), encoding="utf-8")
    return 0 if tried[-1]["exit"] == 0 else 1

if __name__ == "__main__":
    raise SystemExit(main())
