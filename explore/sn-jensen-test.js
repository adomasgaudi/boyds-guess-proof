// sn-jensen-test.js — adversarial test of Corollary J1 (SN-ATTEMPT.md §3): for every capacity-1 hedgehog,
// every split of its arcs into A (n arcs) and B (n arcs), with alpha = max_A H >= beta = max_B H:
//     slack = pi log 2 + m(beta/alpha) - 2 pi log(alpha/(alpha-1)) >= 0,
// and Conjecture A's slack alpha + beta - 4 for comparison. Also optimises gamma for the Dimitrov constant.
'use strict';
const { tips, nm, TAU } = require('./sn-core.js');
function m(rho){ if(rho<=0) return 0; const T=Math.asin(Math.min(rho,1)), K=200; let s=0;
  for(let i=0;i<K;i++){const a=T*i/K,b=T*(i+1)/K,f=t=>(t<1e-12?1:t*Math.cos(t)/Math.sin(t)); s+=(b-a)/6*(f(a)+4*f((a+b)/2)+f(b));} return 2*s; }
function decode(v, N, n) { // v: N angles-ish + N log-weights -> sorted x, q with sum 2n
  const gaps = v.slice(0, N).map(t => Math.exp(t)), G = gaps.reduce((a, b) => a + b); let x = [], acc = 0; for (const g of gaps) { x.push(acc); acc += TAU * g / G; }
  const w = v.slice(N).map(t => Math.exp(t)), W = w.reduce((a, b) => a + b); return { x, q: w.map(t => t * 2 * n / W) }; }
function slacks(v, N, n, mask) { const { x, q } = decode(v, N, n); const h = tips(x, q).map(r => Math.exp(r.v));
  let A = 0, B = 0; for (let k = 0; k < N; k++) (mask >> k) & 1 ? (A = Math.max(A, h[k])) : (B = Math.max(B, h[k]));
  const al = Math.max(A, B), be = Math.min(A, B); return { J: Math.PI * Math.log(2) + m(be / al) - TAU * Math.log(al / (al - 1)), A: al + be - 4 }; }
function masks(N, n) { const out = []; for (let s = 0; s < (1 << N); s++) { let c = 0; for (let k = 0; k < N; k++) c += (s >> k) & 1; if (c === n && (s & 1)) out.push(s); } return out; }
let worstJ = Infinity, worstA = Infinity;
for (const n of [1, 2, 3]) { const N = 2 * n;
  for (const mask of masks(N, n)) for (let rs = 0; rs < 6; rs++) {
    const v0 = Array.from({ length: 2 * N }, () => (Math.random() - 0.5) * 2);
    const rJ = nm(v => { const s = slacks(v, N, n, mask).J; return isFinite(s) ? s : 1e9; }, v0, 1500, 0.4);
    const rA = nm(v => { const s = slacks(v, N, n, mask).A; return isFinite(s) ? s : 1e9; }, v0, 1500, 0.4);
    worstJ = Math.min(worstJ, rJ.v); worstA = Math.min(worstA, rA.v); }
  console.log(`n=${n}: minimised slack of Corollary J1 = ${worstJ.toExponential(3)};  of Conjecture A = ${worstA.toExponential(3)}`); }
// gamma optimisation for the Dimitrov threshold (boundary lam)
const D=(x,g)=>TAU*Math.log(x**g/(x**g-1)) - (Math.PI*Math.log(2)+m(x**(-g/2)))/g;
function thr(g){ let lo=1.5, hi=3.5; for(let i=0;i<60;i++){const mid=(lo+hi)/2; if(D(mid,g)>0) lo=mid; else hi=mid;} return lo; }
let bg=1, bx=0; for(let g=1;g<=1.2;g+=0.002){ const x=thr(g); if(x>bx){bx=x;bg=g;} }
console.log(`best gamma ${bg.toFixed(3)}: x* = ${bx.toFixed(7)}, c = ${(Math.log(bx)/4).toFixed(6)}`);
