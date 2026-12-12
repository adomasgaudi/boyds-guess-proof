// Silly-case hunt for the frozen statement Challenge/TheoremJ.lean (theorem_J), exact form:
//   2π·log(λ/(λ−1)) ≤ (1/n)·Σ_k ∫₀^{M_k/λ} (2/s)·arcsin s ds,  H(θ)=∏|e^{iθ}−w_j|^{q_j}, Σq=2n.
// Caps M_k = true arc maxima (the strongest case), λ = max_k M_k·(1+ε).
const PI = Math.PI;
function mfun(r){ // ∫₀^r 2 arcsin(s)/s ds, Simpson, r ≤ 1
  const N=4000; let h=r/N, S=0;
  const f=s=> s===0?2:2*Math.asin(s)/s;
  for(let i=0;i<=N;i++){const w=(i===0||i===N)?1:(i%2?4:2); S+=w*f(i*h);}
  return S*h/3;
}
function check(x,q,eps,label){
  const N=x.length, n=q.reduce((a,b)=>a+b,0)/2;
  const H=t=>x.reduce((P,xj,j)=>P*Math.pow(Math.abs(2*Math.sin((t-xj)/2)),q[j]),1);
  const zs=[...new Set(x.map(v=>((v%(2*PI))+2*PI)%(2*PI)))].sort((a,b)=>a-b);
  const M=[]; for(let k=0;k<zs.length;k++){const a=zs[k], b=k+1<zs.length?zs[k+1]:zs[0]+2*PI; let mx=0;
    for(let i=0;i<=20000;i++){mx=Math.max(mx,H(a+(b-a)*i/20000));} M.push(mx);}
  const lam=Math.max(...M)*(1+eps);
  const lhs=2*PI*Math.log(lam/(lam-1)), rhs=M.reduce((s,Mk)=>s+mfun(Mk/lam),0)/n;
  console.log(`${label.padEnd(34)} n=${n.toFixed(3)} arcs=${M.length} maxH=${Math.max(...M).toFixed(4)} λ=${lam.toFixed(4)}  LHS=${lhs.toFixed(6)} RHS=${rhs.toFixed(6)} slack=${(rhs-lhs).toExponential(2)} ${rhs>=lhs-1e-9?'OK':'VIOLATED'}`);
  return rhs-lhs;
}
console.log('m(1) =',mfun(1),' π log 2 =',PI*Math.log(2));
check([0],[1],1e-6,'one point, q=1 (n=1/2): equality');
check([0,PI],[1,1],1e-6,'two antipodal, q=1 (n=1): equality');
check([0,2*PI/3,4*PI/3],[2/3,2/3,2/3],1e-6,'three equal, Σq=2 (n=1)');
check([0,1],[1,1],1e-6,'two close points (n=1)');
check([0,0.5,3],[0.3,1.2,2.5],1e-3,'unequal weights (n=2)');
let worst=Infinity; let seed=7; const rnd=()=>(seed=(seed*16807)%2147483647)/2147483647;
for(let t=0;t<200;t++){const N=1+Math.floor(rnd()*6); const x=[...Array(N)].map(()=>rnd()*2*PI); const q=[...Array(N)].map(()=>0.1+rnd()*2);
  const nn=q.reduce((a,b)=>a+b,0)/2; const s=(()=>{const log=console.log;console.log=()=>{};const r=check(x,q,1e-4,'');console.log=log;return r;})(); worst=Math.min(worst,s);}
console.log('200 random configs (N≤6, real weights), min slack =',worst.toExponential(3));
// negative control: halve the (1/n) factor -> must fail at the equality case
{const lam=2*(1+1e-6); console.log('control (1/(2n) instead of 1/n), one point:', (mfun(2/lam)/(2*0.5)) >= 2*PI*Math.log(lam/(lam-1)) ? 'holds (BAD: no control)' : 'fails, as it should');}
