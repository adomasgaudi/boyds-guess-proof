// Kill test for "use the shorter alpha^2 spikes": maximise hedgehog capacity over spike directions.
// E2: free angles, n spikes of length a=1 and n of length b. Compare with alternating formula ((a^n+b^n)/4)^(1/n).
// E3: Dimitrov's actual hedgehog for N conjugates of common modulus R: spikes R^2 e^{2i th_k}, R^4 e^{4i th_k};
//     maximise over th (conjugation-closed or free); find R* with max cap = 1, report c = N log R*.
// node explore/dimitrov-extremal.js
const {hedgehog,C}=require('./dimitrov-capacity.js');
let seed=7;const rnd=()=>{seed=(seed*1103515245+12345)%2147483648;return seed/2147483648};
function maximise(f,dim,iters=600,restarts=6){let best=-1,bx=null;
 for(let r=0;r<restarts;r++){let x=[...Array(dim)].map(()=>rnd()*2*Math.PI),fx=f(x),step=1.0;
  for(let it=0;it<iters;it++){const y=x.slice();const i=Math.floor(rnd()*dim);y[i]+=(rnd()*2-1)*step;const fy=f(y);if(fy>fx){x=y;fx=fy}else step=Math.max(0.01,step*0.995)}
  if(fx>best){best=fx;bx=x}}return [best,bx]}
console.log('=== E2: free angles, n spikes length 1 and n spikes length b');
for(const n of [2,3]){for(const b of [0.5,0.8,0.95]){
 const f=th=>{const v=[[1,0]];for(let k=1;k<n;k++)v.push(C.exp(th[k-1]));for(let k=0;k<n;k++)v.push(C.mul([b,0],C.exp(th[n-1+k])));return hedgehog(v,16)};
 const [best,x]=maximise(f,2*n-1,500,5);
 const v=[[1,0]];for(let k=1;k<n;k++)v.push(C.exp(x[k-1]));for(let k=0;k<n;k++)v.push(C.mul([b,0],C.exp(x[n-1+k])));
 const alt=Math.pow((1+b**n)/4,1/n),all=Math.pow(4,-1/(2*n));
 console.log(`n=${n} b=${b}: max found ${hedgehog(v,60).toFixed(5)}  alternating ${alt.toFixed(5)}  Dubinin(all length 1) ${all.toFixed(5)}  angles(deg) ${x.map(t=>((t*180/Math.PI)%360+360)%360|0).join(',')}`)}}

console.log('\n=== E3: Dimitrov hedgehog K(alpha^2, alpha^4), N conjugates of modulus R');
function hh(th,R,M){const v=[];for(const t of th){v.push(C.mul([R*R,0],C.exp(2*t)));v.push(C.mul([R**4,0],C.exp(4*t)))}return hedgehog(v,M)}
for(const N of [2,3,4,5]){
 // conjugation-closed parametrisation: pairs (t,-t), plus a real point (t=0 or pi) if N odd
 const np=Math.floor(N/2);
 const mk=(x)=>{const th=[];for(let k=0;k<np;k++){th.push(x[k]);th.push(-x[k])}if(N%2)th.push(x[np]>Math.PI?Math.PI:0);return th};
 const Rtest=Math.pow(1.5616,1/(2*N)); // alternating ceiling radius
 const [bestC,xc]=maximise(x=>hh(mk(x),1,14),np+(N%2),400,6);
 const [bestF,xf]=maximise(x=>hh(x,1,14),N,400,6);
 // critical R: cap scales as R^4 only if all spikes scaled equally -- not here, so bisect R for each optimum config
 const crit=(th)=>{let lo=1,hi=2;for(let i=0;i<30;i++){const m=(lo+hi)/2;if(hh(th,m,40)<1)lo=m;else hi=m}return lo};
 const Rc=crit(mk(xc)),Rf=crit(xf);
 console.log(`N=${N}: cap at R=1: conj-closed max ${hh(mk(xc),1,60).toFixed(5)}, free max ${hh(xf,1,60).toFixed(5)}, Dubinin 2N-star ${Math.pow(4,-1/(2*N)).toFixed(5)}`);
 console.log(`      re-maximising at each R is needed for the true R*; with these configs: c_conj=${(N*Math.log(Rc)).toFixed(4)}  c_free=${(N*Math.log(Rf)).toFixed(4)}  (Dimitrov ${(Math.log(2)/4).toFixed(4)}, alternating ${(Math.log(1.5616)/2).toFixed(4)})`);
 console.log(`      conj-closed angles(deg): ${mk(xc).map(t=>((t*180/Math.PI)%360+360)%360|0).join(',')}`)}
