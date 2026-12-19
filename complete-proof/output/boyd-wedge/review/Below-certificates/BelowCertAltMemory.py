"""Replay the stationary trees with bounded-width integer coefficients."""

import argparse
from dataclasses import dataclass
import json

from flint import fmpz, fmpz_poly

from BelowCertAltEmit import cap_witness, source_rows


ROOT = (1, 1, -1, 1)
LEFT = (2, 1, 0, 1)
RIGHT = (1, 0, 1, 2)


def substitute(cs, matrix):
    a, b, c, d = matrix
    left = fmpz_poly([a, b])
    right = fmpz_poly([c, d])
    power = fmpz_poly([1])
    result = fmpz_poly()
    for k in reversed(cs):
        result = k * power + right * result
        power *= left
    result = [int(k) for k in result.coeffs()]
    return result + [0] * (len(cs) - len(result))


def norm_bound(matrix):
    a, b, c, d = matrix
    return max(1, abs(a) + abs(b), abs(c) + abs(d))


def clip(cs, prec, shift=0, error=0):
    """Keep the invariant ‖exact - 2**shift * cs‖₁ ≤ 2**shift * error."""
    extra = max(0, max(abs(k).bit_length() for k in cs) - prec)
    if extra:
        cs = [k >> extra for k in cs]
        error = ((error + (1 << extra) - 1) >> extra) + len(cs)
    return cs, shift + extra, error


@dataclass
class Profile:
    leaves: int = 0
    uncertain: int = 0
    variations: int = 0
    max_radix_bits: int = 0
    max_packed_bits: int = 0
    total_packed_bits: int = 0
    traced_state_bits: int = 0

    def observe(self, cs, matrix, trace):
        limit = norm_bound(matrix) ** len(cs) * sum(map(abs, cs))
        radix_width = max(1, (2 * limit).bit_length())
        span = len(cs) * radix_width
        self.max_radix_bits = max(self.max_radix_bits, radix_width)
        self.max_packed_bits = max(self.max_packed_bits, span)
        self.total_packed_bits += span
        if trace:
            a, b, c, d = matrix
            value, power = fmpz(0), fmpz(1)
            for k in reversed(cs):
                value = k * power + c * value + ((d * value) << radix_width)
                power = a * power + ((b * power) << radix_width)
                self.traced_state_bits += abs(value).bit_length() + abs(power).bit_length()
            unpacked = []
            for _ in cs:
                rest = (value + limit) >> radix_width
                unpacked.append(int(value - (rest << radix_width)))
                value = rest
                self.traced_state_bits += abs(value).bit_length()
            assert value == 0
            return unpacked


def replay(tree, numerator, precision=None, verify=False, trace=False):
    profile = Profile()
    initial = (numerator, 0, 0) if precision is None else clip(numerator, precision)

    def visit(node, state, matrix, exact):
        cs, shift, error = state
        unpacked = profile.observe(cs, matrix, trace)
        next_cs = substitute(cs, matrix)
        if trace:
            assert unpacked == next_cs
        next_error = error * norm_bound(matrix) ** len(cs)
        if precision is not None:
            next_cs, shift, next_error = clip(next_cs, precision, shift, next_error)
        if exact is not None:
            exact = substitute(exact, matrix)
            residual = sum(abs(a - (b << shift)) for a, b in zip(exact, next_cs, strict=True))
            assert residual <= next_error << shift
        if node.children:
            left, right = node.children
            visit(left, (next_cs, shift, next_error), LEFT, exact)
            visit(right, (next_cs, shift, next_error), RIGHT, exact)
            return
        profile.leaves += 1
        if any(abs(c) <= next_error for c in next_cs):
            profile.uncertain += 1
            return
        signs = [c > 0 for c in next_cs]
        if sum(a != b for a, b in zip(signs, signs[1:])) > 1:
            profile.variations += 1
        assert (node.bracket is not None) == (signs[0] and not signs[-1])

    visit(tree, initial, ROOT, numerator if verify else None)
    return vars(profile)


def case(row_index, cap, row, precisions, verify, exact_baseline, trace):
    _, _, _, _, tree, derivative, _, _, _ = cap_witness(row_index, cap, row)
    degree = len(row["gamma"]) + sum(len(p) - 1 for p, _ in row["weights"])
    numerator = [int(k) for k in derivative.coeffs()]
    numerator += [0] * (degree + 1 - len(numerator))
    probes = (None, *precisions) if exact_baseline else precisions
    for prec in probes:
        profile = replay(tree, numerator, prec, verify and prec is not None, trace)
        print(json.dumps({"row": row_index, "cap": cap, "bits": prec, **profile}), flush=True)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--row", type=int, default=65)
    parser.add_argument("--cap", type=int, action="append")
    parser.add_argument("--all-caps", action="store_true")
    parser.add_argument("--bits", type=int, action="append")
    parser.add_argument("--skip-exact", action="store_true", help="omit the full-width baseline")
    parser.add_argument("--verify", action="store_true", help="replay the exact residual at each transformation")
    parser.add_argument("--trace-packed", action="store_true", help="sum the bit lengths of all packed states")
    args = parser.parse_args()
    row = source_rows()[args.row - 1]
    caps = range(len(row["caps"])) if args.all_caps else args.cap or [0]
    for cap in caps:
        case(args.row, cap, row, args.bits or [1024, 1536], args.verify, not args.skip_exact, args.trace_packed)


if __name__ == "__main__":
    main()
