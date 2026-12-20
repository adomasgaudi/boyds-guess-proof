"""Emit cheap kernel arithmetic for the unit cap (cap 1) of chosen rows.

Cap 1 sits at log r = 0, so its radius is exactly 1 and its weight coefficients are exact
multiples of 2^112. With dyadic cell endpoints, most intermediate Nat literals in
`TK.cellsOK` then have their low 64 bits all zero. Lean hashes a Nat literal as
`UInt64.ofNat v`, so these collide in the kernel's expression caches and the check slows
superlinearly with cells per declaration (about 21 s per cell in 8-cell chunks).

This emitter keeps the checker, data, target and cap proof unchanged. It only moves each
interior cell endpoint by an odd offset below 2^60 (about 2^-52 of the unit). The first and
last endpoints stay at -unit and unit, so `Taylor.covers` still holds and the cap module's
`TK.cap_of_ball` proof is unchanged. Every perturbed cell is checked first with an exact
Python port of `TK.cellsOK`; the kernel rechecks it anyway.

For each row it writes `generated/BelowCert29IRNNC01Arithmetic.lean` (namespace and
declarations as before) and points the cap module `BelowCert29TKRNNC01` at it. Rows whose
cap module is already staged, or whose old cap-1 arithmetic is compiling now, are skipped
unless `--force` is given.
"""

import argparse
import re
import sys
from pathlib import Path
from tempfile import TemporaryDirectory

from common import COUNT, GENERATED, HERE, below_normal, load, write

import emit_tk as tk
from emit_tk29 import rename

UNIT = 2**112
CAP = 1


# Exact port of BelowCertTKCompute (signed magnitudes are Python ints here).
def floor_div(a, d):
    return a // d if a >= 0 else -((-a + d - 1) // d)


def ceil_nat(n, d):
    return (n + d - 1) // d


def size(c):
    return sum(abs(x) for x in c)


def m_add(a, b):
    return [x + y for x, y in zip(a[0], b[0])], a[1] + b[1]


def m_scale(a, k):
    return [k * x for x in a[0]], abs(k) * a[1]


def m_div(a, d):
    return [floor_div(x, d) for x in a[0]], ceil_nat(a[1], d) + 6


def m_mul(a, b):
    p, q = a[0], b[0]
    low = [sum(p[i] * q[k - i] for i in range(k + 1)) for k in range(6)]
    high = [sum(p[i] * q[k + 6 - i] for i in range(k + 1, 6)) for k in range(5)]
    err = size(high) + a[1] * size(q) + b[1] * size(p) + a[1] * b[1]
    return [floor_div(x, UNIT) for x in low], ceil_nat(err, UNIT) + 6


def point(a):
    return [a, 0, 0, 0, 0, 0], 0


def upper(a):
    p = a[0]
    return (p[0] + abs(p[1]) + max(p[2], 0) + abs(p[3]) + max(p[4], 0) + abs(p[5]) + a[1])


def linear(a, c, h):
    p = a[0]
    co = [floor_div(c * p[0], UNIT)] + [floor_div(c * p[i] + h * p[i - 1], UNIT) for i in range(1, 6)]
    return co, ceil_nat(abs(h * p[5]) + a[1] * (abs(c) + abs(h)), UNIT) + 6


def translated(poly, c, h):
    m = point(0)
    for a, e in poly:
        m = m_add(linear(m, c, h), ([a, 0, 0, 0, 0, 0], e))
    return m


def log_upper(w):
    k = w.bit_length() - 1
    p = 2**k
    a, b = w - p, w + p
    b2 = b * b
    a2, b4 = a * a, b2 * b2
    b6, b8 = b4 * b2, b4 * b4
    b10, b12, b14 = b8 * b2, b8 * b4, b8 * b6
    series = a * (45045*b14 + a2*(15015*b12 + a2*(9009*b10 + a2*(6435*b8 +
             a2*(5005*b6 + a2*(4095*b4 + a2*(3465*b2)))))))
    gap = b2 - a2
    num, den = 2 * (series * gap + 45045 * a**15 * b2), 45045 * (b14 * b) * gap
    c = 6931471808 if k >= 112 else 6931471803
    x = (10000000000 * num + (k - 112) * c * den) * UNIT
    d = 10000000000 * den
    return -((-x) // d)  # Signed.ceil


def log_poly(m):
    s = m_mul(m, m)
    t = m_mul(s, m)
    u = m_mul(t, m)
    v = m_mul(u, m)
    return m_add(m_add(m_add(m_add(m, m_scale(m_div(s, 2), -1)), m_div(t, 3)),
                       m_scale(m_div(u, 4), -1)), m_div(v, 5))


def log_model(m):
    a = max(m[0][0], 0)
    if a == 0:
        return point(log_upper(max(1, upper(m))))
    eta = m_add(m_div(m_scale(m, UNIT), a), point(-UNIT))
    rho = size(eta[0]) + eta[1]
    if rho * 4 <= UNIT:
        p = m_add(point(log_upper(a)), log_poly(eta))
        return p[0], p[1] + ceil_nat(2 * rho**6, UNIT**5)
    return point(log_upper(max(1, upper(m))))


def estimate(harmonic, weights, c, h):
    m = translated(harmonic, c, h)
    for p, w in weights:
        m = m_add(m, m_scale(log_model(translated(p, c, h)), w))
    return upper(m)


def cells_ok(harmonic, weights, target, cells):
    for l, u in cells:
        c = floor_div(l + u, 2)
        if not (l <= u and estimate(harmonic, weights, c, u - c) <= target):
            return False
    return True


def covers(cells):
    return (cells[0][0] == -UNIT and cells[-1][1] == UNIT
            and all(a[1] == b[0] for a, b in zip(cells, cells[1:])))


def offset(i):
    """Odd, in [2^59, 2^60), pseudo-random low bits."""
    return ((0x9E3779B97F4A7C15 * (i + 1)) % 2**59) | 2**59 | 1


def off_dyadic(cells):
    bounds = [cells[0][0]] + [u for _, u in cells]
    moved = [bounds[0]] + [b + offset(i) for i, b in enumerate(bounds[1:-1])] + [bounds[-1]]
    assert all(a < b for a, b in zip(moved, moved[1:]))
    return list(zip(moved, moved[1:]))


def lean_running(stems):
    import psutil
    found = set()
    for p in psutil.process_iter(["name", "cmdline"]):
        try:
            if (p.info["name"] or "").lower().startswith("lean"):
                for a in p.info["cmdline"] or ():
                    stem = re.sub(r"\.lean$", "", (a or "").replace("\\", "/").split("/")[-1])
                    if stem in stems:
                        found.add(stem)
        except psutil.Error:
            pass
    return found


def emit(index, row, chunk, force, redirect=True):
    cap_module = f"BelowCert29TKR{index:02}C01"
    old = f"{cap_module}Arithmetic"
    new = f"BelowCert29IR{index:02}C01Arithmetic"
    cap_path = GENERATED / f"{cap_module}.lean"
    if redirect and not cap_path.is_file():
        return f"row {index:02}: skipped, {cap_module}.lean not found (cap 1 is not alone in its module)"
    if redirect and (HERE / "objects" / f"{cap_module}.olean").is_file() and not force:
        return f"row {index:02}: skipped, {cap_module} is already staged"
    old_family = {p.stem for p in GENERATED.glob(f"{old}*.lean")}
    busy = lean_running(old_family | {cap_module})
    if redirect and busy and not force:
        return f"row {index:02}: skipped, compiling now: {', '.join(sorted(busy))}"

    w = tk.witness(row, CAP)
    cells = [(l, u) for l, u, _ in w.cells]
    moved = off_dyadic(cells)
    assert covers(moved), index
    assert cells_ok(w.harmonic, w.weights, w.target, moved), f"row {index}: perturbed cells fail"
    w.cells = [(l, u, None) for l, u in moved]

    scope = f"TKR{index:02}C{CAP:02}"
    with TemporaryDirectory(dir=HERE) as scratch:
        tk.OUTPUT = Path(scratch)
        tk.write_module("I", ["BelowCertTKCompute"],
                        [f"namespace {scope}", *tk.numbers(w, w.cells, chunk), f"end {scope}",
                         f"#print axioms {scope}.tArithmetic", ""])
        text = rename((tk.OUTPUT / "I.lean").read_text(encoding="utf-8"))
    text = text.replace("-- Generated by emit_tk.py.",
                        "-- Generated by emit_inner29.py (cap 1, off-dyadic cell endpoints).")
    write(GENERATED / f"{new}.lean", text)

    if not redirect:
        return f"row {index:02}: {new}, {len(moved)} cells (cap module untouched)"
    cap_text = cap_path.read_text(encoding="utf-8")
    if f"import {new}\n" not in cap_text:
        assert f"import {old}\n" in cap_text, cap_module
        write(cap_path, cap_text.replace(f"import {old}\n", f"import {new}\n"))
    return f"row {index:02}: {new}, {len(moved)} cells, {cap_module} now imports it"


def main():
    parser = argparse.ArgumentParser(description=__doc__,
                                     formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("rows", nargs="*", type=int)
    parser.add_argument("--chunk", type=int, default=8)
    parser.add_argument("--force", action="store_true",
                        help="also rewrite rows whose cap 1 is staged or compiling")
    parser.add_argument("--no-redirect", action="store_true",
                        help="write only the IRNN module; leave the cap module alone")
    parser.add_argument("--restore", action="store_true",
                        help="point the cap modules back at the original arithmetic")
    args = parser.parse_args()
    below_normal()
    rows = load(HERE / "columns-29.json")
    for index in args.rows or range(1, COUNT + 1):
        if args.restore:
            path = GENERATED / f"BelowCert29TKR{index:02}C01.lean"
            if path.is_file():
                write(path, path.read_text(encoding="utf-8").replace(
                    f"import BelowCert29IR{index:02}C01Arithmetic\n",
                    f"import BelowCert29TKR{index:02}C01Arithmetic\n"))
                print(f"row {index:02}: restored", flush=True)
            continue
        print(emit(index, rows[index - 1], args.chunk, args.force, not args.no_redirect), flush=True)


if __name__ == "__main__":
    sys.exit(main())
