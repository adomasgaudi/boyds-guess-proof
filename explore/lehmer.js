// LEHMER-PARADOX checks (node explore/lehmer.js). Exact BigInt arithmetic where it matters.
// (A) char poly of candidate 10-sentence systems vs Lehmer's polynomial
// (B) periodic-valuation counts |det(I-K^p)| (= Pierce-Lehmer numbers) and their slow growth
// (C) brute-force check that the affine constant c does not change the count (3x3 example)
// (D) search for sparse realisations (fewest T-occurrences) of Lehmer's polynomial
// (E) hidden liar: paradoxical systems have no odd-period valuations (brute force)
const {roots,abs}=require('./poly.js');
const B=x=>BigInt(x);
function matmul(A,C){const n=A.length,m=C[0].length,k=C.length;const R=[];for(let i=0;i<n;i++){R.push([]);for(let j=0;j<m;j++){let s=0n;for(let t=0;t<k;t++)s+=A[i][t]*C[t][j];R[i].push(s)}}return R}
const eye=n=>Array.from({length:n},(_,i)=>Array.from({length:n},(_,j)=>i===j?1n:0n));
// Faddeev-LeVerrier, exact: returns [1,a1,...,an] with det(zI-K)=sum a_k z^{n-k}
function charpoly(K){const n=K.length;let M=eye(n);const a=[1n];let AM;
 for(let k=1;k<=n;k++){AM=matmul(K,M);let tr=0n;for(let i=0;i<n;i++)tr+=AM[i][i];const ak=-tr/B(k);if(ak*B(k)!==-tr)throw 'nonexact';a.push(ak);
  M=AM.map((r,i)=>r.map((v,j)=>i===j?v+ak:v))}return a}
// Bareiss exact determinant
function det(A0){const A=A0.map(r=>r.slice());const n=A.length;let sign=1n,prev=1n;
 for(let k=0;k<n-1;k++){if(A[k][k]===0n){let s=k+1;while(s<n&&A[s][k]===0n)s++;if(s===n)return 0n;[A[k],A[s]]=[A[s],A[k]];sign=-sign}
  for(let i=k+1;i<n;i++)for(let j=k+1;j<n;j++)A[i][j]=(A[i][j]*A[k][k]-A[i][k]*A[k][j])/prev;prev=A[k][k]}
 return sign*A[n-1][n-1]}
const LEHMER=[1n,1n,0n,-1n,-1n,-1n,-1n,-1n,0n,1n,1n]; // z^10+z^9-z^7-z^6-z^5-z^4-z^3+z+1
const eq=(p,q)=>p.length===q.length&&p.every((v,i)=>v===q[i]);
const mahler=co=>roots(co.map(Number)).reduce((m,z)=>m*Math.max(1,abs(z)),1);
const l1=K=>K.flat().reduce((s,v)=>s+(v<0n?-v:v),0n);
const nnz=K=>K.flat().filter(v=>v!==0n).length;
const show=K=>K.map(r=>r.map(v=>String(v).padStart(3)).join('')).join('\n');

console.log('=== (A) candidate systems');
// A1: companion matrix: s_i = T(s_{i+1}) for i<10, s_10 = combination
const comp=Array.from({length:10},()=>Array(10).fill(0n));for(let i=0;i<9;i++)comp[i][i+1]=1n;
for(let j=0;j<10;j++)comp[9][j]=-LEHMER[10-j]; // x10' = -a10 x1 - a9 x2 - ... - a1 x10
console.log('companion  charpoly=Lehmer?',eq(charpoly(comp),LEHMER),' T-occurrences',l1(comp),' nnz',nnz(comp));
// A2: E10 = T(2,3,7) tree. vertices: 0 centre; arm a: 1 ; arm b: 2,3 ; arm c: 4..9 (length 6)
const edges=[[0,1],[0,2],[2,3],[0,4],[4,5],[5,6],[6,7],[7,8],[8,9]];
const adj=Array.from({length:10},()=>Array(10).fill(0n));for(const[u,v]of edges){adj[u][v]=1n;adj[v][u]=1n}
// bipartition by depth parity
const depth=[0,1,1,2,1,2,3,4,5,6];const black=depth.map(d=>d%2===0);
// reflection s_i in root coordinates (simply laced): (s_i x)_i = -x_i + sum_{j~i} x_j, other coords unchanged
const refl=i=>{const R=eye(10);R[i][i]=-1n;for(let j=0;j<10;j++)if(adj[i][j])R[i][j]=1n;return R};
let cox=eye(10);for(let i=0;i<10;i++)cox=matmul(refl(i),cox); // s_9 ... s_0 applied in order 0..9
const cpc=charpoly(cox);console.log('E10 Coxeter (sequential order 0..9) charpoly=',cpc.join(','),' Lehmer?',eq(cpc,LEHMER));
// bipartite: first all black (commuting), then all white
let SB=eye(10),SW=eye(10);for(let i=0;i<10;i++){if(black[i])SB=matmul(refl(i),SB);else SW=matmul(refl(i),SW)}
const bip=matmul(SW,SB);console.log('E10 bipartite Coxeter  Lehmer?',eq(charpoly(bip),LEHMER),' T-occurrences',l1(bip),' nnz',nnz(bip));
console.log(show(bip));
// Jacobi (simultaneous) version K = A - I : not Lehmer
const jac=adj.map((r,i)=>r.map((v,j)=>i===j?v-1n:v));const cpj=charpoly(jac);
console.log('E10 simultaneous "neighbours minus me" K=A-I charpoly',cpj.join(','),' M=',mahler(cpj).toFixed(6));
// E_n family: Coxeter polys and Mahler measures n=6..12 (T(2,3,n-3))
for(let n=6;n<=13;n++){const e=[[0,1],[0,2],[2,3]];let prev=0;for(let k=4;k<n;k++){e.push([prev,k]);prev=k}
 const A=Array.from({length:n},()=>Array(n).fill(0n));for(const[u,v]of e){A[u][v]=1n;A[v][u]=1n}
 let C=eye(n);for(let i=0;i<n;i++){const R=eye(n);R[i][i]=-1n;for(let j=0;j<n;j++)if(A[i][j])R[i][j]=1n;C=matmul(R,C)}
 const cp=charpoly(C);console.log(`E${n}: M(Coxeter)=${mahler(cp).toFixed(6)}`)}

console.log('\n=== (B) periodic valuations of the Lehmer system: N_p=|det(I-K^p)| (Pierce-Lehmer numbers)');
const lam=mahler(LEHMER);console.log('Lehmer number',lam.toFixed(9),' log',Math.log(lam).toFixed(9));
{let Kp=eye(10);const out=[];for(let p=1;p<=60;p++){Kp=matmul(Kp,comp);const A=Kp.map((r,i)=>r.map((v,j)=>(i===j?1n:0n)-v));const d=det(A);const N=d<0n?-d:d;
  out.push([p,N]);}
 console.log(out.slice(0,20).map(([p,N])=>`p=${p}:${N}`).join('  '));
 for(const [p,N] of out)if([10,20,30,40,50,60].includes(p))console.log(`p=${p}  (1/p)log N_p=${(Math.log(Number(N))/p).toFixed(5)}`);
 const zeros=out.filter(([p,N])=>N===0n).map(([p])=>p);console.log('p with N_p=0 (degenerate):',zeros.length?zeros:'none');
 // primes among N_p (Lehmer's original interest)
 const isPrime=n=>{if(n<2n)return false;for(let d=2n;d*d<=n;d++)if(n%d===0n)return false;return true};
 console.log('p<=30 with N_p prime:',out.filter(([p,N])=>p<=30&&N<10n**13n&&isPrime(N)).map(([p,N])=>`${p}(${N})`).join(' '));}

console.log('\n=== (C) affine constant does not change counts (brute force on (1/(2N) Z/Z)^3)');
{const K=[[1,1,0],[0,1,1],[1,0,0]];const n=3;
 for(const c of [[0,0,0],[1,0,0],[1,1,1]]){ // c in units of 1/2
  for(const p of [1,2,3]){ // count x with f^p(x)=x, f(x)=Kx+c/2, x in (1/L)Z/Z ; solutions are rational with denom | 2*det
   const Kb=K.map(r=>r.map(B));let Kp=eye(3);for(let i=0;i<p;i++)Kp=matmul(Kp,Kb);const d=det(Kp.map((r,i)=>r.map((v,j)=>(i===j?1n:0n)-v)));const D=Number(d<0n?-d:d);
   const L=2*D;let cnt=0;const f=x=>K.map((r,i)=>((r.reduce((s,a,k)=>s+a*x[k],0)+c[i]*L/2)%L+L)%L);
   for(let a=0;a<L;a++)for(let b=0;b<L;b++)for(let e=0;e<L;e++){let x=[a,b,e];for(let i=0;i<p;i++)x=f(x);if(x[0]===a&&x[1]===b&&x[2]===e)cnt++}
   process.stdout.write(`c=${c.map(v=>v/2)} p=${p}: |det|=${D} count=${cnt}   `)}console.log()}}

console.log('\n=== (E) hidden liar: system with P(1)=0 and certificate y, count periodic points by brute force');
{// x1' = T x1 + T x2 + 1/2 ,  x2' = T x1  ... y=(1,-1)? check y(I-K)=0
 const K=[[1,1],[1,0]];// not singular at 1; use instead K=[[2,1],[-1,0]] : P=(z-1)^2 ; and K=[[1,1],[0,2]]: P=(z-1)(z-2), y=(1,-1)?
 const sys=[{K:[[1,1],[0,2]],c:[1,0],name:'x1=T x1 (x) T x2 (x) bot ; x2=T x2 (x) T x2'},{K:[[0,1],[1,1]],c:[1,1],name:'x1=T x2 (x) bot ; x2= T x1 (x) T x2 (x) bot (P=z^2-z-1, not paradoxical)'},
  {K:[[2,1,0],[1,1,1],[0,0,1]],c:[0,0,1],name:'cat map skewed over a liar coordinate x3=T x3 (x) bot'}];
 for(const {K,c,name} of sys){const n=K.length;const L=12;const row=[];
  for(let p=1;p<=6;p++){let cnt=0;const tot=L**n;for(let t=0;t<tot;t++){let u=t;const x0=[];for(let i=0;i<n;i++){x0.push(u%L);u=Math.floor(u/L)}
    let x=x0.slice();for(let s=0;s<p;s++)x=K.map((r,i)=>((r.reduce((q,a,k)=>q+a*x[k],0)+c[i]*L/2)%L+L)%L);if(x.every((v,i)=>v===x0[i]))cnt++}row.push(`p${p}:${cnt}`)}
  console.log(name,' [grid 1/12]  ',row.join(' '))}}

console.log('\n=== (D) sparse realisations of Lehmer: random search over {-1,0,1} matrices, minimise T-occurrences');
{let rng=12345;const rnd=()=>{rng=(rng*1103515245+12345)%2147483648;return rng/2147483648};
 // fast float charpoly for search, exact recheck at the end
 const cpF=K=>{const n=10;let M=Array.from({length:n},(_,i)=>Array.from({length:n},(_,j)=>i===j?1:0));const a=[1];
  for(let k=1;k<=n;k++){const AM=Array.from({length:n},()=>Array(n).fill(0));for(let i=0;i<n;i++)for(let t=0;t<n;t++){const v=K[i][t];if(v)for(let j=0;j<n;j++)AM[i][j]+=v*M[t][j]}
   let tr=0;for(let i=0;i<n;i++)tr+=AM[i][i];const ak=-tr/k;a.push(ak);for(let i=0;i<n;i++)AM[i][i]+=ak;M=AM}return a};
 const L=LEHMER.map(Number);const cost=K=>{const a=cpF(K);let d=0;for(let i=0;i<=10;i++)d+=Math.abs(a[i]-L[i]);return d};
 let best=null,bestW=99;const found=new Set();
 for(let run=0;run<300;run++){let K=Array.from({length:10},()=>Array(10).fill(0));
  // start from a random Hamiltonian cycle-ish skeleton
  const perm=[...Array(10).keys()].sort(()=>rnd()-0.5);for(let i=0;i<10;i++)K[perm[i]][perm[(i+1)%10]]=rnd()<0.5?1:-1;
  let cur=cost(K)+0.3*K.flat().filter(v=>v).length,T=2;
  for(let it=0;it<20000;it++){const i=Math.floor(rnd()*10),j=Math.floor(rnd()*10),old=K[i][j];const nv=[-1,0,1][Math.floor(rnd()*3)];if(nv===old)continue;K[i][j]=nv;
   const cc=cost(K);const nc=cc+0.3*K.flat().filter(v=>v).length;if(nc<=cur||rnd()<Math.exp((cur-nc)/T)){cur=nc;if(cc===0){const w=K.flat().filter(v=>v).length;if(w<bestW){bestW=w;best=K.map(r=>r.slice())}}}else K[i][j]=old;T*=0.9997}}
 if(best){const Kb=best.map(r=>r.map(B));console.log('best found: T-occurrences',bestW,' exact Lehmer?',eq(charpoly(Kb),LEHMER));console.log(show(Kb))}else console.log('none found')}
