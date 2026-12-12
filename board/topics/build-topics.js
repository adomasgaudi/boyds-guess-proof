try { require(require('path').join(__dirname, '../ds/hook.js')); } catch (e) { console.warn('design-system hook not loaded: ' + e.message); } // LiMA + Marks & Channels pass on every .dc.html written (board/DESIGN-SYSTEM-MAP.md)
// Joins texts.json + pca-raw.json + categories.js into ../record-topics.json and prints checks.
const fs=require('fs');const {CATS,catOf}=require('./categories.js');
const T=JSON.parse(fs.readFileSync('texts.json','utf8')),P=JSON.parse(fs.readFileSync('pca-raw.json','utf8'));
const rows=T.map((t,i)=>{const p=P.rows[i];if(p.id!==t.id)throw Error('id mismatch '+t.id);const c=catOf(t.id);if(!c)throw Error('no category: '+t.id);
 return {id:t.id,kind:t.K,time:t.time,text:t.text,category:c,pc1:+p.x.toFixed(4),pc2:+p.y.toFixed(4),textSources:t.sources};});
const cnt=k=>rows.filter(r=>r.category===k).length;
// how well do the two axes alone separate the hand categories? leave-one-out nearest centroid in the PC1-PC2 plane
const loo=(f)=>{let ok=0;rows.forEach((r,i)=>{const cen={};CATS.forEach(c=>{const m=rows.filter((q,j)=>j!==i&&q.category===c.key);cen[c.key]=f(m);});let b=null,bd=1e9;for(const k in cen){const d=cen[k](r);if(d<bd){bd=d;b=k;}}if(b===r.category)ok++;});return ok/rows.length;};
const acc2=loo(m=>{const x=m.reduce((a,q)=>a+q.pc1,0)/m.length,y=m.reduce((a,q)=>a+q.pc2,0)/m.length;return r=>(r.pc1-x)**2+(r.pc2-y)**2;});
const base=Math.max(...CATS.map(c=>cnt(c.key)))/rows.length;
// agreement with k-means clusters (best one-to-one matching, brute force over 5! permutations)
const km=P.rows.map(r=>r.km);const keys=CATS.map(c=>c.key);let bestM=0;
const perms=a=>a.length<2?[a]:a.flatMap((x,i)=>perms(a.filter((_,j)=>j!==i)).map(p=>[x,...p]));
for(const p of perms([0,1,2,3,4])){let m=0;rows.forEach((r,i)=>{if(p[keys.indexOf(r.category)]===km[i])m++;});bestM=Math.max(bestM,m);}
const sh=P.share;
const out={about:"Topic map of the Record's rows: five hand-assigned categories and the rows' coordinates on the first two principal components of their text. See board/RECORD-TOPICS.md.",
 built:process.argv[2]||"",rowCount:rows.length,
 idRule:"K-HHMM-slug: K = Q (you asked), D (you decided) or A (agent task); HHMM = the row's Vilnius time as the Record shows it (no colon); slug = the row text before ' — ', lower case, non-letters to '-', first 40 characters. Agents read from board/STATUS.md all carry 1820.",
 categories:CATS.map(c=>({...c,count:cnt(c.key)})),
 pca:{method:"TF-IDF over each row's own text (counted twice) plus its full source text (your message(s) for Q/D rows, the agent's brief for A rows); words in at least 3 and at most half of the rows; sublinear tf; rows L2-normalised, centred; eigen-decomposition of the 96x96 Gram matrix (Jacobi), in Node.",
  vocabulary:P.vocab,pc1Share:+sh[0].toFixed(4),pc2Share:+sh[1].toFixed(4),
  shuffledBaseline:{pc1Mean:+P.perm.pc1_mean.toFixed(4),pc1Max:+P.perm.pc1_max.toFixed(4),pc2Mean:+P.perm.pc2_mean.toFixed(4),pc2Max:+P.perm.pc2_max.toFixed(4),runs:30},
  pc1:{meaning:"board and frame layout (+) versus mathematics (−)",plus:P.pc1_pos.slice(0,8).map(s=>s.split(' ')[0]),minus:P.pc1_neg.slice(0,8).map(s=>s.split(' ')[0])},
  pc2:{meaning:"voice, decks, the post and the goal of being noticed (+) versus internal records: maths notes, findings, frames (−)",plus:P.pc2_pos.slice(0,8).map(s=>s.split(' ')[0]),minus:P.pc2_neg.slice(0,8).map(s=>s.split(' ')[0])},
  leaveOneOutNearestCentroidOnTwoAxes:+acc2.toFixed(3),largestCategoryShare:+base.toFixed(3),kmeansAgreement:bestM/rows.length},
 rows};
fs.writeFileSync('../record-topics.json',JSON.stringify(out,null,1));
console.log(CATS.map(c=>c.name+' '+cnt(c.key)).join(' · '));
console.log('PC1',(100*sh[0]).toFixed(1),'PC2',(100*sh[1]).toFixed(1),'LOO 2D acc',acc2.toFixed(2),'base',base.toFixed(2),'kmeans agree',bestM,'/',rows.length);
CATS.forEach(c=>{const m=rows.filter(r=>r.category===c.key);console.log(c.key,'mean',(m.reduce((a,r)=>a+r.pc1,0)/m.length).toFixed(3),(m.reduce((a,r)=>a+r.pc2,0)/m.length).toFixed(3));});
