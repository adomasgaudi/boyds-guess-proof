// Referee check (PROVABLE-GAIN Thm 4.1 vs BEM capacity; certificate slack). node explore/provable-referee-check.js
const {hedgehog,C}=require('./dimitrov-capacity.js');
const L4=Math.log(4);
const Q=(x,nu)=>(L4*(1-x)-2*Math.log(1+Math.exp(-nu)))/nu;
function bound(NA,N,lam){let b=Infinity;for(let nu=lam*NA;nu<lam*NA+80;nu*=1.003)b=Math.min(b,-L4/N+lam*(1-Q(NA/N,nu)));return b;}
let seed=777;const rnd=()=>{seed=(seed*1103515245+12345)%2147483648;return seed/2147483648};
const lc=(dirs,lens,M)=>Math.log(hedgehog(dirs.map((t,j)=>C.mul([lens[j],0],C.exp(t))),M));
const res=[];
for(let tr=0;tr<200;tr++){const NA=1+Math.floor(rnd()*5),NB=1+Math.floor(rnd()*6),lam=0.02+3*rnd()**1.5;const N=NA+NB;
 let dirs=[];for(let j=0;j<NA;j++)dirs.push(2*Math.PI*j/NA+0.5*(rnd()-.5)/NA);for(let j=0;j<NB;j++)dirs.push(2*Math.PI*rnd());
 const s=dirs.map(t=>((t%(2*Math.PI))+2*Math.PI)%(2*Math.PI)).sort((a,b)=>a-b);let m=2*Math.PI+s[0]-s[N-1];for(let i=1;i<N;i++)m=Math.min(m,s[i]-s[i-1]);if(m<0.1)continue;
 const lens=dirs.map((_,j)=>j<NA?Math.exp(lam):1);res.push({v:lc(dirs,lens,25)-bound(NA,N,lam),NA,N,lam,dirs,lens});}
res.sort((a,b)=>b.v-a.v);console.log('n',res.length);
for(const r of res.slice(0,6)){const v80=lc(r.dirs,r.lens,80)-bound(r.NA,r.N,r.lam);console.log(`NA=${r.NA} N=${r.N} lam=${r.lam.toFixed(3)} gap(M25)=${(-r.v).toFixed(5)} gap(M80)=${(-v80).toFixed(5)} dub-bound=${(r.lam-L4/r.N-bound(r.NA,r.N,r.lam)).toFixed(4)}`)}
{
// regular 5-star with long spikes, one unit spike at mid gap: exact-ish compare
for(const [NA,NB,lam] of [[5,1,2.657],[3,3,0.8],[2,2,0.4],[1,1,0.5],[4,4,1.2],[2,6,0.6]]){
 const N=NA+NB;const dirs=[];for(let j=0;j<NA;j++)dirs.push(2*Math.PI*j/NA);for(let j=0;j<NB;j++)dirs.push(2*Math.PI*(j+0.5)/NB+ (NB%NA==0?0:0.3/NA));
 const lens=dirs.map((_,j)=>j<NA?Math.exp(lam):1);
 const v=[40,80,160].map(M=>lc(dirs,lens,M));const rich=v[2]+(v[2]-v[1])**2/((v[1]-v[0])-(v[2]-v[1]));
 console.log(`NA=${NA} NB=${NB} lam=${lam}: logcap M40/80/160 ${v.map(a=>a.toFixed(6)).join(' ')} extrap ${rich.toFixed(6)} bound ${bound(NA,N,lam).toFixed(6)}`);}
}
{

const L2=Math.log(2);const C=0.329,target=C*4/L2,h=1e-4;let minSlack=Infinity,at=0,minNuSlack=Infinity;
for(let i=0;i<10000;i++){const x0=i*h,x1=Math.min(1,(i+1)*h);let best=-Infinity,bn=0;
 for(let nu=1e-3;nu<60;nu*=1.001){if(nu<8*C*x1/(1+x1))continue;const v=(1+x0)/(1-Q(x1,nu))-target;if(v>best){best=v;bn=nu}}
 if(best<minSlack){minSlack=best;at=x0}}
console.log('min slack (relative units of (1+x)/(1-Q)):',minSlack.toExponential(3),'at x0=',at);
}
