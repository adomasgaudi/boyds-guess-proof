// Logarithmic capacity (= transfinite diameter) of unions of segments, by a boundary-element
// solve of the equilibrium problem: piecewise-constant charge on graded panels, collocation at
// panel midpoints, exact panel integrals of log|z-t|. Exported for the experiment scripts.
// node explore/dimitrov-capacity.js  -> self-tests against closed forms.
const C={add:(a,b)=>[a[0]+b[0],a[1]+b[1]],sub:(a,b)=>[a[0]-b[0],a[1]-b[1]],mul:(a,b)=>[a[0]*b[0]-a[1]*b[1],a[0]*b[1]+a[1]*b[0]],
 div:(a,b)=>{const d=b[0]*b[0]+b[1]*b[1];return[(a[0]*b[0]+a[1]*b[1])/d,(a[1]*b[0]-a[0]*b[1])/d]},abs:a=>Math.hypot(a[0],a[1]),
 log:a=>[Math.log(Math.hypot(a[0],a[1])),Math.atan2(a[1],a[0])],exp:t=>[Math.cos(t),Math.sin(t)]};
function zlogz(z){if(z[0]===0&&z[1]===0)return [0,0];return C.mul(z,C.log(z))}
// integral over s in [0,1] of log|z-(u+s d)| ds
function panelInt(z,u,w){const d=C.sub(w,u);const zeta=C.div(C.sub(z,u),d);const zm1=[zeta[0]-1,zeta[1]];
 const r=C.sub(zlogz(zeta),zlogz(zm1));return Math.log(C.abs(d))+r[0]-1}
function solve(A,b){const n=b.length;for(let k=0;k<n;k++){let p=k;for(let i=k+1;i<n;i++)if(Math.abs(A[i][k])>Math.abs(A[p][k]))p=i;[A[k],A[p]]=[A[p],A[k]];[b[k],b[p]]=[b[p],b[k]];
  for(let i=k+1;i<n;i++){const f=A[i][k]/A[k][k];if(f){for(let j=k;j<n;j++)A[i][j]-=f*A[k][j];b[i]-=f*b[k]}}}
 const x=Array(n).fill(0);for(let i=n-1;i>=0;i--){let s=b[i];for(let j=i+1;j<n;j++)s-=A[i][j]*x[j];x[i]=s/A[i][i]}return x}
// segments: array of [u,w] complex endpoints. M panels each, graded (cosine) toward both ends.
function capacity(segs,M=40){const panels=[];
 for(const [u,w] of segs){for(let k=0;k<M;k++){const s0=(1-Math.cos(Math.PI*k/M))/2,s1=(1-Math.cos(Math.PI*(k+1)/M))/2;
   const d=C.sub(w,u);panels.push([C.add(u,[d[0]*s0,d[1]*s0]),C.add(u,[d[0]*s1,d[1]*s1])])}}
 const n=panels.length;const A=[],b=[];
 for(let i=0;i<n;i++){const [p,q]=panels[i];const z=[(p[0]+q[0])/2,(p[1]+q[1])/2];const row=[];
  for(let j=0;j<n;j++)row.push(panelInt(z,panels[j][0],panels[j][1]));row.push(-1);A.push(row);b.push(0)}
 A.push(Array(n).fill(1).concat([0]));b.push(1);
 const x=solve(A,b);return Math.exp(x[n])} // potential constant V = log cap
// hedgehog with vertices (complex)
const hedgehog=(verts,M)=>capacity(verts.map(v=>[[0,0],v]),M);
module.exports={capacity,hedgehog,C};
if(require.main===module){
 console.log('segment [0,1]: cap',hedgehog([[1,0]]).toFixed(6),' exact 0.25');
 for(const N of [2,3,4,6]){const v=[...Array(N)].map((_,k)=>C.exp(2*Math.PI*k/N));console.log(`regular ${N}-star: cap`,hedgehog(v).toFixed(6),' exact',Math.pow(4,-1/N).toFixed(6))}
 for(const M of [20,40,80])console.log(`M=${M} 3-star`,hedgehog([...Array(3)].map((_,k)=>C.exp(2*Math.PI*k/3)),M).toFixed(7));
 // alternating two-length star: n of length a, n of length b at angles pi/n apart: exact ((a^n+b^n)/4)^(1/n)
 for(const [n,a,b] of [[2,1,0.5],[3,1.2,0.7]]){const v=[];for(let k=0;k<n;k++){v.push(C.mul([a,0],C.exp(2*Math.PI*k/n)));v.push(C.mul([b,0],C.exp(2*Math.PI*k/n+Math.PI/n)))}
  console.log(`alternating n=${n} a=${a} b=${b}: cap`,hedgehog(v).toFixed(6),' exact',Math.pow((a**n+b**n)/4,1/n).toFixed(6))}
 console.log('arc check: two antipodal unequal spikes [−0.3,1]: ',hedgehog([[1,0],[-0.3,0]]).toFixed(6),' exact',(1.3/4).toFixed(6));
}
