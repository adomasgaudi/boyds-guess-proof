# L1 · Pointwise proximity

`BoydClean.Below.proximity` packages the fields specified by `Below-integration/INTERFACES.lean`. The pointwise estimate also works at the origin. At a nonzero root, `proximity_log` converts the bound to the logarithmic form when `H b ≠ 0`. The polynomial specialization obtains nonvanishing from the absence of a common root of a nonreciprocal irreducible polynomial and its reverse.

The functional proof uses Schwarz's lemma on the open disc with values in the closed disc. A Schur step removes one power of the shared jet. If the common value at zero has modulus one, the maximum modulus principle makes both functions constant on the disc. This also handles Schur iterates of degree zero.

For `t` in the unit interval, the proof uses the squared form of the pseudohyperbolic diameter bound

```text
((1 − t²) ‖x − y‖)² ≤ (2t)² (1 − ‖x‖²) (1 − ‖y‖²).
```

The same Möbius map multiplies both sides by the same positive factor. Multiplication by a point of modulus `r` replaces `t` with `rt`, using the square of the difference of the two square roots of the disc defects. Iterating through the shared jet yields `t = r^m`.

The polynomial specialization clears the two reverse-polynomial denominators in `blaschkeIn_sub_blaschkeOut`. The resulting polynomial numerator is divisible by `X^m`. Evaluation gives the analytic shared jet because both denominator values at zero are one.

## Guarded check

From Desktop/coding, stage `INTERFACES` using `output/boyd-wedge/review/Below-integration/stage.py`. Then run the following check in PowerShell.

```powershell
@'
import os
from pathlib import Path
import sys

lean = Path("godel-monodromy/lean").resolve()
review = Path("output/boyd-wedge/review").resolve()
source = review / "Below-proximity" / "Proximity.lean"
circles = review / "Nine-circles-lean"
paths = [
    review / "Below-integration" / "objects",
    review / "Nine-integration" / "objects",
    review / "Nine-factors-lean" / "objects",
    circles / "objects-rows12",
    circles / "objects34",
    lean / ".lake/build/lib/lean",
    *lean.glob(".lake/packages/*/.lake/build/lib/lean"),
]
sys.path.insert(0, str(lean / "GodelMonodromy/BoydClean/Reciprocal"))
from check import run
os.chdir(lean)
os.environ["LEAN_PATH"] = os.pathsep.join(map(str, paths))
os.environ["PATH"] = os.pathsep.join((str(Path.home() / ".elan/bin"), os.environ["PATH"]))
raise SystemExit(run(["lean", "-j2", "--root=" + str(source.parent), str(source)]))
'@ | python -B -
```
