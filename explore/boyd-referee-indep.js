// Independent completeness check: enumerate monic integer P of degree n with all roots in |z|<=R using ONLY
// the crude rigorous bound |s_k| <= n R^k (integer power sums, exact integers), k<=3n. No Toeplitz, no floats in tests
// except the bound n*R^k (computed with 1e-9 relative inflation). Output: leaves as [1,a1..an] with a1>=0.
const n=+process.argv[2]; const th=1.3247179572447460; const R=Math.pow(th,1.5/n)*(1+1e-12);
const K=3*n; const bnd=[n]; for(let k=1;k<=K;k++) bnd.push(n*Math.pow(R,k)*(1+1e-9));
const a=new Array(n+1).fill(0); a[0]=1; const s=new Array(K+1).fill(0); s[0]=n; const out=[];
function T(k){let t=0;const J=Math.min(k-1,n);for(let j=1;j<=J;j++)t+=a[j]*s[k-j];return t;}
function rec(k){
  const t=T(k); let lo,hi;
  if(k<n){ lo=Math.ceil((-bnd[k]-t)/k); hi=Math.floor((bnd[k]-t)/k); if(k===1) lo=Math.max(lo,0);} else {hi=Math.floor(Math.pow(R,n)+1e-9); lo=-hi;}
  for(let v=lo;v<=hi;v++){ if(k===n&&v===0) continue; a[k]=v; s[k]=-k*v-t; if(Math.abs(s[k])>bnd[k]) continue;
    if(k===n){ let ok=true; for(let m=n+1;m<=K;m++){ s[m]=-T(m); if(Math.abs(s[m])>bnd[m]){ok=false;break;} } if(ok) out.push(JSON.stringify(a)); }
    else rec(k+1); }
}
rec(1); require('fs').writeFileSync(process.argv[3], out.join('\n')+'\n'); console.log('n',n,'leaves',out.length);
