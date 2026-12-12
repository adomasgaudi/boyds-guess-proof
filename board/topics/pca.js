try { require(require('path').join(__dirname, '../ds/hook.js')); } catch (e) { console.warn('design-system hook not loaded: ' + e.message); } // LiMA + Marks & Channels pass on every .dc.html written (board/DESIGN-SYSTEM-MAP.md)
// TF-IDF vectors of each Record row's full text, PCA by Jacobi eigen-decomposition of the
// N x N Gram matrix, a permutation baseline, and spherical k-means (k=5) as a data-driven check.
// Usage: node pca.js texts.json out-pca.json
const fs=require('fs');const [IN,OUT]=process.argv.slice(2);const MINDF=+(process.env.MINDF||2),MAXW=+(process.env.MAXW||1e9);const R=JSON.parse(fs.readFileSync(IN,'utf8'));
const STOP=new Set(`the a an and or of to in on for with is are be was were it this that these those as at by from not no do does did done you your i we our they their them he she his her its can could should would will may might must so if then than also just only about into out up down over more most less very too all any each every some such what which who whom whose when where how why there here have has had having been being one two three new use using used make made get see like want need via per both own same other others another first last next now still yet etc e.g i.e don't dont it's i'd im let's ok yes nah please file files md read write keep say says said says user user's agent agents task tasks report brief session sessions work working project words line lines plain english`.split(/\s+/));
const tok=s=>(s.toLowerCase().normalize('NFD').replace(/[̀-ͯ]/g,'').match(/[a-z][a-z0-9-]{2,}/g)||[]).map(w=>w.replace(/-+$/,'')).filter(w=>!STOP.has(w)&&w.length>2).map(w=>w.length>4?w.replace(/(ies)$/,'y').replace(/([^s])s$/,'$1'):w);
const docs=R.map(r=>{const t=tok(r.text+' '+r.text).concat(tok(r.full||'').slice(0,MAXW));const c={};t.forEach(w=>c[w]=(c[w]||0)+1);return c;});
const N=docs.length;const df={};docs.forEach(c=>Object.keys(c).forEach(w=>df[w]=(df[w]||0)+1));
const V=Object.keys(df).filter(w=>df[w]>=MINDF&&df[w]<=0.5*N).sort();const vi={};V.forEach((w,j)=>vi[w]=j);
let X=docs.map(c=>{const v=new Float64Array(V.length);for(const w in c)if(w in vi)v[vi[w]]=(1+Math.log(c[w]))*Math.log(N/df[w]);const n=Math.hypot(...v)||1;return v.map(x=>x/n);});
const center=X=>{const m=new Float64Array(X[0].length);X.forEach(v=>v.forEach((x,j)=>m[j]+=x/X.length));return X.map(v=>v.map((x,j)=>x-m[j]));};
function jacobi(A){const n=A.length;A=A.map(r=>r.slice());const E=A.map((_,i)=>A.map((_,j)=>i===j?1:0));
 for(let sweep=0;sweep<100;sweep++){let off=0;for(let p=0;p<n;p++)for(let q=p+1;q<n;q++)off+=A[p][q]**2;if(off<1e-20)break;
  for(let p=0;p<n;p++)for(let q=p+1;q<n;q++){if(Math.abs(A[p][q])<1e-14)continue;const th=(A[q][q]-A[p][p])/(2*A[p][q]);const t=Math.sign(th||1)/(Math.abs(th)+Math.sqrt(th*th+1));const c=1/Math.sqrt(t*t+1),s=t*c;
   for(let k=0;k<n;k++){const akp=A[k][p],akq=A[k][q];A[k][p]=c*akp-s*akq;A[k][q]=s*akp+c*akq;}
   for(let k=0;k<n;k++){const apk=A[p][k],aqk=A[q][k];A[p][k]=c*apk-s*aqk;A[q][k]=s*apk+c*aqk;}
   for(let k=0;k<n;k++){const ekp=E[k][p],ekq=E[k][q];E[k][p]=c*ekp-s*ekq;E[k][q]=s*ekp+c*ekq;}}}
 const ev=A.map((r,i)=>r[i]);const idx=ev.map((_,i)=>i).sort((a,b)=>ev[b]-ev[a]);return{vals:idx.map(i=>ev[i]),vecs:idx.map(i=>E.map(r=>r[i]))};}
const gram=Xc=>Xc.map(a=>Xc.map(b=>{let s=0;for(let j=0;j<a.length;j++)s+=a[j]*b[j];return s;}));
const Xc=center(X);const {vals,vecs}=jacobi(gram(Xc));const tot=vals.reduce((a,b)=>a+Math.max(b,0),0);
const share=vals.map(v=>v/tot);
const ORI=[['frame'],['voice'],['slide']];[0,1,2].forEach(k=>{const w=ORI[k][0];if(!(w in vi))return;let l=0;Xc.forEach((v,i)=>l+=v[vi[w]]*vecs[k][i]);if(l<0)vecs[k]=vecs[k].map(x=>-x);});
const scores=[0,1,2].map(k=>vecs[k].map(u=>u*Math.sqrt(vals[k])));
// fix sign so that axis is readable: make largest-|loading| word positive? keep: sign so that mean of 'D'... leave, orient later
const load=[0,1,2].map(k=>{const l=new Float64Array(V.length);Xc.forEach((v,i)=>v.forEach((x,j)=>l[j]+=x*vecs[k][i]/Math.sqrt(vals[k])));return l;});
const top=(l,sgn)=>V.map((w,j)=>[w,l[j]*sgn]).sort((a,b)=>b[1]-a[1]).slice(0,12).map(x=>x[0]+' '+x[1].toFixed(3));
// permutation baseline: shuffle each word column across rows independently, 30 times
let rng=12345;const rnd=()=>(rng=(rng*1103515245+12345)%2147483648)/2147483648;
const perm=[];for(let t=0;t<30;t++){const P=X.map(v=>Float64Array.from(v));for(let j=0;j<V.length;j++){for(let i=N-1;i>0;i--){const k=Math.floor(rnd()*(i+1));const tmp=P[i][j];P[i][j]=P[k][j];P[k][j]=tmp;}}
 const r=jacobi(gram(center(P)));const T=r.vals.reduce((a,b)=>a+Math.max(b,0),0);perm.push([r.vals[0]/T,r.vals[1]/T]);}
const pm=k=>perm.map(p=>p[k]);const mean=a=>a.reduce((x,y)=>x+y,0)/a.length;const mx=a=>Math.max(...a);
// spherical k-means on the normalized TF-IDF vectors, k=5, 200 restarts, keep best
function kmeans(k){let best=null;for(let rs=0;rs<200;rs++){let C=[];const used=new Set();while(C.length<k){const i=Math.floor(rnd()*N);if(!used.has(i)){used.add(i);C.push(Float64Array.from(X[i]));}}
 let a=new Array(N).fill(-1);for(let it=0;it<50;it++){let ch=0;X.forEach((v,i)=>{let bi=0,bs=-9;C.forEach((c,ci)=>{let s=0;for(let j=0;j<v.length;j++)s+=v[j]*c[j];if(s>bs){bs=s;bi=ci;}});if(a[i]!==bi){a[i]=bi;ch++;}});
  C=C.map((_,ci)=>{const m=new Float64Array(V.length);X.forEach((v,i)=>{if(a[i]===ci)v.forEach((x,j)=>m[j]+=x);});const n=Math.hypot(...m)||1;return m.map(x=>x/n);});if(!ch)break;}
 let obj=0;X.forEach((v,i)=>{let s=0;for(let j=0;j<v.length;j++)s+=v[j]*C[a[i]][j];obj+=s;});if(!best||obj>best.obj)best={obj,a:a.slice(),C};}return best;}
const km=kmeans(5);
const allLoad=k=>Object.fromEntries(V.map((w,j)=>[w,+load[k][j].toFixed(4)]));
const res={allLoad:[allLoad(0),allLoad(1)],perms:perm,N,vocab:V.length,share:share.slice(0,10),perm:{pc1_mean:mean(pm(0)),pc1_max:mx(pm(0)),pc2_mean:mean(pm(1)),pc2_max:mx(pm(1))},
 pc1_pos:top(load[0],1),pc1_neg:top(load[0],-1),pc2_pos:top(load[1],1),pc2_neg:top(load[1],-1),pc3_pos:top(load[2],1),pc3_neg:top(load[2],-1),
 rows:R.map((r,i)=>({id:r.id,x:scores[0][i],y:scores[1][i],z:scores[2][i],km:km.a[i]})),
 km_top:km.C.map(c=>V.map((w,j)=>[w,c[j]]).sort((a,b)=>b[1]-a[1]).slice(0,10).map(x=>x[0]))};
fs.writeFileSync(OUT,JSON.stringify(res,null,1));
console.log('N',N,'vocab',V.length,'shares',res.share.slice(0,6).map(x=>(100*x).toFixed(1)).join(' '));
console.log('perm baseline PC1 mean/max',(100*res.perm.pc1_mean).toFixed(1),(100*res.perm.pc1_max).toFixed(1),'PC2',(100*res.perm.pc2_mean).toFixed(1),(100*res.perm.pc2_max).toFixed(1));
['pc1_pos','pc1_neg','pc2_pos','pc2_neg','pc3_pos','pc3_neg'].forEach(k=>console.log(k,res[k].join(', ')));
res.km_top.forEach((t,c)=>console.log('K'+c,R.filter((_,i)=>km.a[i]===c).length,t.join(' '),'\n   ',R.filter((_,i)=>km.a[i]===c).map(r=>r.id.slice(0,28)).join(' | ')));
