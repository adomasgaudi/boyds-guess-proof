"""Generate and validate the 29-row exact witnesses on CPU."""

import argparse
from concurrent.futures import ProcessPoolExecutor
from fractions import Fraction as Q
from math import gcd
from pathlib import Path
import time

from common import (CANDIDATE, GENERATED, HERE, SHARED, below_normal, digest, dump, load,
                    read_columns, witness_manifest)

from emit_taylor import fixed_data, precise_radius
from factors import exclusion, fmpz_poly, irreducibility, kronecker
from generate import DEN, SCALE as BOX_SCALE, exp_box
from scalars import endpoint_bounds, head_witness, parameters, radial_tail, row_witness, strip_bounds
from taylor_circles import SCALE, partition_fixed, point_estimate


def factor_evidence(rows):
    frozen = load(SHARED / "generated" / "factors.json")["polynomials"]
    evidence = list(frozen)
    ids = {tuple(p["coeffs"]): i for i, p in enumerate(evidence)}
    for p in sorted({tuple(p[::-1]) for row in rows for p, _ in row["weights"]} - ids.keys()):
        poly = fmpz_poly(list(p))
        content, factors = poly.factor()
        (factor, multiplicity), = factors
        assert content == multiplicity == 1 and factor == poly and gcd(*p) == 1, p
        cyclotomic = 8 if p == (1, 0, 0, 0, 1) else None
        modular, remaining = irreducibility(p) if cyclotomic is None else ([], [])
        ids[p] = len(evidence)
        evidence.append({"coeffs": p, "content": 1, "factors": [
            {"coeffs": p, "multiplicity": 1, "modular": modular,
             "kronecker": [kronecker(p, d) for d in remaining], "cyclotomic": cyclotomic}]})

    table = []
    for row in rows:
        selected = []
        for descending, weight in row["weights"]:
            p = tuple(reversed(descending))
            idx = ids[p]
            assert tuple(evidence[idx]["factors"][0]["coeffs"]) == p
            witness = exclusion(p, Q(row["upper"]), row["open_upper"])
            selected.append([idx, weight, [witness]])
        table.append(selected)

    dump(GENERATED / "factors.json", {"polynomials": evidence, "rows": table,
                                    "first_new": len(frozen)})
    print(f"{len(evidence) - len(frozen)} new auxiliaries, "
          f"{sum(map(len, table))} exclusions", flush=True)


def tiled(cells, left, right):
    edge = left
    for a, b, _ in cells:
        assert Q(a) == edge < Q(b)
        edge = Q(b)
    assert edge == right


def validate_scalar(row, result):
    assert result["head"] == head_witness(row)
    head = result["head"][1]
    tiled(head, Q(0), Q(1, 2))
    assert all(gap > 0 for _, _, gap in head)
    tiled(result["u_cells"], Q(row["left"]), Q(row["upper"]))
    caps = [tuple(map(Q, cap)) for cap in row["caps"][1:]]
    for a, b, cell in result["u_cells"]:
        p = parameters(row, Q(a), Q(b))
        assert tuple(cell["endpoints"]) == tuple(endpoint_bounds(row, Q(a), Q(b), p))
        assert tuple(cell["tail"]) == tuple(radial_tail(row, p))
        assert min(*cell["endpoints"], *cell["tail"]) > 0
        for ((lo, lc), (hi, hc)), strip in zip(zip(caps, caps[1:]), cell["strips"], strict=True):
            tiled(strip, lo, hi)
            for left, right, gap in strip:
                assert 0 < gap == strip_bounds(row, p, lo, hi, lc, hc, Q(left), Q(right))


def taylor_witness(row, cap):
    depth, height = map(Q, row["caps"][cap])
    radius = exp_box(-depth)
    lift = SCALE // (2 * BOX_SCALE)
    ball = (radius.lo + radius.hi) * lift, (radius.hi - radius.lo) * lift
    target = (2 * DEN * height * BOX_SCALE).__floor__() * (SCALE // BOX_SCALE)
    harmonic, weights = fixed_data(row, ball)
    precise = False
    try:
        cells = partition_fixed(harmonic, weights, target, cap)
    except ArithmeticError:
        precise = True
        ball, _, _ = precise_radius(-depth)
        harmonic, weights = fixed_data(row, ball)
        target = (2 * DEN * height * SCALE).__floor__()
        cells = partition_fixed(harmonic, weights, target, cap)
    edge = -SCALE
    for left, right, bound in cells:
        assert left == edge < right
        center = (left + right) // 2
        assert point_estimate(harmonic, weights, center, right - center) == bound <= target
        edge = right
    assert edge == SCALE
    return {"precise": precise, "cells": cells}


def prepare_row(task):
    i, row = task
    start = time.monotonic()
    scalar = row_witness(row)
    validate_scalar(row, scalar)
    dump(GENERATED / f"row{i:02}_scalar.json", scalar)
    witnesses = [taylor_witness(row, j) for j in range(len(row["caps"]))]
    dump(GENERATED / f"row{i:02}_taylor.json", witnesses)
    counts = row_counts(scalar, witnesses)
    counts["seconds"] = round(time.monotonic() - start, 2)
    print(f"row {i:02}: {sum(counts['taylor'])} Taylor cells, {counts['head']} head, "
          f"{counts['scalar']} scalar, {counts['inward']} inward, {counts['seconds']:.2f} s",
          flush=True)
    return counts


def row_counts(scalar, witnesses):
    return {"head": len(scalar["head"][1]), "scalar": len(scalar["u_cells"]),
            "inward": sum(len(s) for _, _, c in scalar["u_cells"] for s in c["strips"]),
            "taylor": [len(w["cells"]) for w in witnesses]}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--source", type=Path, default=CANDIDATE)
    parser.add_argument("--jobs", type=int, choices=range(1, 7), default=5)
    args = parser.parse_args()
    below_normal()
    rows = read_columns(args.source)
    dump(HERE / "columns-29.json", rows)
    candidate = args.source.resolve()
    display = candidate.relative_to(HERE.parents[1]) if candidate.is_relative_to(HERE.parents[1]) else candidate
    dump(HERE / "source-29.json", {"source": str(display), "sha256": digest(candidate)})
    # The parent also generates factor witnesses, so it counts against the CPU limit.
    if args.jobs == 1:
        factor_evidence(rows)
        counts = list(map(prepare_row, enumerate(rows, 1)))
    else:
        with ProcessPoolExecutor(max_workers=args.jobs - 1, initializer=below_normal) as pool:
            results = pool.map(prepare_row, enumerate(rows, 1))
            factor_evidence(rows)
            counts = list(results)
    dump(GENERATED / "counts.json", counts)
    dump(GENERATED / "witness-manifest.json", witness_manifest())
    print(f"{len(rows)} rows, {sum(len(r['taylor']) for r in counts)} caps, "
          f"{sum(sum(r['taylor']) for r in counts)} Taylor cells", flush=True)


if __name__ == "__main__":
    main()
