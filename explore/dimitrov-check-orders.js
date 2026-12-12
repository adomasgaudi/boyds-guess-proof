// Per-order maxima for Conjecture A (companion to dimitrov-check-sc.js): for each cyclic order of
// n long (a=1) and n short (b) spikes, the maximal capacity over directions, relative to the formula.
// node explore/dimitrov-check-orders.js
process.argv.push('quick'); // reuse functions only
const m = require('./dimitrov-check-sc.js');
function orders(n){const N=2*n,seen=new Set(),res=[];for(let x=0;x<(1<<N);x++){let c=0;for(let i=0;i<N;i++)c+=(x>>i)&1;if(c!==n)continue;let canon=Infinity;for(let r=0;r<N;r++){const rot=((x>>r)|(x<<(N-r)))&((1<<N)-1);canon=Math.min(canon,rot)}if(!seen.has(canon)){seen.add(canon);res.push(canon)}}return res}
for(const [n,b] of [[3,0.5],[4,0.7],[4,0.3]]){const formula=Math.pow((1+b**n)/4,1/n);
 for(const x of orders(n)){const L=[];for(let i=0;i<2*n;i++)L.push((x>>i)&1?1:b);
  const r=m.maxOverDirections(L,4,100*n);console.log(`n=${n} b=${b} order ${L.map(v=>v===1?'a':'b').join('')}: max cap/formula = ${(r.best/formula).toFixed(10)}  min angle ${(Math.min(...r.t)*180/Math.PI).toFixed(2)} deg`)}}
