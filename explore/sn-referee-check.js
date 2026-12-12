// Independent referee check (does not use sn-core.js)
const PI=Math.PI;
function m(rho){ // 2*int_0^{asin rho} th*cot th dth, Simpson
  const A=Math.asin(rho), N=2000, h=A/N; let s=0;
  const f=t=> t===0?1:t*Math.cos(t)/Math.sin(t);
  for(let i=0;i<=N;i++){const w=(i===0||i===N)?1:(i%2?4:2); s+=w*f(i*h);} return 2*s*h/3; }
console.log('m(1)=',m(1),' pi log2=',PI*Math.log(2));
// complex helpers
const cmul=(a,b)=>[a[0]*b[0]-a[1]*b[1],a[0]*b[1]+a[1]*b[0]];
function F(w,x,q){ // prod (1 - w conj z)^q principal
  let lr=0, ar=0;
  for(let j=0;j<x.length;j++){const c=Math.cos(x[j]),s=Math.sin(x[j]);
    // w*conj(z)
    const re=1-(w[0]*c+w[1]*s), im=-(w[1]*c-w[0]*s);
    lr+=q[j]*0.5*Math.log(re*re+im*im); ar+=q[j]*Math.atan2(im,re);}
  return [Math.exp(lr)*Math.cos(ar),Math.exp(lr)*Math.sin(ar)];
}
function rnd(a,b){return a+(b-a)*Math.random();}
let worstJ=Infinity, worstJ0=0, worstArg=0, worstInt=0;
for(let trial=0;trial<300;trial++){
  const n=1+Math.floor(Math.random()*5), N=1+Math.floor(Math.random()*2*n);
  let x=Array.from({length:N},()=>rnd(0,2*PI)).sort((a,b)=>a-b);
  let q=Array.from({length:N},()=>Math.random()**2+0.01); const S=q.reduce((a,b)=>a+b); q=q.map(v=>v*2*n/S);
  // arc maxima of H by dense sampling + golden refine
  const H=u=>{let l=0;for(let j=0;j<N;j++)l+=q[j]*Math.log(Math.abs(2*Math.sin((u-x[j])/2)));return Math.exp(l);};
  const h=[];
  for(let k=0;k<N;k++){const a=x[k], b=k<N-1?x[k+1]:x[0]+2*PI; let best=-1,bu=0;
    const M=4000; let prev=-Infinity,dec=0;
    for(let i=1;i<M;i++){const u=a+(b-a)*i/M, v=H(u); if(v>best){best=v;bu=u;}
      // unimodality check of log H (superlevel intervals)
      if(v<prev-1e-12) dec=1; else if(dec && v>prev+1e-12) worstInt++; prev=v;}
    let lo=bu-(b-a)/M, hi=bu+(b-a)/M; for(let it=0;it<100;it++){const m1=lo+(hi-lo)/3,m2=hi-(hi-lo)/3; if(H(m1)<H(m2))lo=m1; else hi=m2;}
    h.push(Math.max(best,H((lo+hi)/2)));
    // arg slope check: arg F on arc vs formula
    for(let t=0;t<5;t++){const u=rnd(a,b); const f=F([Math.cos(u),Math.sin(u)],x,q);
      let psi=0; for(let j=0;j<N;j++){let d=((u-x[j])%(2*PI)+2*PI)%(2*PI); psi+=q[j]*(d/2-PI/2);}
      const diff=Math.atan2(Math.sin(Math.atan2(f[1],f[0])-psi),Math.cos(Math.atan2(f[1],f[0])-psi));
      worstArg=Math.max(worstArg,Math.abs(diff), Math.abs(Math.hypot(f[0],f[1])-H(u))/(1+H(u)));}
  }
  const hmax=Math.max(...h);
  for(const fac of [1.0000001,1.01,1.3,3]){
    const lam=hmax*fac;
    // J0 by midpoint quadrature
    const Q=200000; let s=0; for(let i=0;i<Q;i++){const u=2*PI*(i+0.5)/Q; const f=F([Math.cos(u),Math.sin(u)],x,q); s+=Math.log(Math.hypot(lam-f[0],-f[1]));}
    s/=Q; worstJ0=Math.max(worstJ0,Math.abs(s-Math.log(lam-1)));
    const lhs=h.reduce((a,v)=>a+m(v/lam),0)/n, rhs=2*PI*Math.log(lam/(lam-1));
    worstJ=Math.min(worstJ,(lhs-rhs)/rhs);
  }
  if(trial===0) console.log('sample n',n,'N',N,'h',h.map(v=>v.toFixed(4)).join(','));
}
console.log('min relative slack of (J):',worstJ,' max |J0 err|:',worstJ0,' max arg/mod err:',worstArg,' non-unimodal hits:',worstInt);
// roots
function bis(f,a,b){for(let i=0;i<200;i++){const c=(a+b)/2; if(f(a)*f(c)<=0)b=c; else a=c;}return (a+b)/2;}
const D=x=>2*PI*Math.log(x/(x-1))-PI*Math.log(2)-m(x**-0.5);
const Dr=x=>2*PI*Math.log(x/(x-1))-0.5*(PI*Math.log(2)+m(x**-0.5));
const xs=bis(D,2,3), xr=bis(Dr,3,6);
console.log('x*=',xs,' c=',Math.log(xs)/4,'  x_r*=',xr,' c_r=',Math.log(xr)/4,' log theta0=',Math.log(1.324717957244746));
let minD=Infinity; for(let x=1.0001;x<xs;x+=0.0005) minD=Math.min(minD,D(x)); let minDr=Infinity; for(let x=1.0001;x<xr;x+=0.0005) minDr=Math.min(minDr,Dr(x));
console.log('min D on (1,x*):',minD,' min Dr on (1,xr*):',minDr);
// Lemma L random test on long intervals with unimodal v
let wl=Infinity; for(let t=0;t<200;t++){const L=rnd(0.1,40),c=rnd(0,L),rho=rnd(0.05,0.999),w=rnd(0.05,5),t0=rnd(-10,10);
 const v=t=>rho*Math.exp(-(((t-c)/w)**2)); const M=200000; let s=0; for(let i=0;i<M;i++){const tt=t0+L*(i+0.5)/M; const vv=v(tt-t0); s+=0.5*Math.log(1-2*vv*Math.cos(tt)+vv*vv);} s*=L/M; wl=Math.min(wl,s+m(rho));}
console.log('Lemma L min slack (should be >=0):',wl);
// sharpness: v=min(rho,cos t)
for(const rho of [0.3,0.8,0.999]){const M=400000;let s=0;for(let i=0;i<M;i++){const tt=-PI/2+PI*(i+0.5)/M;const vv=Math.min(rho,Math.cos(tt));s+=0.5*Math.log(1-2*vv*Math.cos(tt)+vv*vv);}s*=PI/M;console.log('sharp rho',rho,s,-m(rho));}
