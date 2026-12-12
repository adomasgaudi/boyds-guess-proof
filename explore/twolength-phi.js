// Check of the exterior-map reformulation used in TWO-LENGTH-PROOF.md.
// Phi(w) = w * prod_j (1 - z_j/w)^{p_j}, |z_j| = 1, p_j > 0, sum p_j = 2, maps |w|>1 onto C minus a star
// of capacity 1. On w = e^{iu}: |Phi| = H1(u) = prod |e^{iu} - z_j|^{p_j}, and arg Phi is constant on each
// arc between consecutive z_j (jumping by pi*p_j at z_j). So spike k has direction theta_k and length
// L_k = max over arc k of H1. We check: (1) BEM capacity of the star with these directions/lengths = 1;
// (2) direction gaps = pi * p_j. node explore/twolength-phi.js
const {hedgehog,C}=require('./dimitrov-capacity.js');
let seed=3;const rnd=()=>{seed=(seed*1103515245+12345)%2147483648;return seed/2147483648};
function star(x,p){const N=x.length;const spikes=[];
 for(let k=0;k<N;k++){const u0=x[k],u1=k+1<N?x[k+1]:x[0]+2*Math.PI;let best=-1,bu=0;
  for(let t=1;t<4000;t++){const u=u0+(u1-u0)*t/4000;let h=0;for(let j=0;j<N;j++)h+=p[j]*Math.log(Math.abs(2*Math.sin((u-x[j])/2)));if(h>best){best=h;bu=u}}
  // direction: arg of Phi(e^{i bu}) = bu + sum p_j * arg(1 - e^{i(x_j - bu)})
  const um=(u0+u1)/2;let ang=um;for(let j=0;j<N;j++){const d=x[j]-um;const re=1-Math.cos(d),im=-Math.sin(d);ang+=p[j]*Math.atan2(im,re)}
  spikes.push([Math.exp(best),ang])}return spikes}
for(let trial=0;trial<5;trial++){const N=2+Math.floor(rnd()*5);
 let g0=[...Array(N)].map(()=>0.3+rnd());const gs=g0.reduce((a,b)=>a+b);let acc=rnd();const x=g0.map(g=>{const v=acc;acc+=2*Math.PI*g/gs;return v});let p=[...Array(N)].map(()=>0.2+rnd());const s=p.reduce((a,b)=>a+b);p=p.map(v=>2*v/s);
 const sp=star(x,p);const cap=hedgehog(sp.map(([L,a])=>C.mul([L,0],C.exp(a))),60);
 const gaps=sp.map(([,a],k)=>{let g=(sp[(k+1)%N][1]-a)/Math.PI;g=((g%2)+2)%2;return g.toFixed(3)});
 console.log(`N=${N}: BEM capacity ${cap.toFixed(4)} (expect 1)  direction gaps/pi ${gaps.join(',')}  p ${p.map((v,j)=>p[(j+1)%N].toFixed(3)).join(',')}`)}
