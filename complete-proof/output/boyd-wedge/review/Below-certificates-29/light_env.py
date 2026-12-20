"""Light build environment for TK/I-cap arithmetic modules (no `import Lean`, so ~1.7 GiB less commit).

The arithmetic modules import only BelowCertTKCompute, whose chain starts with `import Lean` in the
shared BelowCertTaylorCompute, although nothing in it uses Lean. `light/` holds byte copies of the three
compute modules with that one line blanked. This script compiles them into `objects-light/` through the
shared guard, then checks with CompareOleans.lean that every declaration in each light object equals the
one in the canonical object (name, universe parameters, type, value, kernel fields). Only then does it
write `objects-light/receipt.json`, binding the SHA-256 of all six objects.

stage.py builds an arithmetic module against `objects-light/` only while that receipt matches the
current canonical and light objects. The module's own source is unchanged, its olean records the import
`BelowCertTKCompute` by name, and every declaration it refers to is identical in both environments, so
the kernel check transfers exactly; wrappers keep importing the canonical chain.

  python -B light_env.py           # build (if needed) and verify
"""
import hashlib
import json
import os
from pathlib import Path
import sys

HERE = Path(__file__).resolve().parent
CANON = HERE.parent / "Below-certificates" / "objects"
LIGHT_SRC = HERE / "light"
LIGHT = HERE / "objects-light"
RECEIPT = LIGHT / "receipt.json"
CHAIN = ["BelowCertTaylorCompute", "BelowCertTaylorFastCompute", "BelowCertTKCompute"]
GUARD = HERE.parents[3] / "godel-monodromy/lean/GodelMonodromy/BoydClean/Reciprocal"


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def fingerprint():
    return {m: {"canonical": sha(CANON / f"{m}.olean"), "light": sha(LIGHT / f"{m}.olean"),
                "source": sha(LIGHT_SRC / f"{m}.lean")} for m in CHAIN}


def valid():
    """True when the receipt matches the objects on disk now."""
    try:
        return json.loads(RECEIPT.read_text(encoding="utf-8"))["objects"] == fingerprint()
    except (OSError, ValueError, KeyError):
        return False


def guarded(cmd, peak_mib):
    sys.path.insert(0, str(GUARD))
    import check
    os.environ["BOYD_LEAN_PEAK_MIB"] = str(peak_mib)
    os.environ["BOYD_LEAN_WAIT"] = "1800"
    os.environ["PATH"] = os.pathsep.join((str(Path.home() / ".elan/bin"), os.environ["PATH"]))
    return check.run(cmd)


def main():
    LIGHT.mkdir(exist_ok=True)
    os.environ["LEAN_PATH"] = str(LIGHT)
    for m in CHAIN:
        target = LIGHT / f"{m}.olean"
        if target.is_file() and target.stat().st_mtime_ns > (LIGHT_SRC / f"{m}.lean").stat().st_mtime_ns:
            continue
        code = guarded(["lean", "-j1", f"--root={LIGHT_SRC}", str(LIGHT_SRC / f"{m}.lean"), "-o", str(target)], 1200)
        if code:
            print(f"{m}: light build failed ({code})")
            return code
    args = [str(p) for m in CHAIN for p in (CANON / f"{m}.olean", LIGHT / f"{m}.olean")]
    code = guarded(["lean", "-j1", "--run", str(LIGHT_SRC / "CompareOleans.lean"), *args], 2600)
    if code:
        RECEIPT.unlink(missing_ok=True)
        print("Light objects differ from the canonical ones: no receipt.")
        return code
    RECEIPT.write_text(json.dumps({"objects": fingerprint(), "check": "CompareOleans.lean"}, indent=1))
    print("Light environment verified:", RECEIPT)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
