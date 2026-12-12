// stress-sn-search.js — exhaustive search for the smallest n*log house among monic integer polynomials
// with bounded coefficients. Part of STRESS-SN.md.
// node stress-sn-search.js <maxdeg> <coefbound>     e.g.  node stress-sn-search.js 12 1 ;  node stress-sn-search.js 7 2
// Every polynomial with nonzero constant term and house R > 1 + 1e-4 is scored by deg*log R. For a reducible one
// this is >= the value of the factor that carries the house, so the minimum over the list is a lower envelope
// for its irreducible members (and the irreducible minimisers are themselves in the list).
// Values within 0.02 of the minimum are re-checked by polishing the largest root with Newton.
'use strict';
const L = require('./stress-sn-lib.js');
const maxdeg = +process.argv[2] || 10, B = +process.argv[3] || 1, mindeg = +process.argv[4] || 1;
const isRecip = c => { const n = c.length - 1; let pal = true, anti = true; for (let i = 0; i <= n; i++) { if (c[i] !== c[n - i]) pal = false; if (c[i] !== -c[n - i]) anti = false; } return pal || anti; };
const show = c => c.join(',');
// exact squarefree part over Z (BigInt primitive PRS), coefficients highest first
const bgcd=(a,b)=>{a=a<0n?-a:a;b=b<0n?-b:b;while(b){[a,b]=[b,a%b];}return a;};
const prim=p=>{let g=0n;for(const x of p)g=bgcd(g,x);if(g===0n)return p;let q=p.map(x=>x/g);if(q[0]<0n)q=q.map(x=>-x);return q;};
const strip=p=>{let i=0;while(i<p.length-1&&p[i]===0n)i++;return p.slice(i);};
function prem(a,b){a=a.slice();const db=b.length-1;while(a.length-1>=db&&!(a.length===1&&a[0]===0n)){const lc=a[0];a=a.map(x=>x*b[0]);for(let i=0;i<b.length;i++)a[i]-=lc*b[i];a=strip(a.slice(1).length?a.slice(1):[0n]);if(a.every(x=>x===0n))return [0n];}return a;}
function pgcd(a,b){a=prim(a);b=prim(b);while(!(b.length===1&&b[0]===0n)){const r=prem(a,b);a=b;b=r.every(x=>x===0n)?[0n]:prim(r);}return prim(a);}
function pdiv(a,b){a=a.slice();const q=[];while(a.length>=b.length){const c=a[0]/b[0];q.push(c);for(let i=0;i<b.length;i++)a[i]-=c*b[i];a.shift();}return q;}
function sqfree(c){const f=c.map(BigInt);const n=f.length-1;const d=f.slice(0,n).map((x,i)=>x*BigInt(n-i));const g=pgcd(f,d);if(g.length===1)return c;return pdiv(prim(f),g).map(Number);}

const out = [];
for (let n = mindeg; n <= maxdeg; n++) {
  const K = 2 * B + 1; const total = Math.pow(K, n - 1) * 2 * B; let cnt = 0, cyc = 0;
  const best = { rec: [], non: [] };
  const c = Array(n + 1).fill(0); c[0] = 1;
  for (let idx = 0; idx < total; idx++) {
    let t = idx; for (let i = 1; i < n; i++) { c[i] = (t % K) - B; t = Math.floor(t / K); }
    let a0 = (t % (2 * B)) - B; if (a0 >= 0) a0++; c[n] = a0;
    // x -> -x symmetry: same house. keep only polys whose first nonzero odd-position coefficient (from c[1]) is >= 0
    let skip = false; for (let i = 1; i <= n; i += 2) { if (c[i] !== 0) { if (c[i] < 0) skip = true; break; } } if (skip) continue;
    cnt++;
    const z = L.roots(c); let R = 0; for (const r of z) R = Math.max(R, Math.hypot(r[0], r[1]));
    let deg = n; if (R < 1.06) { const g = sqfree(c.slice()); if (g.length - 1 < n) { deg = g.length - 1; if (deg === 0) { cyc++; continue; } const zg = L.roots(g).map(r => L.polish(g, r)); R = 0; for (const r of zg) R = Math.max(R, Math.hypot(r[0], r[1])); } }
    if (R < 1 + 1e-9) { cyc++; continue; }
    const v = deg * Math.log(R); const key = isRecip(c) ? 'rec' : 'non'; const arr = best[key];
    if (arr.length < 6 || v < arr[arr.length - 1].v) { arr.push({ v, c: show(c), R }); arr.sort((p, q) => p.v - q.v); if (arr.length > 6) arr.pop(); }
  }
  // re-check the best ones with Newton polish on all roots
  for (const key of ['rec', 'non']) for (const e of best[key]) { const cc = e.c.split(',').map(Number); const z = L.roots(cc).map(r => L.polish(cc, r)); const sf = sqfree(cc); const zz = L.roots(sf).map(r => L.polish(sf, r)); e.R = Math.max(...zz.map(r => Math.hypot(...r))); e.deg = sf.length - 1; e.v = e.deg * Math.log(e.R); }
  const line = `deg ${n} |coef|<=${B}: ${cnt} polys (after x->-x), ${cyc} cyclotomic (house < 1+1e-9 after exact squarefree reduction) | min non-recip ${best.non[0] ? best.non[0].v.toFixed(6) + ' [' + best.non[0].c + ']' : '-'} | min recip ${best.rec[0] ? best.rec[0].v.toFixed(6) + ' [' + best.rec[0].c + ']' : '-'}`;
  console.log(line); out.push({ n, B, cnt, cyc, best });
}
require('fs').writeFileSync(`stress-sn-search-d${maxdeg}-b${B}.json`, JSON.stringify(out, null, 1));
