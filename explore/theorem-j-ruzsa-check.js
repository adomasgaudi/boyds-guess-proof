// theorem-j-ruzsa-check.js — independent check of the r = 3 Ruzsa corollary at the fixed exponent n = 3/2.
// Uses its own m (adaptive Simpson on asin(s)/s, no shared code). Run from explore/.
'use strict';
function simpson(f,a,b,eps,whole,depth){const c=(a+b)/2,l=(a+c)/2,r=(c+b)/2;const fa=f(a),fb=f(b),fc=f(c);
  const S=(b-a)/6*(fa+4*fc+fb);return rec(a,b,fa,fb,fc,S,eps,depth);
  function rec(a,b,fa,fb,fc,S,eps,d){const c=(a+b)/2,l=(a+c)/2,r=(c+b)/2,fl=f(l),fr=f(r);
    const L=(c-a)/6*(fa+4*fl+fc),R=(b-c)/6*(fc+4*fr+fb);if(d<=0||Math.abs(L+R-S)<15*eps)return L+R+(L+R-S)/15;
    return rec(a,c,fa,fc,fl,L,eps/2,d-1)+rec(c,b,fc,fb,fr,R,eps/2,d-1);}}
const m=r=>2*simpson(s=>s<1e-15?1:Math.asin(s)/s,0,r,1e-13,0,50);
const n=1.5, e=Math.E;
// Hedgehog spikes: two of length <= e, one of length <= c*e; capacity >= sqrt(e) assumed; normalised u = (sqrt e, sqrt e, c sqrt e).
// lambda -> (sqrt e)^n = e^{3/4} from above.  Contradiction iff  (1/n)[2 m(1) + m(c^n)] < 2 pi log(L/(L-1)),  L = e^{3/4}.
const L=Math.exp(0.75), rhs=2*Math.PI*Math.log(L/(L-1));
const lhs=c=>(2*m(1)+m(Math.pow(c,n)))/n;
console.log('m(1)=',m(1).toFixed(12),' pi*log2=',(Math.PI*Math.LN2).toFixed(12));
console.log('rhs=',rhs.toFixed(10),' lhs(0)=',lhs(0).toFixed(10));
let a=0,b=1;for(let i=0;i<60;i++){const c=(a+b)/2;if(lhs(c)<rhs)a=c;else b=c;}
console.log('n=3/2 threshold c* =',a.toFixed(6),' -> short-direction singularity modulus >= 1/(c* e) =',(1/(a*e)).toFixed(6));
for(const c of [0.5,0.8,0.85,0.86]) console.log(`c=${c}: lhs-rhs = ${(lhs(c)-rhs).toFixed(6)}`);
