// sn-gamma.js — variant G = lam - F^gamma of the Jensen argument (SN-ATTEMPT.md §3.4); threshold x* for Dimitrov.
// Boundary choice lam -> (x^gamma)+ :  (1/gamma)[pi log 2 + m(x^{-gamma/2})] >= 2 pi log(x^gamma/(x^gamma - 1)) must hold if d(K) >= 1.
'use strict';
function m(rho){ if(rho<=0) return 0; const T=Math.asin(Math.min(rho,1)), K=400; let s=0;
  for(let i=0;i<K;i++){const a=T*i/K,b=T*(i+1)/K,f=t=>(t<1e-12?1:t*Math.cos(t)/Math.sin(t)); s+=(b-a)/6*(f(a)+4*f((a+b)/2)+f(b));} return 2*s; }
const D=(x,g)=>2*Math.PI*Math.log(x**g/(x**g-1)) - (Math.PI*Math.log(2)+m(x**(-g/2)))/g; // >0 means contradiction (d(K)<1)
function thr(g){ let lo=1.5, hi=3.5; for(let i=0;i<60;i++){const mid=(lo+hi)/2; if(D(mid,g)>0) lo=mid; else hi=mid;} return lo; }
for(const g of [0.6,0.8,0.9,1,1.1,1.25,1.5]){ const x=thr(g); console.log(`gamma=${g}: x*=${x.toFixed(7)}  c=${(Math.log(x)/4).toFixed(6)}`); }
// gamma = 1: sign of D on a fine grid of [1.9, x*]  (D must be > 0 on [2, x*))
const xs=thr(1); let minD=Infinity; for(let i=0;i<=20000;i++){ const x=2+(xs-2)*i/20000*0.999999; minD=Math.min(minD,D(x,1)); }
console.log(`gamma=1: min of D on [2, x*) grid = ${minD.toExponential(3)} (positive = threshold valid);  D(2) = ${D(2,1).toFixed(6)}`);
console.log(`closed form check: x* = ${xs.toFixed(10)}, c = ${(Math.log(xs)/4).toFixed(8)}, gain over (log 2)/4 = ${(100*(Math.log(xs)/Math.log(2)-1)).toFixed(2)}%`);

// Reciprocal class (SN-ATTEMPT.md §3.5): D_r(x) = 2 pi log(x/(x-1)) - (pi log 2 + m(x^{-1/2}))/2, root x_r*.
{ const Dr=x=>2*Math.PI*Math.log(x/(x-1))-(Math.PI*Math.log(2)+m(x**-0.5))/2;
  let lo=2, hi=6; for(let i=0;i<60;i++){const mid=(lo+hi)/2; if(Dr(mid)>0) lo=mid; else hi=mid;}
  let minD=Infinity; for(let i=1;i<=20000;i++){const x=1+(lo-1)*i/20000*0.999999; minD=Math.min(minD,Dr(x));}
  // convexity of m (m' = 2 arcsin(r)/r increasing) and m(r) <= r m(1): grid check
  let cv=Infinity; for(let i=1;i<1000;i++){const r=i/1000; cv=Math.min(cv, r*m(1)-m(r));}
  console.log(`reciprocal: x_r* = ${lo.toFixed(10)}, c = ${(Math.log(lo)/4).toFixed(6)}; min D_r on (1, x_r*) grid = ${minD.toExponential(3)}; min of r m(1) - m(r) on grid = ${cv.toExponential(2)}`);
  console.log(`log theta0 (Smyth, plastic number) = ${Math.log(1.324717957244746).toFixed(6)}`); }
