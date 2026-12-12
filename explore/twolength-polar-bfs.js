// Which assignments of n long (a) and n short (b) spikes to the 2n directions of a regular 2n-gon are
// reachable from the alternating assignment by polarizations w.r.t. lines through 0 that are symmetry
// axes of the 2n-gon? Such a polarization pairs direction j with its mirror j*; for each pair the side H
// gets the longer spike. Polarization does not increase capacity, so every reachable assignment
// satisfies the two-length bound. node explore/twolength-polar-bfs.js
for(let n=2;n<=7;n++){const N=2*n;
 const key=s=>s.join('');const start=[...Array(N)].map((_,i)=>i%2?'b':'a');
 // axes: reflection j -> (m - j) mod N for m = 0..N-1 ; H = one side. Side test: direction j is in H if
 // the signed angle from the axis is positive. axis angle = m*pi/N; direction angle = 2pi j/N.
 const ops=[];for(let m=0;m<N;m++)for(const s of [1,-1])ops.push([m,s]);
 const apply=(st,[m,s])=>{const r=st.slice();for(let j=0;j<N;j++){const jm=((m-j)%N+N)%N;if(jm<=j)continue;
   // which of j, jm is on side s? signed sin(theta - axis)
   const side=x=>Math.sign(Math.sin(2*Math.PI*x/N-m*Math.PI/N));const sj=side(j);
   if(sj===0)continue;const [inH,inC]=sj===s?[j,jm]:[jm,j];
   if(st[inH]==='b'&&st[inC]==='a'){r[inH]='a';r[inC]='b'}}return r};
 const seen=new Set([key(start)]);const q=[start];while(q.length){const st=q.shift();for(const o of ops){const t=apply(st,o);const k=key(t);if(!seen.has(k)){seen.add(k);q.push(t)}}}
 // total arrangements up to nothing: C(2n,n)
 let C=1;for(let i=1;i<=n;i++)C=C*(n+i)/i;
 console.log(`n=${n}: reachable ${seen.size} of ${Math.round(C)} assignments`+(seen.size<C?'  missing e.g. '+[...(function*(){for(let m=0;m<1<<N;m++){let c=0;for(let j=0;j<N;j++)if(m>>j&1)c++;if(c!==n)continue;const s=[...Array(N)].map((_,j)=>m>>j&1?'a':'b');if(!seen.has(key(s))){yield key(s)}}})()].slice(0,3).join(' '):''))}
