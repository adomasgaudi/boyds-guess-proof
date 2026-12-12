// MANDELBROT-LIAR checks (directions 1+2 of EXPLORE-1). Run: node mliar-check.js
// 1. Revision dynamics of the doubled liar f_p(x) = 1 - p x^2 on [0,1]: compare with Theorem A predictions.
// 2. n-fold liar p x^n + x - 1: monodromy cycle types around p_c, 0, infinity (path lifting).
// 3. Monotone F on k<=4 occurrences, sentence = coin_a AND F(T,...,T): interior folds vs. criterion.
// 4. Galois-shape test of x^n + x - 1 over Q via factorization patterns mod primes.
const {C,add,sub,mul,div,abs}=require('./poly.js');

// ---------- 1 ----------
console.log('=== 1. doubled liar f_p(x)=1-p x^2: limits of even iterates vs Theorem A ===');
const f=(p,x)=>1-p*x*x;
let bad=0,checked=0;
for(const p of [0.1,0.5,0.7,0.74,0.749,0.75,0.751,0.76,0.8,0.9,0.95,0.99,1.0]){
  const xs=(Math.sqrt(1+4*p)-1)/(2*p);
  const u=p>0.75?(1-Math.sqrt(4*p-3))/(2*p):xs, v=p>0.75?(1+Math.sqrt(4*p-3))/(2*p):xs;
  let worst=0;
  for(let s=0;s<200;s++){
    let x0=(s+0.5)/200; if(Math.abs(x0-xs)<1e-12)continue;
    let x=x0; const N=p===0.75?2000000:20000; for(let i=0;i<2*N;i++)x=f(p,x); // even iterate
    const pred = x0<xs?u:v; worst=Math.max(worst,Math.abs(x-pred)); checked++; if(Math.abs(x-pred)>(p===0.75?2e-3:1e-6))bad++;
  }
  console.log(`p=${p}  x*=${xs.toFixed(6)}  predicted even-limits u=${u.toFixed(6)} v=${v.toFixed(6)}  max |error| over 200 seeds = ${worst.toExponential(2)}`);
}
console.log(`seeds checked ${checked}, disagreements ${bad}  (p=0.75 converges only like 1/sqrt(n): slow, not chaos)`);
{ // p=0.75 rate
  let x=0.1;const out=[];for(let n=1;n<=1e6;n++){x=f(0.75,x);if([1e2,1e4,1e6].includes(n))out.push(`n=${n}: |x-2/3|=${Math.abs(x-2/3).toExponential(2)}`)}console.log('p=0.75 slow convergence:',out.join('; '))}

// ---------- 2 ----------
console.log('\n=== 2. n-fold liar  x = 1 - p x^n : monodromy by path lifting ===');
function rootsMonic(co){// co: complex coeffs, monic, highest first; Durand-Kerner
  const n=co.length-1;let z=[];for(let k=0;k<n;k++)z.push(C(0.9*Math.cos(2*Math.PI*k/n+0.4)*1.3,0.9*Math.sin(2*Math.PI*k/n+0.4)*1.3));
  const ev=x=>{let r=co[0];for(let i=1;i<=n;i++)r=add(mul(r,x),co[i]);return r};
  for(let it=0;it<3000;it++){let mx=0;for(let i=0;i<n;i++){let d=C(1);for(let j=0;j<n;j++)if(j!==i)d=mul(d,sub(z[i],z[j]));const s=div(ev(z[i]),d);z[i]=sub(z[i],s);mx=Math.max(mx,abs(s))}if(mx<1e-15)break}
  return z}
function rootsAt(n,p){const ip=div(C(1),p);const co=[C(1)];for(let i=1;i<n-1;i++)co.push(C(0));co.push(ip);co.push(mul(C(-1),ip));if(n===1)return null;return rootsMonic(co)}
function loopPerm(n,base,center,radius){
  const pts=[];const a0=Math.atan2(base.im-center.im,base.re-center.re),R0=Math.hypot(base.re-center.re,base.im-center.im),S=6000;
  for(let s=0;s<=S;s++){const r=R0+(radius-R0)*s/S;pts.push(C(center.re+r*Math.cos(a0),center.im+r*Math.sin(a0)))}
  for(let s=1;s<=S;s++){const a=a0+2*Math.PI*s/S;pts.push(C(center.re+radius*Math.cos(a),center.im+radius*Math.sin(a)))}
  for(let s=S;s>=0;s--){const r=R0+(radius-R0)*s/S;pts.push(C(center.re+r*Math.cos(a0),center.im+r*Math.sin(a0)))}
  const start=rootsAt(n,base);let cur=start.slice();
  for(const p of pts){const nr=rootsAt(n,p);const used=new Set();cur=cur.map(z=>{let bi=-1,bd=1e18;nr.forEach((w,i)=>{if(!used.has(i)&&abs(sub(w,z))<bd){bd=abs(sub(w,z));bi=i}});used.add(bi);return nr[bi]})}
  return start.map(z=>cur.findIndex(w=>abs(sub(w,z))<1e-6))}
const cycleType=perm=>{const seen=new Set(),t=[];perm.forEach((_,i)=>{if(seen.has(i))return;let j=i,l=0;while(!seen.has(j)){seen.add(j);j=perm[j];l++}t.push(l)});return t.sort((a,b)=>b-a).join(',')};
for(const n of [2,3,4,5,6]){
  const pc=-((n-1)**(n-1))/(n**n);const base=C(0.11,0.37);
  const r1=loopPerm(n,base,C(pc,0),Math.abs(pc)*0.3), r0=loopPerm(n,base,C(0,0),Math.abs(pc)*0.3), rinf=loopPerm(n,base,C(0,0),5);
  console.log(`n=${n}  p_c=${pc.toFixed(5)}  loop p_c: [${cycleType(r1)}]  loop 0: [${cycleType(r0)}]  big loop (=inverse of loop at infinity): [${cycleType(rinf)}]`);
}

// ---------- 3 ----------
console.log('\n=== 3. sentence = coin_a AND F(Tx,...,Tx), F monotone on k occurrences ===');
function analyse(k){
  const V=1<<k;const pc=b=>{let c=0;while(b){c+=b&1;b>>=1}return c};
  const res={total:0,fold:0,crit:0,critNoFold:0,foldNoCrit:0,examples:[]};
  for(let T=0;T<(1<<V);T++){const F=b=>(T>>b)&1;
    let mono=true;for(let b=0;b<V&&mono;b++)for(let j=0;j<k;j++)if(!(b>>j&1)&&F(b)>F(b|1<<j)){mono=false;break}
    if(!mono||F(0)===1||F(V-1)===0)continue; // nonconstant monotone
    // depends on all k variables? (keep all; duplicates are fine)
    res.total++;
    const w=Array(k+1).fill(0);for(let b=0;b<V;b++)if(F(b))w[pc(b)]++;
    const h=x=>w.reduce((s,c,j)=>s+c*x**j*(1-x)**(k-j),0);
    let s0=0,s1=0;for(let j=0;j<k;j++){if(F(1<<j))s0++;if(!F((V-1)&~(1<<j)))s1++}
    // interior critical points of phi=h/x with value >1  <=> in-range fold a_c=1/phi in (0,1)
    const G=4000;let fold=false,best=null;const phi=x=>h(x)/x;
    for(let i=2;i<G-1;i++){const x=i/G,a=phi(x-1/G),b=phi(x),c=phi(x+1/G);if(((b>a&&b>=c)||(b<a&&b<=c))&&b>1+1e-9){fold=true;best=[x,1/b]}}
    const crit=(s1===0&&s0<=1);
    if(fold)res.fold++;if(crit)res.crit++;if(crit&&!fold)res.critNoFold++;
    if(fold&&!crit){res.foldNoCrit++;if(res.examples.length<4)res.examples.push(`w=${JSON.stringify(w)} s0=${s0} s1=${s1} fold x=${best[0].toFixed(3)} a=${best[1].toFixed(4)}`)}
  }
  return res}
for(const k of [2,3,4]){const r=analyse(k);console.log(`k=${k}: monotone nonconstant F: ${r.total}; with in-range fold: ${r.fold}; satisfying (s1=0 & s0<=1): ${r.crit}; criterion but no fold: ${r.critNoFold}; fold but not criterion: ${r.foldNoCrit}`);r.examples.forEach(e=>console.log('   ',e))}
{const h=x=>3*x*x-2*x**3;let m=0,xm=0;for(let i=1;i<1e5;i++){const x=i/1e5;if(h(x)/x>m){m=h(x)/x;xm=x}}console.log(`Maj3: max h/x = ${m.toFixed(6)} at x=${xm.toFixed(4)} -> a_c = ${(1/m).toFixed(6)} (8/9 = ${(8/9).toFixed(6)})`)}

// ---------- 4 ----------
console.log('\n=== 4. factorization patterns of x^n + x - 1 mod primes (Frobenius cycle types) ===');
const mod=(a,p)=>((a%p)+p)%p;
function polyMulMod(a,b,f,p){// polys low-first, reduce mod monic f
  const r=Array(a.length+b.length-1).fill(0);for(let i=0;i<a.length;i++)if(a[i])for(let j=0;j<b.length;j++)r[i+j]=(r[i+j]+a[i]*b[j])%p;
  return polyMod(r,f,p)}
function trim(a){while(a.length>1&&a[a.length-1]===0)a.pop();return a}
function polyMod(a,f,p){a=a.slice();const n=f.length-1;for(let i=a.length-1;i>=n;i--){const c=a[i];if(c)for(let j=0;j<=n;j++)a[i-n+j]=mod(a[i-n+j]-c*f[j],p)}return trim(a.slice(0,Math.max(n,1)))}
function inv(a,p){let r=1,b=a%p,e=p-2;while(e){if(e&1)r=r*b%p;b=b*b%p;e>>=1}return r}
function polyGcd(a,b,p){a=trim(a.slice());b=trim(b.slice());while(!(b.length===1&&b[0]===0)){const lb=inv(b[b.length-1],p);const bm=b.map(c=>c*lb%p);const r=polyMod(a,bm,p);a=b;b=r}const l=inv(a[a.length-1],p);return a.map(c=>c*l%p)}
function polyPowX(e,f,p){let r=[1],b=[0,1];while(e>0){if(e%2)r=polyMulMod(r,b,f,p);b=polyMulMod(b,b,f,p);e=Math.floor(e/2)}return r}
function polyDiv(a,b,p){a=a.slice();const q=Array(Math.max(a.length-b.length+1,1)).fill(0);const lb=inv(b[b.length-1],p);for(let i=a.length-b.length;i>=0;i--){const c=a[i+b.length-1]*lb%p;q[i]=c;for(let j=0;j<b.length;j++)a[i+j]=mod(a[i+j]-c*b[j],p)}return trim(q)}
function ddfPattern(f,p){// f monic squarefree mod p, distinct-degree factorization -> degree multiset
  let g=f.slice(),pat=[];let xp=[0,1];let d=0;
  while(g.length-1>0){d++;xp=polyPowX(p,g,p); // x^{p} mod g, iterate composition via powering previous
    // compute x^{p^d} mod g directly
    let t=[0,1];for(let i=0;i<d;i++){t=powPoly(t,p,g,p)}
    const h=t.slice();while(h.length<2)h.push(0);h[1]=mod(h[1]-1,p);const gg=polyGcd(g,trim(h),p);const deg=gg.length-1;
    for(let i=0;i<deg/d;i++)pat.push(d);if(deg>0)g=polyDiv(g,gg,p);if(d>40)break}
  return pat.sort((a,b)=>b-a)}
function powPoly(b,e,f,p){let r=[1];b=polyMod(b,f,p);while(e>0){if(e%2)r=polyMulMod(r,b,f,p);b=polyMulMod(b,b,f,p);e=Math.floor(e/2)}return r}
const primes=[];for(let q=3;primes.length<120;q+=2){let ok=true;for(let d=3;d*d<=q;d+=2)if(q%d===0){ok=false;break}if(ok)primes.push(q)}
for(const n of [2,3,4,5,6,7,8,9,10,11]){
  const types=new Map();
  for(const p of primes){const f=Array(n+1).fill(0);f[0]=p-1;f[1]=1;f[n]=1; // x^n + x - 1
    const df=Array(n).fill(0);df[0]=1;df[n-1]=n%p; // derivative n x^{n-1} + 1
    if(polyGcd(f,trim(df),p).length>1)continue; // p divides discriminant
    const pat=ddfPattern(f,p).join('+');types.set(pat,(types.get(pat)||0)+1)}
  const pats=[...types.keys()];const irreducibleSomewhere=pats.includes(String(n));
  console.log(`n=${n}: ${pats.length} cycle types seen; n-cycle seen: ${irreducibleSomewhere}; types: ${pats.slice(0,8).join(' | ')}${pats.length>8?' ...':''}`)}

// ---------- 4b: certificates ----------
console.log('\n=== 4b. Dedekind certificates: n-cycle (irreducible), (m-1)+1 (2-transitive), one 2-cycle + odd parts (gives a transposition) => S_m ===');
function polyDivZ(a,b){// exact division of integer polys, low-first, b monic
  a=a.slice();const q=Array(a.length-b.length+1).fill(0);for(let i=a.length-b.length;i>=0;i--){const c=a[i+b.length-1];q[i]=c;for(let j=0;j<b.length;j++)a[i+j]-=c*b[j]}
  if(a.some(c=>c!==0))throw 'not divisible';return q}
for(let n=2;n<=20;n++){
  let f=Array(n+1).fill(0);f[0]=-1;f[1]=1;f[n]=1;let note='';
  if(n%6===5){f=polyDivZ(f,[1,-1,1]);note=' (= (x^2-x+1) * cofactor; testing cofactor)'}
  const m=f.length-1;const seen=new Set();
  for(const p of primes){const fp=f.map(c=>mod(c,p));const df=fp.map((c,i)=>mod(c*i,p)).slice(1);
    if(polyGcd(fp,trim(df),p).length>1)continue;seen.add(ddfPattern(fp,p).join('+'))}
  const has=t=>seen.has(t);const nc=has(String(m)),n1=m<=2?true:has(`${m-1}+1`);
  const tr=[...seen].some(t=>{const parts=t.split('+').map(Number);return parts.filter(x=>x===2).length===1&&parts.every(x=>x===2||x%2===1)});
  console.log(`n=${n}: degree ${m}${note}; m-cycle ${nc}, (m-1)+1 ${n1}, transposition-power ${tr} => ${nc&&n1&&(tr||m<=2)?'Galois group S_'+m:'NOT certified'}`)}

// ---------- 5: s0>=2 can still give an in-range fold (larger k) ----------
console.log('\n=== 5. F = x1 OR x2 OR Thr_t(m others): s0=2, s1=0 ===');
function binomTail(m,t,x){let s=0,c=1;for(let j=0;j<=m;j++){if(j>0)c=c*(m-j+1)/j;if(j>=t)s+=c*x**j*(1-x)**(m-j)}return s}
for(const [m,t] of [[2,2],[10,8],[200,180],[3,2],[5,3],[9,5],[21,11],[101,51]]){
  const h=x=>1-(1-x)**2*(1-binomTail(m,t,x));const phi=x=>h(x)/x;const G=20000;const crit=[];
  for(let i=2;i<G-1;i++){const x=i/G,a=phi(x-1/G),b=phi(x),c=phi(x+1/G);if((b>a&&b>=c)||(b<a&&b<=c))crit.push(`${b>a?'max':'min'} x=${x.toFixed(4)} phi=${b.toFixed(5)} a=${(1/b).toFixed(5)}`)}
  console.log(`m=${m}, t=${t}: interior critical points of h/x: ${crit.length?crit.join('; '):'none'}`)}
