// sn-reciprocal.js — Theorem J applied to reciprocal alpha with k off-circle pairs and n-2k circle conjugates
// (SN-ATTEMPT.md §3.5). kappa = k/n. Contradiction (d(K) < 1) iff some lam > x has
//   kappa [m(x/lam) + m(sqrt(x)/lam)] + 2(1 - 2 kappa) m(1/lam) < 2 pi log(lam/(lam-1)),   x = R^{4n}, c = (1/4) log x.
'use strict';
function m(rho){ if(rho<=0) return 0; const T=Math.asin(Math.min(rho,1)), K=200; let s=0;
  for(let i=0;i<K;i++){const a=T*i/K,b=T*(i+1)/K,f=t=>(t<1e-12?1:t*Math.cos(t)/Math.sin(t)); s+=(b-a)/6*(f(a)+4*f((a+b)/2)+f(b));} return 2*s; }
function viol(x, ka){ // min over lam>x of LHS - RHS (log-spaced lam grid up to 1e4 x)
  let best=Infinity; for(let i=0;i<=3000;i++){ const lam=x*Math.exp(1e-9+9*i/3000);
    const g=ka*(m(x/lam)+m(Math.sqrt(x)/lam))+2*(1-2*ka)*m(1/lam)-2*Math.PI*Math.log(lam/(lam-1)); if(g<best) best=g; } return best; }
function thr(ka){ // largest x such that all x' in [1.0001, x) are violated: scan then bisect
  let x=1.0001, step=0.02; while(viol(x,ka)<0 && x<1e8) { x*=1+step; }
  let lo=x/(1+step), hi=x; for(let i=0;i<40;i++){ const mid=(lo+hi)/2; if(viol(mid,ka)<0) lo=mid; else hi=mid; } return lo; }
console.log('kappa   x*            c = (1/4) log x*     [Dimitrov-type bound used before: (log 2)/4 * 1/(1-kappa)]');
for(const ka of [0.5,0.45,0.4,1/3,0.25,0.2,1/6,0.125,0.1,0.05,0.02]){ const x=thr(ka);
  console.log(`${ka.toFixed(3)}  ${x.toPrecision(10)}  ${(Math.log(x)/4).toFixed(6)}    [${(Math.log(2)/4/(1-ka)).toFixed(6)}]`); }
console.log(`general (all alpha, 2n spikes): kappa-weight 1 on both groups -> c = 0.211427 (sn-jensen.js)`);
