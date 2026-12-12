const fs=require('fs');const s=fs.readFileSync(process.argv[2],'utf8');let i=s.indexOf('CH={"n"')+3,d=0,j=i;for(;j<s.length;j++){if(s[j]=='{')d++;else if(s[j]=='}'){d--;if(!d)break}}
const CH=JSON.parse(s.slice(i,j+1));
function roots(c){// c low->high, monic leading
 const n=c.length-1,a=c.map(v=>v/c[n]);let z=[];for(let k=0;k<n;k++){const t=2*Math.PI*k/n+.4;z.push([1.1*Math.cos(t),1.1*Math.sin(t)])}
 const ev=(x,y)=>{let pr=0,pi=0;for(let k=n;k>=0;k--){const t=pr*x-pi*y+a[k];pi=pr*y+pi*x;pr=t}return[pr,pi]};
 for(let it=0;it<5000;it++){let mx=0;const nz=z.map((q,ii)=>{let [pr,pi]=ev(q[0],q[1]);let dr=1,di=0;z.forEach((w,jj)=>{if(jj===ii)return;const xr=q[0]-w[0],xi=q[1]-w[1];const t=dr*xr-di*xi;di=dr*xi+di*xr;dr=t});const den=dr*dr+di*di;const sr=(pr*dr+pi*di)/den,si=(pi*dr-pr*di)/den;mx=Math.max(mx,Math.hypot(sr,si));return[q[0]-sr,q[1]-si]});z=nz;if(mx<1e-15)break}return z}
const TK=[[.5,.379],[.45,.391],[.4,.405],[1/3,.428],[.25,.469],[.2,.504],[1/6,.534],[.125,.586],[.1,.629],[.05,.777],[.02,.996],[.01,1.17],[.005,1.345],[.001,1.753],[.0001,2.333]];
const KC=k=>{let c=.379;for(const[t,v]of TK)if(t>=k-1e-12)c=v;return Math.max(c,Math.log(1/k)/4)};
for(let n=2;n<=18;n++){const [h,co]=CH.H[n];const z=roots(co),m=z.map(q=>Math.hypot(...q));const H=Math.max(...m);const rv=co.slice().reverse();const rec=co.every((v,i)=>v===rv[i])||co.every((v,i)=>v===-rv[i]);const off=m.filter(v=>Math.abs(v-1)>1e-6).length,k=off/2;const nl=n*Math.log(H);
 let o=`${n} coef ${JSON.stringify(co)} house ${H.toFixed(6)} stored ${(+h).toFixed(6)} nlog ${nl.toFixed(4)} ${rec?'recip':'nonrec'} off ${off} dbl ${nl>=Math.log(2)/2?'OK':'BELOW'}`;
 if(rec){o+=` r3794 ${nl>=.3794?'OK':'BELOW'} K(k=${k}) ${KC(k/n).toFixed(3)} ${nl>=KC(k/n)?'OK':'BELOW'}`}console.log(o)}
