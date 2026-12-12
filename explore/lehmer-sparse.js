// Search for the sparsest integer matrix with characteristic polynomial = Lehmer's polynomial
// (fewest T-occurrences = l1 norm). Moves: conjugation by elementary unimodular matrices
// E = I + t e_ij, which preserves the char poly; annealing on the l1 norm. Exact recheck at the end.
// node explore/lehmer-sparse.js [runs] [iters]
const runs=+process.argv[2]||200, iters=+process.argv[3]||200000;
const LEHMER=[1,1,0,-1,-1,-1,-1,-1,0,1,1];
function charpoly(K){const n=K.length;let M=K.map((r,i)=>r.map((_,j)=>i===j?1n:0n));const a=[1n];const Kb=K.map(r=>r.map(BigInt));
 for(let k=1;k<=n;k++){const AM=Kb.map(r=>M[0].map((_,j)=>r.reduce((s,v,t)=>s+v*M[t][j],0n)));let tr=0n;for(let i=0;i<n;i++)tr+=AM[i][i];const ak=-tr/BigInt(k);a.push(ak);M=AM.map((r,i)=>r.map((v,j)=>i===j?v+ak:v))}return a.map(Number)}
const n=10;const comp=Array.from({length:n},()=>Array(n).fill(0));for(let i=0;i<9;i++)comp[i][i+1]=1;for(let j=0;j<n;j++)comp[9][j]=-LEHMER[10-j];
const l1=K=>{let s=0;for(const r of K)for(const v of r)s+=Math.abs(v);return s};
const nnz=K=>K.flat().filter(v=>v).length;
let seed=987654321;const rnd=()=>{seed=(seed*1103515245+12345)%2147483648;return seed/2147483648};
// apply K -> E K E^-1 with E = I + t e_ij  (row_i += t row_j ; col_j -= t col_i)
function conj(K,i,j,t){const R=K.map(r=>r.slice());for(let c=0;c<n;c++)R[i][c]+=t*R[j][c];for(let r=0;r<n;r++)R[r][j]-=t*R[r][i];return R}
let best=comp,bestW=l1(comp);const hist={};
for(let run=0;run<runs;run++){let K=comp.map(r=>r.slice());
 // random scramble first
 for(let s=0;s<30;s++){const i=Math.floor(rnd()*n),j=Math.floor(rnd()*n);if(i!==j)K=conj(K,i,j,rnd()<0.5?1:-1)}
 let cur=l1(K),T=3;
 for(let it=0;it<iters;it++){const i=Math.floor(rnd()*n),j=Math.floor(rnd()*n);if(i===j)continue;const t=rnd()<0.5?1:-1;
  const K2=conj(K,i,j,t);const w=l1(K2);if(w<=cur||rnd()<Math.exp((cur-w)/T)){K=K2;cur=w;if(w<bestW){bestW=w;best=K.map(r=>r.slice())}}T=Math.max(0.05,T*0.99997)}
 hist[cur]=(hist[cur]||0)+1}
console.log('final l1 histogram over runs',JSON.stringify(hist));
console.log('best l1 (T-occurrences)',bestW,' nnz',nnz(best),' charpoly',charpoly(best).join(','),' Lehmer?',charpoly(best).join()===LEHMER.join());
console.log(best.map(r=>r.map(v=>String(v).padStart(3)).join('')).join('\n'));
console.log(JSON.stringify(best));
