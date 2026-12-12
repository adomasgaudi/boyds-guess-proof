// Direction D: quantum truth object. Values = rays in C^2 (Bloch sphere). Boolean negation = Pauli X.
// Liar "x is the +1 ray of N": N(theta,phi) = sin(theta)(cos(phi) X + sin(phi) Y) + cos(theta) Z.
// theta=pi/2, phi=0 is N = X (Boolean negation, fixed ray |+>); theta=0 is N = Z (phase flip, fixed ray |0> = "true").
// Transport the fixed ray once round phi in [0,2pi] at fixed theta; discrete Berry phase = -arg prod <u_k|u_{k+1}>.
function ev(theta,phi){// +1 eigenvector (cos(theta/2), e^{i phi} sin(theta/2))
 return [[Math.cos(theta/2),0],[Math.sin(theta/2)*Math.cos(phi),Math.sin(theta/2)*Math.sin(phi)]]}
const inner=(u,v)=>{// <u|v>
 let re=0,im=0;for(let k=0;k<2;k++){const [a,b]=u[k],[c,d]=v[k];re+=a*c+b*d;im+=a*d-b*c}return [re,im]}
for(const th of [Math.PI/2,Math.PI/3,Math.PI/4,Math.PI/8,0.0001]){const N=2000;let pr=[1,0];
 for(let k=0;k<N;k++){const [a,b]=inner(ev(th,2*Math.PI*k/N),ev(th,2*Math.PI*(k+1)/N));pr=[pr[0]*a-pr[1]*b,pr[0]*b+pr[1]*a]}
 const g=Math.atan2(pr[1],pr[0]);const pred=Math.PI*(1-Math.cos(th));
 console.log(`theta=${th.toFixed(4)}  Berry phase=${(((g%(2*Math.PI))+2*Math.PI)%(2*Math.PI)).toFixed(5)}  predicted pi(1-cos theta)=${pred.toFixed(5)}`)}
