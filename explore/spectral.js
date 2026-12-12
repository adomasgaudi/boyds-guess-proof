// Direction A: affine circle-valued sentence systems x -> Kx + c on T^n.
// (1) static solutions = |det(I-K)|, period-p solutions = |det(I-K^p)| (checked by brute force mod N)
// (2) entropy of revision = log Mahler measure of det(zI-K) (Lyapunov check on Fibonacci liar)
// (3) minimal Mahler measure > 1 over char polys with coeffs in {-1,0,1}, degree 1..10 (least chaotic paradox)
const {roots,abs}=require('./poly.js');
function matmul(A,B){const n=A.length;return A.map((r,i)=>B[0].map((_,j)=>r.reduce((s,_,k)=>s+A[i][k]*B[k][j],0)))}
function det(A){const n=A.length;if(n===1)return A[0][0];let d=0;for(let j=0;j<n;j++){const M=A.slice(1).map(r=>r.filter((_,k)=>k!==j));d+=(j%2?-1:1)*A[0][j]*det(M)}return d}
function pow(K,p){let R=K.map((r,i)=>r.map((_,j)=>i===j?1:0));for(let i=0;i<p;i++)R=matmul(R,K);return R}
function countFixModN(A,N){// # x in (Z/N)^n with A x = 0 mod N  (n<=2 brute force)
 const n=A.length;let c=0;const idx=Array(n).fill(0);const tot=N**n;
 for(let t=0;t<tot;t++){let u=t;for(let i=0;i<n;i++){idx[i]=u%N;u=Math.floor(u/N)}
  if(A.every(r=>((r.reduce((s,a,k)=>s+a*idx[k],0))%N+N)%N===0))c++}return c}
console.log('--- (1) periodic revision cycles: |det(I-K^p)| vs brute count');
const systems={ 'Fibonacci liar  x=T(x)+T(y), y=T(x)':[[1,1],[1,0]], 'cat-map pair  x=2T(x)+T(y), y=T(x)+T(y)':[[2,1],[1,1]], 'reflection liar pair x=-T(y), y=-T(x)':[[0,-1],[-1,0]], 'rotation-type x=T(x)':[[1,0],[0,1]] };
for(const [name,K] of Object.entries(systems)){const row=[];for(let p=1;p<=6;p++){const A=pow(K,p).map((r,i)=>r.map((a,j)=>(i===j?1:0)-a));const d=Math.abs(det(A));row.push(d===0?'0(degenerate)':`${d}/${countFixModN(A,d)}`)}console.log(name.padEnd(45),row.join('  '))}
console.log('--- (2) Lyapunov exponent of Fibonacci liar revision vs log(golden)');
{let x=[0.1234567,0.7654321],v=[1e-9,0],s=0,steps=2000;for(let i=0;i<steps;i++){const nv=[v[0]+v[1],v[0]];const r=Math.hypot(...nv);s+=Math.log(r/Math.hypot(...v));v=nv.map(a=>a/r*1e-9);}
 console.log('lyapunov',(s/steps).toFixed(6),' log phi',Math.log((1+Math.sqrt(5))/2).toFixed(6))}
console.log('--- (3) least chaotic paradox with n sentences: min Mahler measure > 1, coeffs in {-1,0,1}');
const mahler=co=>roots(co).reduce((m,z)=>m*Math.max(1,abs(z)),1);
for(let n=1;n<=10;n++){let best=Infinity,bp=null,tame=0,tot=0;const N=3**n;
 for(let t=0;t<N;t++){let u=t;const co=[1];for(let i=0;i<n;i++){co.push((u%3)-1);u=Math.floor(u/3)}
  if(co[n]===0)continue; tot++; const M=mahler(co); if(M<1+1e-3){tame++;continue} if(M<best){best=M;bp=co.slice()}}
 console.log(`n=${n}  min M=${best.toFixed(6)}  entropy=${Math.log(best).toFixed(6)}  poly=${JSON.stringify(bp)}  zero-entropy(cyclotomic)=${tame}/${tot}`)}
