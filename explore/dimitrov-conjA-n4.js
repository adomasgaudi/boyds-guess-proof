// Conjecture A check at n = 4: free-angle max of hedgehog capacity, 4 spikes length 1 and 4 of length b,
// vs alternating formula ((1+b^4)/4)^(1/4). node explore/dimitrov-conjA-n4.js
const {hedgehog,C}=require('./dimitrov-capacity.js');
let seed=99;const rnd=()=>{seed=(seed*1103515245+12345)%2147483648;return seed/2147483648};
for(const b of [0.6,0.9]){const n=4;let best=-1,bx;
 const f=th=>{const v=[[1,0]];for(let k=1;k<n;k++)v.push(C.exp(th[k-1]));for(let k=0;k<n;k++)v.push(C.mul([b,0],C.exp(th[n-1+k])));return hedgehog(v,12)};
 for(let r=0;r<6;r++){let x=[...Array(2*n-1)].map(()=>rnd()*2*Math.PI),fx=f(x),step=1;
  for(let it=0;it<500;it++){const y=x.slice();y[Math.floor(rnd()*y.length)]+=(rnd()*2-1)*step;const fy=f(y);if(fy>fx){x=y;fx=fy}else step=Math.max(0.01,step*0.993)}
  if(fx>best){best=fx;bx=x}}
 const v=[[1,0]];for(let k=1;k<n;k++)v.push(C.exp(bx[k-1]));for(let k=0;k<n;k++)v.push(C.mul([b,0],C.exp(bx[n-1+k])));
 console.log(`n=4 b=${b}: free max ${hedgehog(v,50).toFixed(5)}  alternating ${Math.pow((1+b**4)/4,1/4).toFixed(5)}  angles ${bx.map(t=>((t*180/Math.PI)%360+360)%360|0).join(',')}`)}
