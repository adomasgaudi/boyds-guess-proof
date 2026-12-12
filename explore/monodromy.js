// Direction C: genuine branch points + non-abelian monodromy in polynomial (independent-copy) semantics.
// "tripled liar with bias p":  x == NOT(coin_p AND Tx AND Tx AND Tx)  ->  x = 1 - p x^3,  i.e. p x^3 + x - 1 = 0.
// Static values = 3 roots (p != 0). Branch points: discriminant of p x^3 + x - 1 in x is -4p - 27p^2 = 0 -> p = -4/27 (and p=0, where a root runs to infinity).
const {C,add,sub,mul,abs,roots}=require('./poly.js');
const rootsAt=p=>{const q=C(p.re,p.im);// monic: x^3 + x/p - 1/p
 const inv=(a)=>{const d=a.re*a.re+a.im*a.im;return C(a.re/d,-a.im/d)};const ip=inv(q);
 return monicRoots([C(1),C(0),ip,mul(C(-1),ip)])};
function monicRoots(co){// complex-coefficient Durand-Kerner, degree 3
 const n=3;let z=[C(0.4,0.9),C(-0.7,0.3),C(0.2,-0.8)];const ev=x=>{let r=co[0];for(let i=1;i<=n;i++)r=add(mul(r,x),co[i]);return r};
 const dv=(a,b)=>{const d=b.re*b.re+b.im*b.im;return C((a.re*b.re+a.im*b.im)/d,(a.im*b.re-a.re*b.im)/d)};
 for(let it=0;it<500;it++){for(let i=0;i<n;i++){let d=C(1);for(let j=0;j<n;j++)if(j!==i)d=mul(d,sub(z[i],z[j]));z[i]=sub(z[i],dv(ev(z[i]),d))}}return z}
function track(center,radius,base){// loop p around `center`, starting/ending at `base`; follow roots by continuity
 const start=rootsAt(base);let cur=start.map(z=>({...z}));const path=[];
 // path: base -> center+radius (straight), circle, back
 const a0=Math.atan2(base.im-center.im,base.re-center.re);const steps=4000;
 const pts=[];const R0=Math.hypot(base.re-center.re,base.im-center.im);
 for(let s=0;s<=steps;s++){const t=s/steps;const r=R0+(radius-R0)*t;pts.push(C(center.re+r*Math.cos(a0),center.im+r*Math.sin(a0)))}
 for(let s=1;s<=steps;s++){const a=a0+2*Math.PI*s/steps;pts.push(C(center.re+radius*Math.cos(a),center.im+radius*Math.sin(a)))}
 for(let s=steps;s>=0;s--){const t=s/steps;const r=R0+(radius-R0)*t;pts.push(C(center.re+r*Math.cos(a0),center.im+r*Math.sin(a0)))}
 for(const p of pts){const nr=rootsAt(p);const used=new Set();cur=cur.map(z=>{let bi=-1,bd=1e9;nr.forEach((w,i)=>{if(!used.has(i)&&abs(sub(w,z))<bd){bd=abs(sub(w,z));bi=i}});used.add(bi);return nr[bi]})}
 return start.map(z=>cur.findIndex(w=>abs(sub(w,z))<1e-6)) }
const base=C(0.1,0.3);
console.log('roots at base p=0.1+0.3i:',rootsAt(base).map(z=>`${z.re.toFixed(3)}${z.im>=0?'+':''}${z.im.toFixed(3)}i`).join(', '));
console.log('loop around p=-4/27 (branch point):',JSON.stringify(track(C(-4/27,0),0.05,base)));
console.log('loop around p=0 (root escapes to infinity):',JSON.stringify(track(C(0,0),0.05,base)));
console.log('loop around p=0.5 (no branch point):',JSON.stringify(track(C(0.5,0),0.05,base)));
// real picture: at p = -4/27 two real static values collide (saddle-node); for real p < -4/27 only one real value
for(const p of [-0.5,-0.2,-4/27+1e-4,-0.1,0.5,1]){const r=rootsAt(C(p,0));console.log('p=',p.toFixed(4),' real static values:',r.filter(z=>Math.abs(z.im)<1e-7).map(z=>z.re.toFixed(4)).join(', '))}
// In-range branch point: "biased majority truth-teller"  x == coin_a AND Maj(Tx,Tx,Tx)  ->  x = a(3x^2 - 2x^3)
// non-zero static values solve 2a x^2 - 3a x + 1 = 0; discriminant 9a^2 - 8a = 0 at a = 8/9.
for(const a of [1,0.95,8/9,0.85]){const D=9*a*a-8*a;console.log('a=',a.toFixed(4),' static values: 0', D>=0?`, ${((3*a-Math.sqrt(D))/(4*a)).toFixed(4)}, ${((3*a+Math.sqrt(D))/(4*a)).toFixed(4)}`:` (+ complex pair ${(3/4).toFixed(2)} ± ${(Math.sqrt(-D)/(4*a)).toFixed(4)}i)`)}
