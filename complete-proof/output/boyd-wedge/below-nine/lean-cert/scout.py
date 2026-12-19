"""Fast floating-point approximation of the Cayley partition for search only."""
import numpy as np

from optimize import DEN, Q
from certify import SCALE, exp_box


def mul(a,b):
    p,q,r,s = a[...,0]*b[...,0],a[...,0]*b[...,1],a[...,1]*b[...,0],a[...,1]*b[...,1]
    return np.stack((np.minimum(np.minimum(p,q),np.minimum(r,s)),
                     np.maximum(np.maximum(p,q),np.maximum(r,s))),axis=-1)


def jm(a,b):
    base = mul(a[:,0],b[:,0])
    curr = mul(a[:,1],b[:,1])
    slope = mul(a[:,2],b[:,1])+mul(a[:,0],b[:,2])
    return np.stack((base,curr,slope),axis=1)


def neg(a):
    return -a[...,::-1]


def point(a,n):
    result = np.zeros((n,3,2))
    result[:,:2] = a
    return result


def jinv(a):
    base,cur = 1/a[:,0,::-1],1/a[:,1,::-1]
    return np.stack((base,cur,neg(mul(mul(a[:,2],base),cur))),axis=1)


def log_upper(x):
    mantissa, exponent = np.frexp(np.maximum(x,1/SCALE))
    y = (2*mantissa-1)/(2*mantissa+1)
    remainder = 2*y**15*(1/(1-y*y)-1/15)
    return np.log(np.maximum(x,1/SCALE))+remainder+2e-10


def partition(row,depth,cap):
    rad = exp_box(-depth)
    r = np.array([rad.lo,rad.hi])/SCALE
    coeff = [p[::-1] for p,_ in row["weights"]]
    harmonic = [0,2,*[2*g/DEN for g in row["gamma"]]]
    degree = max(len(harmonic),*(len(p) for p in coeff))
    coeff = np.array([p+[0]*(degree-len(p)) for p in coeff])
    w = np.array([weight/DEN for _,weight in row["weights"]])
    h = np.array(harmonic+[0]*(degree-len(harmonic)))

    def combine(values,c):
        lo = c.clip(min=0)@values[...,0].reshape(degree,-1)+c.clip(max=0)@values[...,1].reshape(degree,-1)
        hi = c.clip(min=0)@values[...,1].reshape(degree,-1)+c.clip(max=0)@values[...,0].reshape(degree,-1)
        return np.stack((lo,hi),axis=-1).reshape(*lo.shape[:-1],-1,3,2)

    count = 0
    for sign in (-1,1):
        low,high = np.array([0.]),np.array([1.])
        for _ in range(25):
            if not len(low):
                break
            n = len(low)
            mid = (low+high)/2
            x = np.stack((np.stack((mid,mid),axis=1),np.stack((low,high),axis=1),
                          np.ones((n,2))),axis=1)
            half = (high-low)/2
            one,zero = point(1,n), point(0,n)
            rr = point(r,n)
            t2 = jm(x,x)
            den = jm(rr,jinv(one+t2))
            u,v = jm(one+neg(t2),den),2*jm(x,den)
            u = u if sign==1 else neg(u)
            real,imag = [one,u],[zero,v]
            for j in range(2,degree):
                a,b = real[j//2],imag[j//2]
                p,q = jm(a,a)+neg(jm(b,b)),2*jm(a,b)
                if j%2:
                    p,q = jm(p,u)+neg(jm(q,v)),jm(p,v)+jm(q,u)
                real.append(p)
                imag.append(q)
            real,imag = np.array(real),np.array(imag)
            harmonics = combine(real,h)
            re,im = combine(real,coeff),combine(imag,coeff)
            squares = (jm(re.reshape(-1,3,2),re.reshape(-1,3,2))+
                       jm(im.reshape(-1,3,2),im.reshape(-1,3,2))).reshape(len(coeff),n,3,2)
            base = np.maximum(1/SCALE,squares[:,:,0,1])
            b0 = harmonics[:,0,1]+w@log_upper(base)
            slopes = harmonics[:,2]+np.einsum("i,ijk->jk",w,squares[:,:,2]/base[:,:,None])
            centered = b0+np.max(np.abs(slopes),axis=-1)*half
            direct = (harmonics[:,0,1]+np.max(np.abs(harmonics[:,2]),axis=-1)*half
                      +w@log_upper(squares[:,:,1,1]))
            keep = np.minimum(centered,direct)>2*float(cap)
            count += n-int(np.sum(keep))
            low,high = np.r_[low[keep],mid[keep]],np.r_[mid[keep],high[keep]]
        if len(low):
            return float("inf")
    return count


def count_row(row):
    return [partition(row,Q(y),Q(cap)) for y,cap in row["caps"]]
