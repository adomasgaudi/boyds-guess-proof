// Numerical sanity checks for the special cases proved in TWO-LENGTH-PROOF.md (bound B = ((a^n+b^n)/4)^(1/n)).
// (1) regular 2n-gon directions, every assignment of n long / n short spikes (dissymmetrization case);
// (2) a non-regular dissymmetrization-reachable aabb configuration (n=2, gaps 60,110,100,90 deg);
// (3) a non-reachable near-regular alternating perturbation (expected below B, but NOT covered by the proofs);
// (4) contraction case: spikes of K_alt rotated so that no pairwise angle increases.
// node explore/twolength-cases.js
const {hedgehog,C}=require('./dimitrov-capacity.js');
const a=1,b=0.7;const deg=Math.PI/180;
const cap=(spikes,M=40)=>hedgehog(spikes.map(([L,t])=>C.mul([L,0],C.exp(t))),M);
const B=n=>Math.pow((a**n+b**n)/4,1/n);
console.log('(1) regular 2n-gon, all assignments');
for(const n of [2,3]){let worst=0,wa='';const N=2*n;
 for(let m=0;m<1<<N;m++){let c=0;for(let j=0;j<N;j++)if(m>>j&1)c++;if(c!==n)continue;
  const sp=[...Array(N)].map((_,j)=>[m>>j&1?a:b,2*Math.PI*j/N]);const v=cap(sp,30);if(v>worst){worst=v;wa=[...Array(N)].map((_,j)=>m>>j&1?'a':'b').join('')}}
 console.log(`  n=${n}: max over assignments ${worst.toFixed(5)} (${wa})  bound ${B(n).toFixed(5)}`)}
console.log('(2) reachable non-regular aabb, gaps 60,110,100,90 deg');
{const th=[0,60,170,270].map(x=>x*deg);const sp=[[a,th[0]],[a,th[1]],[b,th[2]],[b,th[3]]];console.log(`  cap ${cap(sp,60).toFixed(5)}  bound ${B(2).toFixed(5)}`)}
console.log('(3) near-regular alternating perturbations (not covered by any proof here)');
for(const eps of [5,15]){const th=[0,90+eps,180,270-eps].map(x=>x*deg);const sp=[[a,th[0]],[b,th[1]],[a,th[2]],[b,th[3]]];console.log(`  eps=${eps}deg: cap ${cap(sp,60).toFixed(5)}  bound ${B(2).toFixed(5)}`)}


