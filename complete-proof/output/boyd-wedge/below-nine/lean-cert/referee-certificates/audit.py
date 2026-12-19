"""Independent numerical certificate referee for proximity/proof.md, (6) and (7)."""

import argparse
from collections import Counter
from concurrent.futures import ProcessPoolExecutor
import ctypes
from fractions import Fraction as Q
from functools import lru_cache
from hashlib import sha256
import json
from pathlib import Path
import re

from flint import acb, arb, arb_series, ctx, fmpq, fmpq_poly, fmpz_poly


HERE = Path(__file__).resolve().parent
BASE = HERE.parent
REFERENCE = BASE.parent / 'proximity' / 'columns.json'
CANDIDATE = BASE / 'columns-lean.json'
C = Q(421807, 10**6)
START, END = Q(1, 9), Q(1, 3)
COEFFICIENT_SCALE = 10**8
SQUARE_SCALE = 10**12
SCREEN = Q(1, 10000)
TOLERANCE = Q(1, 10**7)


def ball(x):
    x = Q(x)
    return arb(fmpq(x.numerator, x.denominator))


def span(a, b):
    return ball(a).union(ball(b))


def rational(x):
    value = x.fmpq()
    return Q(int(value.p), int(value.q))


def decimal_bound(x, upward=False, digits=35):
    value = rational(x.upper() if upward else x.lower()) * 10**digits
    integer = -((-value.numerator) // value.denominator) if upward else value.numerator // value.denominator
    whole, part = divmod(abs(integer), 10**digits)
    return f'{"-" if integer < 0 else ""}{whole}.{part:0{digits}d}'


def ball_record(value):
    return [decimal_bound(value), decimal_bound(value, upward=True)]


def restrict_cpu(cores):
    kernel = ctypes.WinDLL('kernel32', use_last_error=True)
    kernel.GetCurrentProcess.restype = ctypes.c_void_p
    process = kernel.GetCurrentProcess()
    process_mask, system_mask = ctypes.c_size_t(), ctypes.c_size_t()
    if not kernel.GetProcessAffinityMask(ctypes.c_void_p(process), ctypes.byref(process_mask), ctypes.byref(system_mask)):
        raise ctypes.WinError(ctypes.get_last_error())
    eligible = [1 << i for i in range(ctypes.sizeof(ctypes.c_size_t)*8) if process_mask.value & (1 << i)]
    if not kernel.SetProcessAffinityMask(ctypes.c_void_p(process), ctypes.c_size_t(sum(eligible[:cores]))):
        raise ctypes.WinError(ctypes.get_last_error())
    if not kernel.SetPriorityClass(ctypes.c_void_p(process), 0x4000):
        raise ctypes.WinError(ctypes.get_last_error())
    kernel.GetPriorityClass.argtypes = [ctypes.c_void_p]
    if kernel.GetPriorityClass(process) != 0x4000:
        raise RuntimeError('BelowNormal priority verification failed')
    ctx.threads = 1
    return len(eligible[:cores])


def minimize(evaluate, boxes, *, screen=SCREEN, tolerance=TOLERANCE):
    """Enclose the minimum by a lower bound over leaves and an upper witness at a point."""
    def center(box):
        return tuple((left + right) / 2 for left, right in box)

    def point(where):
        return evaluate(tuple((x, x) for x in where))[1].upper()

    best, where_best = None, None
    for box in boxes:
        for where in (center(box), tuple(a for a, _ in box), tuple(b for _, b in box)):
            value = point(where)
            if best is None or value < best:
                best, where_best = value, where

    lower, worst = None, None
    leaves = 0
    stack = [(box, 0) for box in boxes]
    while stack:
        box, depth = stack.pop()
        enclosure, sample = evaluate(box)
        if sample.upper() < best:
            best, where_best = sample.upper(), center(box)
        target = min(ball(screen), best - ball(tolerance))
        bound = enclosure.lower()
        if not (bound >= target and (bound > 0 or best < 0)):
            if depth >= 52:
                raise ArithmeticError(f'unresolved interval {box} with enclosure {enclosure} and witness {best}')
            axis = depth % len(box)
            a, b = box[axis]
            m = (a+b)/2
            stack.extend((box[:axis]+(interval,)+box[axis+1:], depth+1) for interval in ((a,m),(m,b)))
            continue
        leaves += 1
        if lower is None or bound < lower:
            lower, worst = bound, box
    return {
        'status': 'PASS' if lower > 0 else 'FAIL',
        'lower': decimal_bound(lower), 'upper': decimal_bound(best, upward=True),
        'cells': leaves, 'worst_cell': [[str(a),str(b)] for a,b in worst],
        'witness_point': list(map(str, where_best)),
    }


def subintervals(a, b, count):
    cuts = [a + (b-a)*i/count for i in range(count+1)]
    return list(zip(cuts, cuts[1:]))


def solve_1d(function, cuts, *, derivative=False, prove_monotone=False, **strategy):
    def derivative_on(u,b):
        if callable(derivative):
            return derivative(u)
        return function(arb_series([u,arb(1)],prec=2),b)[1]

    if prove_monotone:
        slopes = [function(arb_series([span(a,b),arb(1)],prec=2),b)[1] for a,b in cuts]
        increasing = all(slope>0 for slope in slopes)
        if increasing or all(slope<0 for slope in slopes):
            point = cuts[0][0] if increasing else cuts[-1][1]
            value = function(ball(point),point)
            return {'status':'PASS' if value>0 else 'FAIL' if value<0 else 'UNRESOLVED',
                    'lower':decimal_bound(value,digits=70),'upper':decimal_bound(value,upward=True,digits=70),
                    'cells':len(cuts),'witness_point':[str(point)],'monotonicity':'increasing' if increasing else 'decreasing'}

    def evaluate(box):
        a, b = box[0]
        m = ball((a+b)/2)
        sample = function(m, b)
        if a == b:
            return sample, sample
        u = span(a,b)
        enclosure = function(u, b)
        if derivative and enclosure.is_finite():
            slope = derivative_on(u,b)
            centered = sample + (u-m)*slope
            if centered.is_finite():
                enclosure = enclosure.intersection(centered)
        return enclosure, sample

    result = minimize(evaluate, [(pair,) for pair in cuts], **strategy)
    point = Q(result['witness_point'][0])
    if ctx.prec != 512 or not derivative or point not in (cuts[0][0],cuts[-1][1]):
        return result
    value = function(ball(point),point)
    stack = [(a,b,0) for a,b in cuts]
    cells = 0
    while stack:
        a,b,depth = stack.pop()
        interval = span(a,b)
        natural = function(interval,b)
        if natural > value:
            cells += 1
            continue
        slope = derivative_on(interval,b) if natural.is_finite() else arb('nan')
        best_end = a if slope>0 else b if slope<0 else None
        if best_end is not None:
            if best_end == point or function(ball(best_end),b) > value:
                cells += 1
                continue
        elif evaluate(((a,b),))[0] > value:
            cells += 1
            continue
        if depth == 30 or cells >= 4096:
            return result
        mid = (a+b)/2
        stack.extend([(a,mid,depth+1),(mid,b,depth+1)])
    result.update({'lower':decimal_bound(value,digits=70),'upper':decimal_bound(value,upward=True,digits=70),
                   'cells':cells,'endpoint_minimum_proved':True})
    del result['worst_cell']
    return result


def check(condition, message):
    if not condition:
        raise ValueError(message)


def variation(polys, x):
    signs = []
    for p in polys:
        coefficient = p.leading_coefficient()
        signs.append((1 if coefficient > 0 else -1) * x**p.degree())
    return sum(a != b for a,b in zip(signs, signs[1:]))


def has_unit_circle_root(p):
    # z=(1+it)/(1-it), t real, covers the circle except z=-1.
    if p(-1) == 0:
        return True
    plus, minus = [fmpz_poly([1,1]), fmpz_poly([1,-1])]
    transformed = sum(int(p[j])*plus**j*minus**(p.degree()-j) for j in range(p.degree()+1))
    real = fmpq_poly([int(transformed[j])*(-1)**(j//2) if j%2==0 else 0 for j in range(p.degree()+1)])
    imag = fmpq_poly([int(transformed[j])*(-1)**(j//2) if j%2 else 0 for j in range(p.degree()+1)])
    gcd = real.gcd(imag)
    if gcd.degree() <= 0:
        return False
    gcd = gcd // gcd.gcd(gcd.derivative())
    sturm = [gcd, gcd.derivative()]
    while remainder := -(sturm[-2] % sturm[-1]):
        sturm.append(remainder)
    return variation(sturm, -1) > variation(sturm, 1)


@lru_cache(maxsize=None)
def factor_data(coeffs):
    polynomial = fmpz_poly(list(reversed(coeffs)))
    content, factors = polynomial.factor()
    product = fmpz_poly([content])
    for factor, exponent in factors:
        product *= factor**exponent
        unit, verified = factor.factor()
        check(unit == 1 and verified == [(factor,1)], f'noncanonical factor {factor}')
    check(product == polynomial, f'factorization reconstruction for {polynomial}')
    return int(content), [(tuple(map(int,reversed(factor.coeffs()))), exponent) for factor,exponent in factors]


@lru_cache(maxsize=None)
def root_data(coeffs):
    polynomial = fmpz_poly(list(reversed(coeffs)))
    roots = [z for z,m in polynomial.complex_roots() if m == 1]
    check(len(roots) == polynomial.degree(), f'root count for {polynomial}')
    # Independently certify the root box centers by Rouché on tiny discs.
    centers = [acb(z.real.mid(), z.imag.mid()) for z in roots]
    radius = arb(2)**(-(ctx.prec//2))
    for i, center in enumerate(centers):
        check(all(abs(center-other)>2*radius for other in centers[:i]), 'Rouché discs overlap')
        shifted = [acb(0)]
        for coefficient in coeffs:
            shifted = [shifted[0]*center+coefficient] + [
                shifted[j-1] + shifted[j]*center for j in range(1,len(shifted))
            ] + [shifted[-1]]
        check(abs(shifted[1])*radius > abs(shifted[0]) + sum(
            abs(a)*radius**j for j,a in enumerate(shifted[2:],2)), f'Rouché bound for {polynomial}')
    return [center+acb(arb(0,radius), arb(0) if center.imag == 0 else arb(0,radius)) for center in centers]


@lru_cache(maxsize=None)
def arithmetic_data(factor):
    p = fmpz_poly(list(reversed(factor)))
    trace = Q(-factor[1], factor[0])
    inverse = Q(-factor[-2],factor[-1]) if factor[-1] else None
    return trace, inverse, has_unit_circle_root(p)


def exclusions(factor, upper, open_upper):
    degree = len(factor)-1
    direct, inverse, unit_circle = arithmetic_data(factor)
    house = max(abs(z).lower() for z in root_data(factor))
    trial = ball(C*upper).exp().upper()
    tests = {
        'degree': degree*upper < 1 or (open_upper and degree*upper == 1),
        'trace': direct == inverse,
        'unit_circle': unit_circle,
        'house': rational(house) > rational(trial),
        'nonunit': factor[0] != 1 or abs(factor[-1]) != 1,
    }
    return [test for test,holds in tests.items() if holds], decimal_bound(house-trial)


class Row:
    def __init__(self, raw):
        self.l, self.u = Q(raw['left']), Q(raw['upper'])
        self.open = raw['open_upper']
        self.L = raw['width']
        self.h, self.q, self.sigma, self.anchor = (Q(raw[key]) for key in ('tilt','head','carlson','anchor'))
        self.a, self.slope, self.b = (ball(Q(raw[key])) for key in ('a','aSlope','b'))
        self.c, self.tilt, self.p = ball(C), ball(self.h), ball(self.q)*ball(C).exp()/2
        self.caps = [(Q(y),Q(cap)) for y,cap in raw['caps']]
        self.B, self.F = ball(self.caps[0][1]), ball(self.caps[1][1])
        self.gammas = [ball(Q(g,COEFFICIENT_SCALE)) for g in raw['gamma']]
        self.weights = [(tuple(p), Q(w,COEFFICIENT_SCALE)) for p,w in raw['weights']]
        self.fourier = raw['fourier_caps']
        self.premises(raw)
        self.outer_cost = self.tilt*self.J(self.c)/2

    def premises(self, raw):
        check(START <= self.l < self.u <= END and type(self.open) is bool and self.open == (self.u == END), 'row interval')
        check(type(self.L) is int and self.L > 0 and 0 <= self.h < Q(4,self.L), 'Fejér weight')
        check(Q(1,8) < self.q and 0 <= self.sigma < 1 and self.u < Q(self.L,2), 'Carlson parameters')
        check(len(self.caps) >= 3 and self.caps[0][0] == -C*self.u and self.caps[1][0] == 0, 'radial endpoints')
        check(all(y0 < y1 for (y0,_),(y1,_) in zip(self.caps,self.caps[1:])), 'ordered radii')
        check(self.B > self.F and self.h < 4*C, 'outward sign premises')
        check(all(type(g) is int for g in raw['gamma']), 'harmonic data')
        check(all(len(p)>1 and p[0] and p[-1] and all(type(a) is int for a in p)
                  and type(w) is int and w>0 for p,w in raw['weights']), 'auxiliary data')
        check(len({p for p,_ in self.weights}) == len(self.weights), 'duplicate auxiliary')
        check(all(str(int(j))==j and 0<=int(j)<len(self.caps) for j in self.fourier), 'Fourier indices')
        z = ball(3*C*self.L)
        check(z > 1+(-z).exp(), 'positive cross Fejér term at 3C')
        check(ball(self.caps[-1][0]) > arb(2).log(), 'tail depth above log 2')

    def A(self, u):
        return self.a+self.slope*(ball(self.u)-u)

    def J(self, z):
        t = 2*self.L*z
        return 2*self.L*(t-1+(-t).exp())/(t*t)

    def W(self, t, active=True):
        if not active:
            return 1
        return 1-self.tilt*t*(1-t/self.L)

    def spectral(self, u):
        v = self.c*u
        K = ((v.exp()-(-v).exp())/u)
        ell = 1-2*self.p*K*ball(self.anchor)
        D = self.p*u*(4*v).exp()*K*K/self.W(u)
        return v,K,ell,D,D/(K*ell)

    def deep_gamma(self, w):
        t = 2*self.c/(w+self.c)
        X = w+3*self.c
        z = self.L*X
        positive_log = (1+t).log() if isinstance(w,arb_series) else t.log1p()
        negative_log = (1-t).log() if isinstance(w,arb_series) else (-t).log1p()
        return 1+(positive_log+self.tilt*(1-(1+(-z).exp())/z)/X)/(-negative_log)

    def gamma(self, w):
        if w <= self.c:
            return arb(1)
        return self.deep_gamma(w)

    def scalar(self, u, right, complement):
        v,K,ell,D,kappa = self.spectral(u)
        g = self.p*K/ell
        s = 1-u if complement else u
        cost = g*ball(self.anchor**2)
        for j,harmonic in enumerate(self.gammas,2):
            a_j = (-4*(j-1)*v).exp()*self.W(j*u, j*right <= self.L)/(j*self.W(u))
            cost += harmonic**2/(4*g*a_j)
        total = s*self.A(u)+(1-s)*(self.F+(self.B-self.F)*u/ball(self.u)-kappa*self.outer_cost+self.b*self.c)+cost
        return v.exp()-2*self.c.sinh()-D*(2*self.c+self.tilt/2)-K*ell*total

    def inward(self, strip, box):
        (a,b),(y0,y1) = box
        (lo,cap0),(hi,cap1) = self.caps[strip+1:strip+3]

        def rest(u,y):
            cap = ball(cap0) + ball((cap1-cap0)/(hi-lo))*(y-ball(lo))
            return self.A(u)+self.b*y/u-cap

        def cost(w_low,w_high,y_low):
            # Decreasing diagonal terms use high w, increasing proximity uses low w and y.
            return (2*self.c/w_high).log1p()+self.tilt*self.J(2*self.c+w_high)/2+2*self.gamma(w_low)*y_low.cosh().log()

        u, y = span(a,b), span(y0,y1)
        w_low, w_high = ball(y0/b), ball(y1/a)
        us, ys = ball((a+b)/2), ball((y0+y1)/2)
        ws = ys/us
        bounded_cost = cost(w_low,w_high,ball(y0))
        # The endpoint y=0 has infinite inward slack. Only sample at positive y.
        sample = rest(us,ys)+self.spectral(us)[4]*cost(ws,ws,ys) if y1 else arb('+inf')
        return rest(u,y)+self.spectral(u)[4]*bounded_cost, sample

    def quantities(self):
        a = ball(self.l)*(4*self.c+self.tilt*(1-ball(2*self.u/self.L)))
        v = ball(C*self.u)
        a += ball((C*self.l)**2)/(3*v.sinh()/v)
        check(a>0,'positive head exponent')

        def head(x, _):
            extra = ((1-x)**3*(-a*x).exp()/ball(self.q)-1-ball(self.sigma)).max(arb(0))
            return ball(self.q)*(a*(1-x)).exp()-x**3/(1-ball(self.sigma))-x*extra

        def head_derivative(x):
            ratio = (-a*x).exp()/ball(self.q)
            raw = (1-x)**3*ratio-1-ball(self.sigma)
            base = -a*ball(self.q)*(a*(1-x)).exp()-3*x*x/(1-ball(self.sigma))
            active = base-raw+x*ratio*(3*(1-x)**2+a*(1-x)**3)
            if raw > 0:
                return active
            return base if raw < 0 else base.union(active)

        def outward(u, _):
            kappa = self.spectral(u)[4]
            return self.b+(self.B-self.F)*u/ball(C*self.u)+kappa*(2/self.c-self.tilt/(2*self.c**2))

        deepest, cap = self.caps[-1]

        def tail_start(u, _):
            # Gamma is evaluated on a range below with monotone endpoint enclosure.
            w = ball(deepest)/u
            gamma = self.gamma(w.lower()).union(self.gamma(w.upper()))
            return self.A(u)+self.b*w-ball(cap)+2*self.spectral(u)[4]*gamma*ball_tail

        def tail_slope(u, _):
            w = ball(deepest)/u
            if isinstance(w,arb_series):
                gamma = self.deep_gamma(w)
            else:
                gamma = self.gamma(w.lower()).union(self.gamma(w.upper()))
            return self.b+2*self.spectral(u)[4]*gamma*u

        ball_tail = ball(deepest)-arb(2).log()
        cuts = sorted({self.l,self.u,*(Q(self.L,j) for j in range(2,len(self.gammas)+2) if self.l<Q(self.L,j)<self.u)})
        ordinary = subintervals(self.l,self.u,4)
        scalar_cuts = list(zip(cuts,cuts[1:]))
        yield 'tangent', lambda **kw: solve_1d(lambda u,_: self.spectral(u)[2],ordinary,**kw)
        yield 'head', lambda **kw: solve_1d(head,subintervals(Q(0),Q(1,2),8),
                                              derivative=head_derivative if ctx.prec==512 else False,**kw)
        yield 'outward', lambda **kw: solve_1d(outward,ordinary,**kw)
        yield 'scalar_s=u', lambda **kw: solve_1d(lambda u,r: self.scalar(u,r,False),scalar_cuts,derivative=True,**kw)
        yield 'scalar_s=1-u', lambda **kw: solve_1d(lambda u,r: self.scalar(u,r,True),scalar_cuts,derivative=True,**kw)
        for strip, ((y0,_),(y1,_)) in enumerate(zip(self.caps[1:],self.caps[2:])):
            yield f'inward_{strip:02}', lambda strip=strip,y0=y0,y1=y1,**kw: minimize(
                lambda box: self.inward(strip,box), [((self.l,self.u),pair) for pair in subintervals(y0,y1,4)],**kw)
        yield 'tail_value', lambda **kw: solve_1d(tail_start,ordinary,**kw)
        yield 'tail_slope', lambda **kw: solve_1d(tail_slope,ordinary,
                                                   prove_monotone=ctx.prec==512,**kw)

    def weighted_roots(self):
        terms = []
        constant = arb(0)
        for polynomial,weight in self.weights:
            constant += ball(weight)*arb(abs(polynomial[0])).log()
            for factor,multiplicity in factor_data(polynomial)[1]:
                terms.extend((z,ball(weight*multiplicity),abs(z)) for z in root_data(factor))
        return constant,terms

    def circle(self, index, weighted_roots, **strategy):
        depth,cap = self.caps[index]
        radius, cap = (-ball(depth)).exp(), ball(cap)
        constant, roots = weighted_roots
        harmonics = [(j, harmonic*radius**j) for j,harmonic in enumerate([arb(1),*self.gammas],1)]
        curvature = sum(j*j*abs(a) for j,a in harmonics)
        pi = arb.pi()

        def evaluate(box):
            left,right = box[0]
            angle, delta = pi*ball((left+right)/2), pi*ball((right-left)/2)
            z = radius*acb(0,angle).exp()
            change = radius*delta
            sample = constant
            derivative = arb(0)
            hessian = curvature
            singular = arb(0)
            for j,a in harmonics:
                sine,cosine = (j*angle).sin_cos()
                sample += a*cosine
                derivative -= j*a*sine
            regular_center = arb(0)
            extra_center = arb(0)
            for root,weight,modulus in roots:
                diff = z-root
                mod = abs(diff)
                distance = mod.lower()-change.upper()
                if distance > 0:
                    regular_center += weight*mod.log()
                    derivative -= weight*(z/diff).imag
                    hessian += weight*radius*modulus/distance**2
                else:
                    singular += weight*(mod.upper()+change.upper()).log()
                    extra_center += weight*mod.log()
            upper = sample+regular_center+singular+abs(derivative)*delta+hessian*delta*delta/2
            center = cap-(sample+regular_center+extra_center)
            if not center.is_finite():
                center = arb('+inf')
            return cap-upper,center

        return minimize(evaluate, [(pair,) for pair in subintervals(Q(0),Q(1),8)], **strategy)

    def fourier_residual(self, index, weighted_roots):
        clip,n,square = self.fourier[str(index)]
        check(0 < Q(clip) < 1 and type(n) is int and n>=len(self.gammas)+1 and
              len(square)<=n+1 and all(type(x) is int for x in square), 'Fourier data')
        depth,cap = self.caps[index]
        radius = (-ball(depth)).exp()
        constant, roots = weighted_roots
        limit = ball(Q(clip))
        harmonics = [arb(0) for _ in range(n+1)]
        for j,g in enumerate([arb(1),*self.gammas],1):
            harmonics[j] = g*radius**j
        for root, weight,modulus in roots:
            outer = radius.max(modulus)
            q = radius.min(modulus)/outer
            s = q.min(limit)
            constant += weight*(outer.log()+(q/s).log()/2+s**(n+1)/((n+1)*(1-s)))
            if root.imag == 0:
                step = -s if root.real < 0 else s
                power = step
                for j in range(1,n+1):
                    harmonics[j] -= weight*power/j
                    power *= step
            else:
                phase = root.arg()
                power = s
                for j in range(1,n+1):
                    harmonics[j] -= weight*power*(j*phase).cos()/j
                    power *= s
        autocorrelation = fmpz_poly(square)*fmpz_poly(square[::-1])
        middle = len(square)-1
        denominator = SQUARE_SCALE**2

        def d(j):
            if j<len(square):
                return ball(Q(int(autocorrelation[middle+j]),denominator))
            return arb(0)

        residual = ball(cap)-constant-d(0)-sum(abs(harmonics[j]+2*d(j)) for j in range(1,n+1))
        return {'status': 'PASS' if residual>0 else 'FAIL' if residual<0 else 'UNRESOLVED',
                'lower':decimal_bound(residual),'upper':decimal_bound(residual,upward=True),'degree': n}

    def triangle_caps(self):
        passed = []
        for j,(depth,cap) in enumerate(self.caps):
            radius = (-ball(depth)).exp()
            bound = radius+sum(abs(a)*radius**i for i,a in enumerate(self.gammas,2))
            for coeffs,w in self.weights:
                norm = sum(abs(a)*radius**i for i,a in enumerate(reversed(coeffs)))
                bound += ball(w)*norm.log()
            if bound < ball(cap):
                passed.append(j)
        return passed


def author_log():
    source = (BASE/'verification.log').read_text(encoding='utf-8-sig')
    margins = {}
    for row,left,right,margin,n in re.findall(r'^(\d+) \[([^,]+), ([^\]]+)\] certified scalar margin >= ([\d/]+) on (\d+) intervals$',source,re.M):
        margins[int(row)] = (left,right,margin,int(n))
    arcs = {int(i):(int(c),int(n)) for i,c,n in re.findall(r'^(\d+) Arb passed (\d+) caps with (\d+) arcs$',source,re.M)}
    cells = {int(i):(int(n),json.loads(items),json.loads(t)) for i,n,items,t in re.findall(
        r'^(\d+) hybrid Cayley cells (\d+) (\[[^\]]*\]), triangle caps (\[[^\]]*\])$',source,re.M)}
    specific = {(int(i),int(j)):int(n) for i,j,n in re.findall(r'^(\d+) cap (\d+): (\d+) Cayley cells$',source,re.M)}
    totals = re.search(r'^Verified (\d+) rows, (\d+) caps, minimum margin >= ([\d.]+)\.$',source,re.M)
    hybrid = re.search(r'^Hybrid totals: (\d+) exact Cayley cells and (\d+) Arb arcs\.$',source,re.M)
    original = re.search(r'^Independent original Arb checker: (\d+) arcs, all (\d+) caps passed\.$',source,re.M)
    check(totals and hybrid and original,'missing author summaries')
    return margins,arcs,cells,specific,totals.groups(),hybrid.groups(),original.groups()


def run_row(job):
    index,raw,precision,claimed,names = job
    ctx.prec = precision
    ctx.cap = 2
    row = Row(raw)
    refined = names is not None
    quantities = {}
    for name,evaluate in row.quantities():
        if not refined or name in names:
            strategy = {'screen': Q(1), 'tolerance': Q(1,10**11)} if refined else {}
            if not refined and name.startswith('scalar'):
                strategy['screen'] = max(SCREEN,Q(claimed)+Q(1,10**13))
            quantities[name] = evaluate(**strategy)
    roots = row.weighted_roots() if not refined or any(x.startswith(('circle','fourier')) for x in names) else None
    for j in range(len(row.caps)):
        name = f'circle_{j:02}'
        if not refined or name in names:
            strategy = {'screen': Q(1), 'tolerance': Q(1,10**11)} if refined else {}
            quantities[name] = row.circle(j,roots,**strategy)
        name = f'fourier_{j:02}'
        if str(j) in row.fourier and (not refined or name in names):
            quantities[name] = row.fourier_residual(j,roots)
    if refined:
        return {'row':index,'quantities':quantities}
    factors = []
    for p,w in row.weights:
        content, irreducibles = factor_data(p)
        for f,multiplicity in irreducibles:
            tests,house_gap = exclusions(f,row.u,row.open)
            factors.append({'polynomial':p,'weight':str(w),'factor':f,'exponent':multiplicity,
                            'content':content,'exclusions':tests,'house_gap_lower':house_gap})
    result = {'row':index,'left':str(row.l),'upper':str(row.u),'open_upper':row.open,'caps':len(row.caps),
              'quantities':quantities,'factors':factors,'triangle_caps':row.triangle_caps()}
    tight = sorted(quantities,key=lambda name:Q(quantities[name]['lower']))[:3]
    print(f'{precision}-bit row {index:02} [{row.l}, {row.u}] {len(row.caps)} caps; '
          + ', '.join(f'{name} {quantities[name]["lower"][:16]}' for name in tight),flush=True)
    return result


def compare_log(results, author):
    margins,arcs,cells,specific,totals,hybrid,original = author
    disagreements = []
    reproduced = []
    for r in results:
        i = r['row']
        left,right,value,n = margins[i]
        scalar = [q for k,q in r['quantities'].items() if k.startswith('scalar')]
        if (Q(left),Q(right)) != (Q(r['left']),Q(r['upper'])):
            disagreements.append(f'Row {i:02} author interval differs')
        state = ('PASS' if all(Q(q['lower']) >= Q(value) for q in scalar) else
                 'FAIL' if any(Q(q['upper']) < Q(value) for q in scalar) else 'UNRESOLVED')
        reproduced.append((i,value,state))
        n_caps,n_arcs = arcs[i]
        if n_caps != r['caps']:
            disagreements.append(f'Row {i:02} author cap count differs')
        total,vector,triangle = cells[i]
        if len(vector) != r['caps'] or total != sum(vector) or any(specific.get((i,j)) != count for j,count in enumerate(vector)):
            disagreements.append(f'Row {i:02} inconsistent Cayley partition count in log')
        if triangle != r['triangle_caps']:
            disagreements.append(f'Row {i:02} triangle cap indices differ: {triangle} vs {r["triangle_caps"]}')
        skipped = {int(k[-2:]) for k in r['quantities'] if k.startswith('fourier')} | set(triangle)
        if skipped != {j for j,count in enumerate(vector) if count==0}:
            disagreements.append(f'Row {i:02} logged Cayley skip indices disagree with the witness data')
    if (int(totals[0]),int(totals[1]),Q(totals[2])) != (
            len(results),sum(r['caps'] for r in results),min(Q(v[2]) for v in margins.values())):
        disagreements.append('Author row, cap or minimum summary does not match individual entries')
    if tuple(map(int,hybrid)) != (sum(v[0] for v in cells.values()),sum(v[1] for v in arcs.values())):
        disagreements.append('Author hybrid grand totals do not match individual entries')
    if int(original[1]) != sum(r['caps'] for r in results):
        disagreements.append('Author appended original-Arb cap total differs')
    return {'scalar_floors':reproduced,'discrepancies':disagreements,'author_hybrid_totals':hybrid,
            'author_original_summary':original}


def coverage(rows):
    intervals = [(Q(r['left']),Q(r['upper'])) for r in rows]
    check(intervals[0][0] == START and intervals[-1][1] == END, 'coverage endpoints')
    check(all(a<b for a,b in intervals), 'increasing intervals')
    check(all(b==c for (_,b),(c,_) in zip(intervals,intervals[1:])), 'rational coverage joins')
    check([i for i,r in enumerate(rows,1) if r['open_upper']] == [len(rows)], 'open upper endpoint')
    return [str(intervals[0][0]),*(str(b) for _,b in intervals)]


def polynomial_report(rows, reference, results):
    pool = {tuple(p) for r in reference for p,w in r['weights'] if w>0}
    active = sorted({tuple(p) for r in rows for p,w in r['weights'] if w>0})
    labels = {p:f'P{i:02}' for i,p in enumerate(active,1)}
    usages = {p:[] for p in active}
    for r in results:
        for p in {tuple(item['polynomial']) for item in r['factors']}:
            usages[p].append(r['row'])
    inventory = []
    for p in active:
        content,factors = factor_data(p)
        inventory.append({'id':labels[p],'coefficients':p,'constant':p[-1],'degree':len(p)-1,
                          'irreducible_over_Z':abs(content)==1 and len(factors)==1 and factors[0][1]==1,
                          'content':content,'factorization':factors,'in_reference_pool':p in pool,
                          'reference_up_to_sign':p in pool or tuple(-x for x in p) in pool,
                          'rows':usages[p]})
    return len(pool),inventory


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--cores',type=int,choices=range(1,7),default=4)
    parser.add_argument('--phase',choices=('audit','refine'),required=True)
    args = parser.parse_args()
    print(f'BelowNormal, affinity capped to {restrict_cpu(args.cores)} logical CPUs, FLINT threads={ctx.threads}',flush=True)
    rows = json.loads(CANDIDATE.read_text(encoding='utf-8-sig'))
    reference = json.loads(REFERENCE.read_text(encoding='utf-8-sig'))
    ctx.prec = 256
    c = ball(C)
    plastic_gap = (2*c).exp()-(2*c/3).exp()-1
    check(plastic_gap>0,'e^C exceeds plastic constant to power 3/2')
    joins = coverage(rows)
    author = author_log()
    bounds = HERE/'audit-256.json'
    if args.phase == 'audit':
        with ProcessPoolExecutor(max_workers=args.cores) as pool:
            results = list(pool.map(run_row,[(i,r,256,author[0][i][2],None) for i,r in enumerate(rows,1)]))
        pool_size,inventory = polynomial_report(rows,reference,results)
        record = {'precision':256,'candidate_sha256':sha256(CANDIDATE.read_bytes()).hexdigest(),
                  'reference_sha256':sha256(REFERENCE.read_bytes()).hexdigest(),'coverage_joins':joins,
                  'plastic_gap':ball_record(plastic_gap),'reference_pool_size':pool_size,'inventory':inventory,
                  'rows':results,'comparison':compare_log(results,author)}
        bounds.write_text(json.dumps(record,indent=2)+'\n',encoding='utf-8')
        print(f'256-bit scan completed for {len(results)} rows',flush=True)
        return

    prior = json.loads(bounds.read_text(encoding='utf-8'))
    check(prior['candidate_sha256']==sha256(CANDIDATE.read_bytes()).hexdigest(), 'candidate changed since scan')
    ranked = sorted((Q(q['lower']),r['row'],name,Q(q['upper'])) for r in prior['rows']
                    for name,q in r['quantities'].items())
    proof_only = [item for item in ranked if not item[2].startswith('fourier')]
    scopes = {'all':ranked,'proof_only':proof_only}
    contenders = set()
    for quantities in scopes.values():
        cutoff = sorted(item[3] for item in quantities)[4]
        contenders.update(item for item in quantities if item[0]<=cutoff)
    matches = {}
    for lower,i,name,upper in sorted(contenders):
        matches.setdefault(i,[]).append(name)
        print(f'Contender row {i:02} {name} [{float(lower):.12g}, {float(upper):.12g}]',flush=True)
    with ProcessPoolExecutor(max_workers=args.cores) as pool:
        audited = list(pool.map(run_row,[(i,rows[i-1],512,author[0][i][2],names) for i,names in matches.items()]))
    refined = sorted((Q(q['lower']),r['row'],name,Q(q['upper'])) for r in audited for name,q in r['quantities'].items())
    rankings = {}
    for scope,quantities in scopes.items():
        keys = {(item[1],item[2]) for item in quantities}
        verified = [item for item in refined if (item[1],item[2]) in keys]
        rest = [item[0] for item in quantities if item not in contenders]+[item[0] for item in verified[5:]]
        ordering = all(verified[i][3]<verified[i+1][0] for i in range(4)) and (not rest or verified[4][3]<min(rest))
        rankings[scope] = {'ordered_five_proved':ordering,'outside_five_lower':str(min(rest)) if rest else None,
                           'five':[(i,name,str(lo),str(hi)) for lo,i,name,hi in verified[:5]]}
    record = {'precision':512,'rows':audited,'rankings':rankings}
    (HERE/'audit-512.json').write_text(json.dumps(record,indent=2)+'\n',encoding='utf-8')
    print(f'512-bit audit completed for {len(contenders)} contenders; strict top-five ordering '
          f'{ {scope:r["ordered_five_proved"] for scope,r in rankings.items()} }',flush=True)


if __name__ == '__main__':
    main()
