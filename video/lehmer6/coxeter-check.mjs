// Coxeter element of T(2,3,7) (E10): char poly vs Lehmer's polynomial
const n=10; const edges=[]; // centre 0; arm a: 1 ; arm b: 2,3 ; arm c: 4..9 (length 6)
edges.push([0,1]); edges.push([0,2],[2,3]); edges.push([0,4]); for(let i=4;i<9;i++)edges.push([i,i+1]);
const B=[...Array(n)].map((_,i)=>[...Array(n)].map((_,j)=>i===j?2:0)); for(const [a,b] of edges){B[a][b]=-1;B[b][a]=-1;}
const I=()=>[...Array(n)].map((_,i)=>[...Array(n)].map((_,j)=>+(i===j)));
const mul=(X,Y)=>X.map((r,i)=>Y[0].map((_,j)=>r.reduce((s,_,k)=>s+X[i][k]*Y[k][j],0)));
let W=I(); for(let i=0;i<n;i++){const S=I(); for(let j=0;j<n;j++) S[i][j]-=B[i][j]; W=mul(W,S);}
// char poly by Faddeev-LeVerrier
let M=I(),c=[1]; let AM; for(let k=1;k<=n;k++){AM=mul(W,M); const tr=AM.reduce((s,r,i)=>s+r[i],0); const ck=-tr/k; c.push(Math.round(ck)); M=AM.map((r,i)=>r.map((v,j)=>v+(i===j?ck:0)));}
console.log(c.join(','));
