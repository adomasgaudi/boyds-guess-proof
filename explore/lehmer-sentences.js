// Normalise the 13-occurrence Lehmer system (signs, order) and print it as sentences. node explore/lehmer-sentences.js
const K0=[[0,0,0,0,-1,0,0,0,0,0],[0,0,0,1,0,0,0,-1,0,0],[1,0,0,0,0,0,0,0,0,0],[0,0,0,-1,-1,0,0,0,0,0],[0,0,0,0,0,0,-1,0,0,0],[0,-1,0,0,0,0,0,0,0,-1],[0,0,0,0,0,-1,0,0,0,0],[0,0,0,0,0,0,0,0,1,0],[0,-1,0,0,0,0,0,0,0,0],[0,0,1,0,0,0,0,0,0,0]];
const n=10,LEHMER=[1,1,0,-1,-1,-1,-1,-1,0,1,1];
function charpoly(K){let M=K.map((r,i)=>r.map((_,j)=>i===j?1n:0n));const a=[1n];const Kb=K.map(r=>r.map(BigInt));
 for(let k=1;k<=n;k++){const AM=Kb.map(r=>M[0].map((_,j)=>r.reduce((s,v,t)=>s+v*M[t][j],0n)));let tr=0n;for(let i=0;i<n;i++)tr+=AM[i][i];const ak=-tr/BigInt(k);a.push(ak);M=AM.map((r,i)=>r.map((v,j)=>i===j?v+ak:v))}return a.map(Number)}
// best sign pattern: d in {+-1}^n minimising negatives of d_i d_j K_ij
let best=null,bn=99;for(let m=0;m<1<<n;m++){const d=[...Array(n)].map((_,i)=>m>>i&1?-1:1);let neg=0;for(let i=0;i<n;i++)for(let j=0;j<n;j++)if(d[i]*d[j]*K0[i][j]<0)neg++;if(neg<bn){bn=neg;best=d}}
let K=K0.map((r,i)=>r.map((v,j)=>best[i]*best[j]*v));
console.log('min number of negative coefficients after sign change:',bn);
// order: follow the reading graph from vertex 0 (i reads j) as a DFS on "reads" edges
const order=[];const seen=new Set();(function dfs(i){if(seen.has(i))return;seen.add(i);order.push(i);for(let j=0;j<n;j++)if(K[i][j])dfs(j)})(3);
for(let i=0;i<n;i++)if(!seen.has(i))order.push(i);
K=order.map(i=>order.map(j=>K[i][j]));
console.log('charpoly Lehmer?',charpoly(K).join()===LEHMER.join(),' T-occurrences',K.flat().reduce((s,v)=>s+Math.abs(v),0));
console.log(JSON.stringify(K));
const name=i=>`s${i+1}`;
for(let i=0;i<n;i++){const pos=[],neg=[];for(let j=0;j<n;j++){if(K[i][j]>0)pos.push(j);if(K[i][j]<0)neg.push(j)}
 const circ=[...pos.map(j=>`x${j+1}`),...neg.map(j=>`-x${j+1}`)].join(' + ').replace(/\+ -/g,'- ');
 let sent;const P=pos.map(j=>`T⌜${name(j)}⌝`).join(' ⊗ ');const N=neg.map(j=>`T⌜${name(j)}⌝`);
 if(neg.length===0)sent=P;else if(pos.length===0&&neg.length===1)sent=`T⌜${name(neg[0])}⌝ ⊸ 𝟏`;else if(pos.length===0)sent=`(${N.join(' ⊗ ')}) ⊸ 𝟏`;else sent=`${N.join(' ⊗ ')} ⊸ ${P}`;
 console.log(`${name(i)} ≡ ${sent.padEnd(30)}  revision: x${i+1}' = ${circ}`)}
// cycles (simple), for the record
const cyc=[];const path=[];function walk(s,v,vis){for(let j=0;j<n;j++)if(K[v][j]){if(j===s)cyc.push(path.concat([v]).map(x=>x+1));else if(j>s&&!vis.has(j)){vis.add(j);path.push(v);walk(s,j,vis);path.pop();vis.delete(j)}}}
for(let s=0;s<n;s++)walk(s,s,new Set([s]));
console.log('simple cycles (reads-graph), with sign of weight:');for(const c of cyc){let w=1;for(let t=0;t<c.length;t++)w*=K[c[t]-1][c[(t+1)%c.length]-1];console.log('  len',c.length,'weight',w,c.join('→'))}
