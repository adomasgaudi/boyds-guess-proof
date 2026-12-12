// shared: complex numbers + polynomial roots (Aberth/Durand-Kerner)
const C=(re,im=0)=>({re,im});
const add=(a,b)=>C(a.re+b.re,a.im+b.im), sub=(a,b)=>C(a.re-b.re,a.im-b.im);
const mul=(a,b)=>C(a.re*b.re-a.im*b.im,a.re*b.im+a.im*b.re);
const div=(a,b)=>{const d=b.re*b.re+b.im*b.im;return C((a.re*b.re+a.im*b.im)/d,(a.im*b.re-a.re*b.im)/d)};
const abs=a=>Math.hypot(a.re,a.im);
// coeffs: monic, highest first [1,a1,...,an]
function roots(co){const n=co.length-1;let z=[];for(let k=0;k<n;k++)z.push(C(0.4*Math.cos(2*Math.PI*k/n+0.3)+0.9*Math.cos(k), 0.9*Math.sin(2*Math.PI*k/n+0.3)));
 const ev=x=>{let r=C(co[0]);for(let i=1;i<=n;i++)r=add(mul(r,x),C(co[i]));return r};
 for(let it=0;it<2000;it++){let mx=0;for(let i=0;i<n;i++){let d=C(co[0]);for(let j=0;j<n;j++)if(j!==i)d=mul(d,sub(z[i],z[j]));const s=div(ev(z[i]),d);z[i]=sub(z[i],s);mx=Math.max(mx,abs(s))}if(mx<1e-14)break}
 return z}
module.exports={C,add,sub,mul,div,abs,roots};
