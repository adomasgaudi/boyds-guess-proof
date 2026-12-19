"""Verify whole circles using a Fourier majorant and an exact polynomial square."""
import numpy as np
from flint import arb, fmpz_poly

from model import DEN, Q, ball, isolate

SCALE = 10**12


def majorant(row,depth,clip,n):
    """Return rigorous enclosures of a real cosine polynomial majorant."""
    radius = (-ball(depth)).exp()
    limit = ball(clip)
    constant = arb(0)
    coeff = [arb(0) for _ in range(n+1)]
    harmonics = [1,*[Q(g,DEN) for g in row["gamma"]]]
    for j,g in enumerate(harmonics,1):
        coeff[j] += ball(g)*radius**j
    for p,w in row["weights"]:
        weight = ball(Q(w,DEN))
        constant += weight*arb(abs(p[0])).log()
        roots = isolate(tuple(p))
        if sum(m for _,m in roots)!=len(p)-1:
            raise ArithmeticError(f"incomplete root isolation for {p}")
        for root,m in roots:
            mag = abs(root)
            if mag==0:
                constant += weight*m*radius.log()
                continue
            if mag > radius:
                q, scale = radius/mag, mag
            elif mag < radius:
                q, scale = mag/radius, radius
            else:
                # The max and min remain enclosed if the root is on the circle.
                scale = radius.max(mag)
                q = radius.min(mag)/scale
            weight_m = weight*m
            constant += weight_m*scale.log()
            if not q < limit:
                constant += weight_m*(q/limit).log().max(arb(0))/2
                q = q.min(limit)
            angle = root.arg()
            power = arb(1)
            for j in range(1,n+1):
                power *= q
                coeff[j] -= (weight_m/j)*power*(j*angle).cos()
            constant += weight_m*q**(n+1)/((n+1)*(1-q))
    return constant,coeff


def residual(constant,coeff,cap,square):
    """Lower bound on cap minus the majorant, via cap - majorant = |P|² + error."""
    n = len(coeff)-1
    if len(square)>n+1:
        raise ArithmeticError("Fourier factor degree")
    padded = [*square,*([0]*(n+1-len(square)))]
    autocorrelation = fmpz_poly(padded)*fmpz_poly(padded[::-1])
    total = ball(cap)-constant-ball(Q(int(autocorrelation[n]),SCALE**2))
    for j in range(1,n+1):
        total -= abs(coeff[j]+ball(Q(2*int(autocorrelation[n+j]),SCALE**2)))
    return total


def fit_square(row,depth,cap,clip,n):
    constant,coeff = majorant(row,depth,clip,n)
    if residual(constant,coeff,cap,[])>0:
        return [str(clip),n,[]]
    size = 1 << (max(8192,32*n)-1).bit_length()
    data = np.zeros(size//2+1)
    data[0] = float(ball(cap)-constant)
    data[1:n+1] = -np.array(list(map(float,coeff[1:])))/2
    values = np.fft.irfft(data,n=size)*size
    minimum = float(min(values))
    if minimum<=0:
        return None
    for fraction in (.55,.32):
        log_fourier = np.fft.rfft(np.log(values-fraction*minimum))/size
        log_fourier[0] /= 2
        log_fourier[-1] /= 2
        analytic = np.fft.ifft(np.r_[log_fourier,np.zeros(size//2-1)])*size
        series = np.fft.fft(np.exp(analytic)).real[:n+1]/size
        square = [round(float(c)*SCALE) for c in series]
        while square and square[-1]==0:
            square.pop()
        if residual(constant,coeff,cap,square)>0:
            return [str(clip),n,square]
    return None


def verify_square(row,depth,cap,witness):
    clip,n,square = witness
    clip = Q(clip)
    if (not 0<clip<1 or type(n) is not int or n<len(row["gamma"])+1
            or not all(type(a) is int for a in square)):
        raise ArithmeticError("Fourier witness data")
    constant,coeff = majorant(row,depth,clip,n)
    gap = residual(constant,coeff,cap,square)
    if not gap>0:
        raise ArithmeticError(f"Fourier residual {gap}")
    return gap
