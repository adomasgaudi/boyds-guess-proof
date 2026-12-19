# L3 coefficient inequality

The entry point is `BoydClean.Below.coefficients : Coefficients`, with definitions and hypotheses from `Below-integration/INTERFACES.lean`. The bound is equation (4) of the proximity proof. The energy budget and its summability and positivity facts enter through L2. Each row supplies a `HeadCertificate`, including the first-half multiplier bound.

- `Carlson.lean` applies the finite Schur contraction to the coefficient of degree `k+r` in `g * p * p`. The test series `p = 1 + X^r * Q` uses conjugate-reversed coefficients. The even midpoint contributes a diagonal term bounded by the constant coefficient's norm.
- `Head.lean` identifies the normalized polynomial quotient with the existing closed-radius Schur jet. It derives the exact recursion, first-mismatch identity, and interpolated coefficient penalty.
- `Coefficient.lean` uses the existing weighted prefix contraction, proves the multiplier bound on the second half and at the midpoint, and derives the exponential energy conversion. It reserves modes `m, 2m, …, Nm` before applying the signed trace estimate.

The proof uses the real and complex finite-convolution Schur predicates from the integration interface. The odd estimate covers every natural `k`. The even estimate covers `k ≥ 1`.

## Checked exports

The `Coefficients` bundle supplies the following fields from the staged interface.

| Field | Statement |
|---|---|
| `quotient_contracts` | `IsSchur (scaledQuotient P)` and `coeff 0 (scaledQuotient P) = c` under `NonReciprocalUnit P` and `SmallHouse P`. |
| `exact_head` | Equation (5) for every `1 ≤ j < m`, in terms of the direct and inverse power sums. |
| `mismatch_recursion` | `1 ≤ abs Z` and the signed coefficient identity at degree `m`. |
| `carlson_even`, `carlson_odd` | Carlson's two coefficient bounds for complex Schur series. The real forms are also exported in `Carlson.lean`. |
| `head_penalty` | The `σ`-interpolated Parseval and Carlson penalty. |
| `weighted_transport` | Abel transport of the square penalty from the quotient jet to the error coefficients, using `Spectral`. |
| `conversion_le` | `headConversion u (u * x) ≤ exp (-headTilt * (1 - x)) * headConversion u u` for `0 < x ≤ 1` on a certified row. |
| `inequality_four` | Equation (4) under the L2 energy budget, with harmonics `m, 2m, …, Nm` reserved and the sign of `Z` included in the moments. |

## Guarded reproduction

Run this command from `Desktop/coding` after staging the integration interface and the nine-slope dependencies.

```powershell
@'
import os
from pathlib import Path
import sys

lean = Path.cwd() / "godel-monodromy" / "lean"
review = Path.cwd() / "output" / "boyd-wedge" / "review"
folder = review / "Below-coefficients"
guard = lean / "GodelMonodromy" / "BoydClean" / "Reciprocal"
sys.path.insert(0, str(guard))
from check import run

os.chdir(lean)
libs = [
    folder, review / "Below-integration" / "objects",
    review / "Nine-integration" / "objects",
    review / "Nine-factors-lean" / "objects",
    review / "Nine-circles-lean" / "objects-rows12",
    review / "Nine-circles-lean" / "objects34",
    lean / ".lake/build/lib/lean",
    *lean.glob(".lake/packages/*/.lake/build/lib/lean"),
]
os.environ["LEAN_PATH"] = os.pathsep.join(map(str, libs))
os.environ["PATH"] = os.pathsep.join((str(Path.home() / ".elan/bin"), os.environ["PATH"]))
for module in ("Carlson", "Head", "Coefficient"):
    print(f"Guarded Lean check of {module}.lean", flush=True)
    source = folder / (module + ".lean")
    status = run(["lean", "-j2", "--root=" + str(folder), str(source),
                  "-o", str(folder / (module + ".olean"))])
    if status:
        sys.exit(status)
'@ | python -B -
```

See `verification.log` for the compiler results and axiom audit.
