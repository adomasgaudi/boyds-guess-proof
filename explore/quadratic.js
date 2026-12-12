// Direction B: probabilistic / product semantics with independent copies.
// sigma_p == NOT( coin_p AND T(sigma) AND T(sigma) ):   x -> 1 - p x^2   (copies of T(sigma) treated as independent)
// conjugacy z = -p x gives z -> z^2 + c with c = -p.
const f=(p,x)=>1-p*x*x;
function attractorPeriod(p){let x=0.3;for(let i=0;i<20000;i++)x=f(p,x);const x0=x;for(let k=1;k<=64;k++){x=f(p,x);if(Math.abs(x-x0)<1e-9)return [k,x0]}return ['chaos/long',x0]}
console.log('p      period  sample-point   fixed point x*  f\'(x*)');
for(const p of [0.5,0.7,0.74,0.75,0.76,0.9,1.0,1.2,1.3,1.38,1.40,1.42,1.6,2.0]){const [k,x0]=attractorPeriod(p);const xs=(-1+Math.sqrt(1+4*p))/(2*p);console.log(p.toFixed(2).padEnd(7),String(k).padEnd(11),x0.toFixed(5).padEnd(14),xs.toFixed(5).padEnd(15),(-2*p*xs).toFixed(4))}
// find the period-doubling thresholds by bisection on period
function firstP(per,lo,hi){for(let i=0;i<60;i++){const m=(lo+hi)/2;const [k]=attractorPeriod(m);(typeof k==='number'&&k<per)?lo=m:hi=m}return lo}
console.log('period 1->2 at p =',firstP(2,0.5,1).toFixed(6),'(predicted 0.75)');
console.log('period 2->4 at p =',firstP(4,1,1.3).toFixed(6),'(predicted 1.25)');
// Boolean liar p=1: is {0,1} a superattracting 2-cycle?  derivative of f∘f at 0 = f'(1)*f'(0) = (-2)*0
console.log('p=1 orbit from 0:',[0,1,2,3].map(n=>{let x=0;for(let i=0;i<n;i++)x=f(1,x);return x}).join(' -> '),'; (f∘f)\'(0) =',(-2*1)*(-2*0));
// truth-teller tau == T(tau) AND T(tau): x -> x^2 on C: escape test, Julia set = unit circle
let inside=0,outside=0,stay=0;for(let i=0;i<20000;i++){const r=0.5+Math.random(),t=2*Math.PI*Math.random();let re=r*Math.cos(t),im=r*Math.sin(t);let k=0;for(;k<60;k++){[re,im]=[re*re-im*im,2*re*im];if(re*re+im*im>1e6||re*re+im*im<1e-12)break}const m=re*re+im*im;m<1e-12?inside++:m>1e6?outside++:stay++}
console.log('z->z^2, random |z| in [0.5,1.5]: ->0 (false):',inside,' ->inf:',outside,' bounded & non-trivial:',stay);
// rotation liar on the closed disk: z = -z has the unique solution z = 0 (centre), absent from the circle.
