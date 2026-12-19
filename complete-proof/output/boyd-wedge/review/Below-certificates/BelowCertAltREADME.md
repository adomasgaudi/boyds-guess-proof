# Stationary-point circle certificates

The checker bounds the circle potential by evaluating it at the two endpoints and on brackets around the maxima. It produces `LogCircleCap`, the predicate consumed by the existing row interface. `BelowCertAltR65Circles` assembles the individual cap statements into `LogCircleCertificates row65`.

## Certificate

At the rational radius, the real harmonic term and each squared norm are integer polynomials in `x = cos θ` divided by positive integer constants. The denominator-cleared derivative of the potential is a single integer polynomial. The circle's half-angle chart satisfies `x = (1 - t²) / (1 + t²)` for `t = tan(θ/2)`.

Each dyadic leaf represents the same derivative numerator using homogeneous integer coefficients. On a leaf `[l,u]`, the positive projective variable is `(x-l)/(u-x)`. The polynomial in that variable has the signs of the leaf's Bernstein controls. At most one sign variation gives at most one interior zero by Descartes' rule. The leaf checks both endpoint signs. A positive-to-negative leaf also checks the signs on either side of its supplied maximum bracket.

The continuous surrogate is the modulus of `exp(g(z)) ∏ Q_j(z)^(2*w_j)`. At a positive maximum every squared norm is positive because the weights in the certificate are strictly positive. Its derivative has the sign of the integer numerator there. Strict ascent excludes every isolated stationary point outside the value brackets. The maximum-modulus principle transfers the cap at the rational radius to the original radius. This also covers a vanishing auxiliary on the target circle, including the unit circle.

## Reproduce

Run from this directory. The emitter reads the frozen columns and writes new `BelowCertAlt` modules under `generated`. Guarded staging runs one Lean compiler at a time. `--retry` waits on exit 75.

```powershell
python -B BelowCertAltEmit.py --row 65 --cap 0 --packed-roots --split-arithmetic
python -B stage.py BelowCertAltStationary BelowCertAltBernstein BelowCertAltRootCover --retry
python -B stage.py BelowCertAltExact BelowCertAltValue BelowCertAltCircle --retry
python -B stage.py BelowCertAltPacked BelowCertAltPackedNumerator --retry
python -B stage.py BelowCertAltR65C00Data BelowCertAltR65C00Roots BelowCertAltR65C00Values BelowCertAltR65C00 --retry
```

For the full row, emit and stage all caps before staging the bundle.

```powershell
python -B BelowCertAltEmit.py --row 65 --all-caps --packed-roots
$caps = 0..63 | ForEach-Object { 'BelowCertAltR65C{0:00}' -f $_ }
python -B stage.py @caps BelowCertAltR65Circles --retry
```

Arithmetic reductions use `decide +kernel`. The packed path checks the emitted numerator by evaluating the factored formula at an integer base whose digits uniquely determine the coefficients. Interval changes then use exact signed-digit extraction. The split mode stages the numerator, root cover, and value bounds as separate modules. The stage runner audits the arithmetic and final cap theorem and prints compiler elapsed time. The Lean profiler reports kernel type-checking time separately.

## Witness generation

| Row / cap | Sign leaves | Logarithmic value checks | Certified normalized slack, rounded down |
|---|---:|---:|---:|
| 65 / 0 | 42 | 19 | 0.00005827 |
| 65 / 63 | 1 | 2 | 0.00005999 |
| 65 / all 64 | 497 | 343 | 0.00000113 minimum |

These are exact Python preflight results for the emitted witnesses. A value check evaluates the weighted logarithm bound for all the auxiliaries on one endpoint or bracket.

## Kernel status

The stationary-point theorem, exact projective root cover, interval value theorem, disk transfer, packed arithmetic equivalences, and cap-0 derivative numerator passed their Lean audits. Each depends only on `propext`, `Classical.choice`, and `Quot.sound`. For cap 0 the numerator's kernel type check took 6.68 s, with 26.89 s of compiler elapsed time. The root and value modules still need successful guarded checks.

The full-width packed root check reached 18.4 GiB of private committed memory. Four-leaf groups reached 8.2 GiB and recomputed ancestors. Their source contains 142 substitutions across 15 groups, compared with 83 unique substitutions on the tree. The trace below accounts for the large integer payload in the arithmetic itself, before Lean's allocation overhead.

## Lower-memory root arithmetic

The Python replay clips every coefficient vector before passing it on to the next substitution. It uses an exact integer error invariant and keeps the original leaf cuts and maximum brackets.

| Row / cap | Retained bits per coefficient | Packed bit-span bound | Summed packed state payload | Leaves with certified signs |
|---|---:|---:|---:|---:|
| 65 / 0 | Full width | 2,671,292 bits | 5.841 GiB | 42 of 42 |
| 65 / 0 | 1,536 | 345,732 bits | 0.786 GiB | 42 of 42 |
| 65 / 0 | 1,792 | 393,860 bits | 0.896 GiB | 42 of 42 |

The summed payload is the Python trace of the accumulator and power at every packed Horner step and the remainder after every unpacking step, across the 83 unique substitutions. It measures the sizes of the integer states, independent of which states Lean keeps live. The 1,792-bit run passes all 497 leaves across the 64 row-65 caps. At 1,536 bits two leaves elsewhere in the row are uncertain. The outer caps of rows 30 and 1 pass at 2,048 and 3,584 bits respectively.

Write the exact coefficient vector as `q = S p + e`, with positive dyadic scale `S` and `‖e‖₁ ≤ S E`. For a substitution with linear forms `a u + b v` and `c u + d v`, set `W = max(1, |a| + |b|, |c| + |d|)`. On a vector of length `N`, the substitution is linear and its coefficient sum norm is bounded by `W^N`. This follows by expanding the two powers in each basis term and using submultiplicativity of the coefficient sum norm. Applying it to `e` bounds the transformed error by `S W^N E`.

After each substitution, divide the retained vector by `2^j` and round each coefficient down. Change the scale to `S 2^j` and the error to `ceil(W^N E / 2^j) + N` when `j > 0`. The added `N` covers the sum of the discarded remainders. For `j = 0` use `W^N E`. A coefficient with retained magnitude greater than `E` has the same strict sign as the corresponding exact coefficient. The existing Descartes argument then applies with the original bracket signs evaluated on the exact numerator.

The remaining Lean work for clipping is to prove the coefficient-list linearity of the substitution, apply the existing coefficient sum bound to the residual, and transfer strict signs to the exact controls. Reusing verified clipped vectors at group boundaries also avoids recomputing the shared prefixes. The clipped replay has Python verification.

```powershell
python -B BelowCertAltMemory.py --row 65 --cap 0 --bits 1536 --bits 1792 --verify --trace-packed
python -B BelowCertAltMemory.py --row 65 --all-caps --bits 1792 --skip-exact
```
