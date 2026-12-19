"""Locate the true minimum on the row with the smallest submitted enclosure."""

from flint import arb_series, ctx

from intervals import Row, bisect_1d, exact, interval, load


def derivative(row, u, high):
    # First-order series at every center in the closed ball u.
    U = arb_series([u, 1], 2)
    v = row.c * U
    pv, mv = v.exp(), (-v).exp()
    K = (pv - mv) / U
    pK = row.q * row.c.exp() * K / 2
    ell = 1 - 2 * pK * row.anchor
    g = pK / ell

    def W(t):
        if t[0] > row.L:
            return arb_series([1], 2)
        if not t[0] < row.L:
            raise AssertionError("Split at the weight breakpoint")
        return 1 - row.h * row.L / 4 + row.h / row.L * (t - exact(row.L) / 2)**2

    WU = W(U)
    D = pK * K * U * (4 * v).exp() / WU
    kappa = D / (K * ell)
    s = 1 - U if high else U
    outside = row.F + (row.B - row.F) * U / exact(row.right)
    outside += row.b * row.c - kappa * row.fo
    terms = [z**2 * j * WU * (4 * v * (j - 1)).exp() / (4 * g * W(j * U))
             for j, z in enumerate(row.harmonics, 2)]
    return (pv - 2 * row.c.sinh() - D * (2 * row.c + row.h / 2)
            - K * ell * (s * row.A(U) + (1-s) * outside + g * row.anchor**2
                         + sum(terms)))[1]


if __name__ == "__main__":
    ctx.prec = 320
    ctx.cap = 2
    data = load()[30]
    for perturb in (False, True):
        row = Row(data, perturb)
        for high in (False, True):
            l, U = row.left, row.right
            assert 28 * U < row.L < 29 * l
            count, floor = bisect_1d(l, U, lambda u: derivative(row, u, high))
            u = exact(l)
            s = 1 - u if high else u
            minimum = row.scalar(u, s)[0]
            print(f"perturb={perturb} s={'1-u' if high else 'u'} "
                  f"derivative floor={floor[0]} on {count} cells, "
                  f"minimum attained at {l}: {minimum}, lower={minimum.lower()}")

        # Re-evaluate the exact endpoint and the first few closed dyadic cells.
        # Their enclosures depend on evaluation formula and subdivision.
        if not perturb:
            for n in (16, 32, 64):
                u = interval(l, l + (U - l) / n)
                print(f"first 1/{n} cell, direct enclosure {row.scalar(u, u)[0]}")
