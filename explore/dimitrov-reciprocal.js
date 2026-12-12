// Reciprocal alpha of degree n with k pairs (alpha, 1/conj alpha) off the unit circle (|alpha| <= R = e^{c/n})
// and m = n - 2k conjugates ON the circle. Dimitrov's hedgehog K(alpha^2, alpha^4): inside partners' spikes are
// contained in the outside ones, so K = k spikes of length <= R^4, k of length <= R^2, 2m of length 1.
// Model a k-fold symmetric arrangement: per period 1 long (R^4), 1 medium (R^2), u = 2m/k unit spikes.
// Under z -> z^k the image is a p-star (p = 2+u) with lengths e^{4c kappa}, e^{2c kappa}, 1 x u (kappa = k/n),
// and cap(K)^k = cap(image). Find the largest c with max_angles cap(image) < 1.
// This is the constant Dimitrov's argument would give with a sharp (multi-length) hedgehog bound, IF the
// k-fold symmetric arrangement is extremal (conjectural). node explore/dimitrov-reciprocal.js
const {hedgehog,C}=require('./dimitrov-capacity.js');
let seed=11;const rnd=()=>{seed=(seed*1103515245+12345)%2147483648;return seed/2147483648};
function maxCap(lengths,M=16,iters=300,restarts=4){const p=lengths.length;let best=-1,bx=null;
 const f=th=>hedgehog(lengths.map((L,i)=>C.mul([L,0],C.exp(i===0?0:th[i-1]))),M);
 // start from equally spaced arrangements with random orders + random
 for(let r=0;r<restarts;r++){let x=[...Array(p-1)].map((_,i)=>r===0?2*Math.PI*(i+1)/p:rnd()*2*Math.PI),fx=f(x),step=0.5;
  for(let it=0;it<iters;it++){const y=x.slice();y[Math.floor(rnd()*(p-1))]+=(rnd()*2-1)*step;const fy=f(y);if(fy>fx){x=y;fx=fy}else step=Math.max(0.005,step*0.99)}
  if(fx>best){best=fx;bx=x}}return [best,bx]}
const rows=[];
for(const [k,m] of [[1,0],[3,1],[2,1],[3,2],[1,1],[2,3],[1,2],[1,3],[1,4],[1,6]]){ // kappa = k/(2k+m)
 const n=2*k+m,kappa=k/n,u=2*m; // per k-period: 1 long, 1 medium, 2m/k unit... use k periods => per period (1,1,2m/k): need integer -> take k | 2m or k=1
 if((2*m)%k){continue}
 const lens=c=>[Math.exp(4*c*kappa),Math.exp(2*c*kappa)].concat(Array(2*m/k).fill(1));
 let lo=0,hi=3;for(let i=0;i<14;i++){const mid=(lo+hi)/2;const [cap]=maxCap(lens(mid));if(cap<1)lo=mid;else hi=mid}
 const [capAt]=maxCap(lens(lo),40,200,2);
 rows.push([kappa,lo]);console.log(`k=${k} m=${m} kappa=${kappa.toFixed(3)} p=${2+2*m/k}: threshold c ~ ${lo.toFixed(4)}  (check cap at c: ${capAt.toFixed(4)})`)}
console.log('kappa=1/2 exact (two-length alternating): c =',Math.log((Math.sqrt(17)-1)/2).toFixed(4));
console.log('Dimitrov general (log2)/4 =',(Math.log(2)/4).toFixed(4),' Dimitrov Thm 6 (log2)/2 =',(Math.log(2)/2).toFixed(4),' Pritsker log(1+sqrt2)/2 =',(Math.log(1+Math.SQRT2)/2).toFixed(4),' Dubickas non-recip 0.3096, Smyth log theta0 =',Math.log(1.324718).toFixed(4));
