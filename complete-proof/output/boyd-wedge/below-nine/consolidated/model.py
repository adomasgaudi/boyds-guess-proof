"""Constants and exact factor exclusions for the combined Boyd dual."""

from fractions import Fraction as Q
from functools import lru_cache
from pathlib import Path
from ast import literal_eval
import csv
import gzip
import json

from flint import arb, fmpz_poly

HERE = Path(__file__).resolve().parent
C = Q(421807, 10**6)
ANCHOR = Q(21, 100)
DEN = 10**8
START = Q(4, 25)


def ball(value):
    value = Q(value)
    return arb(value.numerator) / value.denominator


@lru_cache(maxsize=None)
def factor(poly):
    _, factors = fmpz_poly(list(reversed(poly))).factor()
    return tuple(tuple(map(int, reversed(f))) for f, _ in factors)


@lru_cache(maxsize=None)
def isolate(poly):
    return fmpz_poly(list(reversed(poly))).complex_roots()


def excluded(poly, upper):
    degree = len(poly) - 1
    if degree * upper < 1 or poly[0] != 1 or abs(poly[-1]) != 1:
        return True
    if poly[1] * poly[-1] == poly[-2]:
        return True
    radius = ball(C * upper).exp()
    return any(abs(root) > radius for root, _ in isolate(poly))


def read_pool(mode):
    base = HERE.parent
    short_files = ["seven/pool.json", "blaschke/expanded_pool.json", "trace/dense-pool.json"]
    broad_files = ["ceiling/expanded-pool.json"] if mode != "short" else []
    polys = set()
    for source in short_files + broad_files:
        polys.update(map(tuple, json.loads((base / source).read_text(encoding="utf-8"))))
    for row in json.loads((base / "seven/columns.json").read_text(encoding="utf-8"))["pool"]:
        polys.add(tuple(row))
    if mode == "all":
        with gzip.open(base / "trace/large-factors.csv.gz", "rt", encoding="utf-8") as source:
            for row in csv.DictReader(source):
                polys.add(tuple(literal_eval(row["factor_descending"])))
    orientations = set()
    for p in polys:
        orientations.add(p)
        if abs(p[-1]) == 1:
            orientations.add(tuple(p[-1] * a for a in reversed(p)))
    orientations.update(tuple((-1)**j * a for j, a in enumerate(p)) for p in tuple(orientations))
    return sorted({f for p in orientations for f in factor(p)})


def j_value(x, width):
    t = 2 * width * x
    return 2 * width * (t - 1 + (-t).exp()) / t**2


def depth(u, alpha):
    alpha = ball(alpha)
    c = ball(C)
    limit = (alpha+c)*((alpha+c)/(alpha-c)).log()/2
    variance = 2*c*(1-u)/(arb(1).exp()*alpha)
    decay = (-2*limit).exp()
    kappa = (1-decay)/limit
    error = limit*(kappa-2*decay)*variance.sqrt()/2+2*limit**2*decay*variance
    T = c*(1-u)
    H = 1-kappa*T+error+(-2*alpha*u).exp()*(1-(-2*T).exp())
    return -H.log()/2, kappa/(2*H)


def exponent(lower, upper, width, tilt):
    v = ball(C * upper)
    return ball(lower * (4*C + tilt*(1-2*upper/width))) + ball((C*lower)**2)/(3*v.sinh()/v)
