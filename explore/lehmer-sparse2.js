// Sparsest systems with entropy log(Lehmer): char poly = Lehmer * R, R a product of z and cyclotomics (deg R <= 3).
// Same conjugation-annealing as lehmer-sparse.js, started from the companion matrix of L*R. node explore/lehmer-sparse2.js
const LEHMER=[1,1,0,-1,-1,-1,-1,-1,0,1,1];
const mul=(a,b)=>{const r=Array(a.length+b.length-1).fill(0);a.forEach((x,i)=>b.forEach((y,j)=>r[i+j]+=x*y));return r};
const Rs={'1':[1],'z':[1,0],'z-1':[1,-1],'z+1':[1,1],'z^2+1':[1,0,1],'z^2+z+1':[1,1,1],'z^2-z+1':[1,-1,1],'(z-1)^2':[1,-2,1],'z^2-1':[1,0,-1],'z(z-1)':[1,-1,0],'z(z+1)':[1,1,0],'z^2':[1,0,0],
 '(z-1)(z^2+z+1)':[1,0,0,-1],'(z+1)(z^2+1)':[1,1,1,1],'(z-1)(z^2+1)':[1,-1,1,-1],'(z+1)(z^2-z+1)':[1,0,0,1],'z^3':[1,0,0,0],'z^2(z-1)':[1,-1,0,0]};
function charpoly(K){const n=K.length;let M=K.map((r,i)=>r.map((_,j)=>i===j?1n:0n));const a=[1n];const Kb=K.map(r=>r.map(BigInt));
 for(let k=1;k<=n;k++){const AM=Kb.map(r=>M[0].map((_,j)=>r.reduce((s,v,t)=>s+v*M[t][j],0n)));let tr=0n;for(let i=0;i<n;i++)tr+=AM[i][i];const ak=-tr/BigInt(k);a.push(ak);M=AM.map((r,i)=>r.map((v,j)=>i===j?v+ak:v))}return a.map(Number)}
let seed=4242;const rnd=()=>{seed=(seed*1103515245+12345)%2147483648;return seed/2147483648};
const l1=K=>{let s=0;for(const r of K)for(const v of r)s+=Math.abs(v);return s};
for(const [name,R] of Object.entries(Rs)){const P=mul(LEHMER,R);const n=P.length-1;
 const comp=Array.from({length:n},()=>Array(n).fill(0));for(let i=0;i<n-1;i++)comp[i][i+1]=1;for(let j=0;j<n;j++)comp[n-1][j]=-P[n-j];
 const conj=(K,i,j,t)=>{const R2=K.map(r=>r.slice());for(let c=0;c<n;c++)R2[i][c]+=t*R2[j][c];for(let r=0;r<n;r++)R2[r][j]-=t*R2[r][i];return R2};
 let best=comp,bestW=l1(comp);
 for(let run=0;run<40;run++){let K=comp.map(r=>r.slice());for(let s=0;s<30;s++){const i=Math.floor(rnd()*n),j=Math.floor(rnd()*n);if(i!==j)K=conj(K,i,j,rnd()<0.5?1:-1)}
  let cur=l1(K),T=3;for(let it=0;it<80000;it++){const i=Math.floor(rnd()*n),j=Math.floor(rnd()*n);if(i===j)continue;const K2=conj(K,i,j,rnd()<0.5?1:-1);const w=l1(K2);
   if(w<=cur||rnd()<Math.exp((cur-w)/T)){K=K2;cur=w;if(w<bestW){bestW=w;best=K.map(r=>r.slice())}}T=Math.max(0.05,T*0.99996)}}
 const ok=charpoly(best).join()===P.join();
 console.log(`R=${name.padEnd(16)} n=${n} P=[${P}] companion l1=${l1(comp)} best l1=${bestW} exact=${ok} P(1)=${P.reduce((s,v)=>s+v,0)}`);
 if(bestW<=13)console.log('   ',JSON.stringify(best))}
