// (cyclotomic products are skipped via Mahler measure < 1.001: their multiple roots give spurious house 1+eps)
// Falsification test: min of n*log(house) over reciprocal monic integer polynomials (coeffs in {-2..2} up to deg 8,
// {-1,0,1} up to deg 16) with a root off... any non-cyclotomic irreducible-ish one (house > 1 + 1e-7).
// Also the same over non-reciprocal ones (Boyd: ~0.4217 for 3|n), for comparison. node explore/dimitrov-falsify.js
const {roots,abs}=require('./poly.js');
function house(co){return roots(co).reduce((m,z)=>Math.max(m,abs(z)),0)}
function scan(maxDeg,coefs,recip){let best={v:9}; for(let n=2;n<=maxDeg;n++){
  const h=recip?Math.floor(n/2):n-1; // free middle coefficients a1..a_h (recip: a_{n-i}=a_i, a_n=1)
  const B=coefs.length;const tot=B**h;
  for(let t=0;t<tot;t++){let u=t;const a=[1];for(let i=0;i<h;i++){a.push(coefs[u%B]);u=Math.floor(u/B)}
   let co;if(recip){co=Array(n+1);for(let i=0;i<=n;i++)co[i]=i<=h?a[i]:a[n-i];if(n%2===0){} }else{co=a.concat([1]);co=a.slice();co.push(1);if(co.length!==n+1)continue}
   if(!recip&&co.every((v,i)=>v===co[n-i]))continue; // skip reciprocal in the non-recip scan (only +1 type)
   const H=house(co);if(H<1+1e-6)continue;const M=roots(co).reduce((m,z)=>m*Math.max(1,abs(z)),1);if(M<1.001)continue;const v=n*Math.log(H);if(v<best.v)best={v,n,co:co.join(',')}}}
 return best}
console.log('reciprocal, coeffs {-1,0,1}, deg<=16:',JSON.stringify(scan(16,[-1,0,1],true)));
console.log('reciprocal, coeffs {-2..2}, deg<=10:',JSON.stringify(scan(10,[-2,-1,0,1,2],true)));
console.log('non-reciprocal, constant term 1, coeffs {-1,0,1}, deg<=12:',JSON.stringify(scan(12,[-1,0,1],false)));
