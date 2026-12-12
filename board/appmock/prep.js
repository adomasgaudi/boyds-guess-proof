// Builds data.json for the app mockup frames from tl.json (derive.js --tl), raw.json (extract.js), roots.json (roots.js).
const fs=require('fs');const D=require('./tl.json'),RAW=require('./raw.json'),RT=require('./roots.json');
const DAY0=Date.parse('2026-12-07T22:00:00Z'),M=t=>+((t-DAY0)/60e3).toFixed(2),HM=t=>new Date(t+7200e3).toISOString().slice(11,16);
const EXEC='bdff118c-4a51-4ac6-b917-eae72b257af8';
// ---- labels: REQUEST-LABELS.json (to 19:12), live/request-labels-extra.json (to 21:47), then by hand (this file)
const L1=require('../REQUEST-LABELS.json').requests,L2=require('../live/request-labels-extra.json');
const HAND={'19:48':'Findings - Top three','19:50':'Findings - Which are ours?','19:52':'Findings - Label what is new','20:01':'Setup - Stop all hooks','20:28':'Replies - Under 30 words',
 '22:21':'Fix - Why not fixed?','22:43':'Board - Update all boards','22:47':'Replies - Less text, a widget','22:57':'Deck - Gödel misreading','23:01':'Fix - Still not fixed',
 '23:15':'Deck - Many-valued truth','23:18':'Agents - One per task','23:19':'Handoff - New rules','23:28':'App - Mockups on board','23:29':'Post - Orchestration video','16:27':'Research - Alpöge and news','16:32':'Strategy - Ideas to reality','23:31':'Board - Hierarchy planner','23:32':['Board - Topic line race','Board - Detail mockup'],'23:33':'Board - Goal-first version','23:35':'Board - PCA prompt report','23:38':'Video - YouTube clips proof'};const used={};
const labelAt=t=>{const hm=HM(t),m=Math.floor(M(t));const a=L1.find(x=>x.askMin===m);if(a)return a.label;if(L2['Orchestrator - Godel|'+hm])return L2['Orchestrator - Godel|'+hm];if(HAND[hm]){if(Array.isArray(HAND[hm])){used[hm]=(used[hm]||0)+1;return HAND[hm][Math.min(used[hm],HAND[hm].length)-1];}return HAND[hm];}
 const b=L1.filter(x=>x.askMin<=m&&x.askMin>=m-2).pop();return b?b.label:'';};
// ---- five topic segments (board/RECORD-TOPICS.md), from the label's first word
const TOP={godel:['Setup','Research','Plan','Lean','Models','Briefs'],hunt:['Findings','Dimitrov','Proof','Audit','Strategy','Prior'],board:['Board','App','Notes','Race','Fix','Live'],show:['Deck','Decks','Post','Voice','Video','Paper','Docs'],team:['Agents','Cost','Session','Sessions','Replies','Handoff']};
const topicOf=lab=>{const w=lab.split(' - ')[0];for(const k in TOP)if(TOP[k].includes(w))return k;return null;};
const reqs=RAW.reqs.map((r,i)=>{const label=labelAt(r.t);let text=r.text.replace(/^Spoken on a voice call, by a caller who may not know of the latest messages above:\s*/,'(voice call) ');
 return {i,m:M(r.t),hm:HM(r.t),label,cat:topicOf(label),text:(r.imgs?'[screenshot] ':'')+(text.length>320?text.slice(0,317)+'…':text),full:r.text};});
const bad=reqs.filter(r=>!r.label||!r.cat);if(bad.length){console.error('unlabelled/uncategorised:',bad.map(r=>r.hm+' '+r.label+' | '+r.text.slice(0,50)));}
// ---- sessions
const byId=Object.fromEntries(D.tl.map(s=>[s.id,s]));
const isFork=s=>s.orch&&s.id!==EXEC&&!s.parent;           // "Godel chat", "Godel v2.2": user forks of the executive
const role=s=>s.id===EXEC?'exec':isFork(s)?'fork':s.orch?'sub':(byId[s.parent]&&!byId[s.parent].orch)?'junior':'senior';
const KIND={Orchestrator:'orch',Board:'board',Live:'board',Deck:'show',Decks:'show',Post:'show','Post Draft 3':'show',Paper:'show',Video:'show',Voice:'show',Docs:'show',Lean:'lean',
 Proof:'math',Dimitrov:'math',Dubinin:'math',Referee:'math',Research:'look',Prior:'look',Scout:'look',Strategy:'look','Rethink 2':'look',Findings:'look'};
const kindOf=t=>{const [a,b='']=t.split(' - ');if(a==='Godel'){if(/Board/.test(b))return'board';if(/Deck|Post|Write|Video|Docs/.test(b))return'show';if(/Lean/.test(b))return'lean';if(/Lit|Prior|Scout|Insight|Review|Citation|Rethink|Explorer|Audit|Findings|Handoff|Strategy|Ledger/.test(b))return'look';return'math';}return KIND[a]||'look';};
// root request: quoted user words (>=30 chars) for agents started by a sub-orchestrator; the request the executive was answering when it started an agent itself; juniors inherit
const OVR={'Lean - Assemble Doubled Constant':'20:26','Board - Orchestration Rules@23':'23:18'};
const reqAtMin=(t)=>{const tol=t%60e3===0?0.99:0.01;let best=null;for(const r of reqs)if(r.m<=M(t)+tol)best=r;return best;};
const rootOf=(s,d=0)=>{if(d>9)return{r:null,approx:true};const p=byId[s.parent];
 const key=OVR[s.title+'@'+HM(s.first).slice(0,2)]||OVR[s.title];if(key){const r=reqs.find(q=>q.hm===key);if(r)return{r,approx:false,how:'hand'};}
 if(p&&!p.orch)return rootOf(p,d+1);
 const q=RT.out[s.id];if(p&&p.id!==EXEC&&q&&q.root!=null&&q.hit>=30)return{r:reqs[q.root],approx:false,how:'quote'};
 if(p&&p.id===EXEC&&s.given)return{r:reqAtMin(s.given),approx:false,how:'exec'};
 return{r:s.given?reqAtMin(s.given):null,approx:true,how:'relay'};};
const LOCH={'bdff118c-4a51-4ac6-b917-eae72b257af8':'49a7996f-3e88-4fee-8d9e-4507e3e0c4c1','891b7686-3b80-4b1b-ae2c-300f1559f118':'891b7686-3b80-4b1b-ae2c-300f1559f118','89c5a5de-1998-44f9-a707-5aa33f398530':'89c5a5de-1998-44f9-a707-5aa33f398530'};
const ss=D.tl.filter(s=>s.first).sort((a,b)=>a.first-b.first);const idx=new Map(ss.map((s,i)=>[s.id,i]));
const out=ss.map(s=>{const ro=role(s);let root=null,approx=false,how='';if(!s.orch){const x=rootOf(s);root=x.r?x.r.i:null;approx=x.approx;how=x.how;}
 return {id:s.id.slice(0,8),n:s.title,role:ro,kind:s.orch?'orch':kindOf(s.title),p:s.parent&&idx.has(s.parent)?idx.get(s.parent):-1,root,approx,how,handed:s.given?M(s.given):null,
  s:M(s.first),e:M(s.last),h:s.hist.map(([t,v])=>[M(t),v==='working'?'w':v==='asking'?'a':'i']),g:(s.gaps||[]).map(([a,b])=>[M(a),M(b)]),loc:(RT.out[s.id]||{}).loc||RT.cc2loc[s.id]||LOCH[s.id]||null,dl:s.label||'',fk:RAW.forks&&RAW.forks[s.id]?M(RAW.forks[s.id]):undefined};});
for(const r of reqs){r.agents=out.map((s,i)=>s.root===r.i&&(out[s.p]||{}).role!=='senior'?i:-1).filter(i=>i>=0);}
fs.writeFileSync('data.json',JSON.stringify({built:HM(Date.now()),day0:DAY0,now:M(D.at),reqs:reqs.filter(r=>r.m<=M(D.at)).map(({full,...r})=>r),ss:out}));
fs.writeFileSync('pca-in.json',JSON.stringify(reqs.map(r=>({id:r.hm+'-'+r.i,text:r.label.split(' - ')[1]||r.label,full:r.full}))));
console.log('reqs',reqs.length,'no-agent',reqs.filter(r=>!r.agents.length).length,'sessions',out.length,'roles',JSON.stringify(out.reduce((a,s)=>(a[s.role]=(a[s.role]||0)+1,a),{})),'approx',out.filter(s=>s.approx).length,'noroot',out.filter(s=>!s.root&&s.root!==0&&s.role!=='exec'&&s.role!=='fork'&&s.role!=='sub').map(s=>s.n));
// PCA coordinates of each request (pca.js on the requests' own words), if pca-out.json exists
if(fs.existsSync('pca-out.json')){const P=require('./pca-out.json');const d=JSON.parse(fs.readFileSync('data.json','utf8'));
 const mx=Math.max(...P.rows.map(r=>Math.abs(r.x))),my=Math.max(...P.rows.map(r=>Math.abs(r.y)));
 d.reqs.forEach((r,i)=>{const q=P.rows[i];r.x=+(q.x/mx).toFixed(3);r.y=+(q.y/my).toFixed(3);});
 const SW=new Set(['but','thing','ones','old','also','text','pasted']);const top3=a=>a.map(s=>s.split(' ')[0]).filter(w=>!SW.has(w)).slice(0,3);
 d.pca={share:P.share.slice(0,2).map(x=>+(100*x).toFixed(1)),perm:[+(100*P.perm.pc1_mean).toFixed(1),+(100*P.perm.pc2_mean).toFixed(1)],x:[top3(P.pc1_neg),top3(P.pc1_pos)],y:[top3(P.pc2_neg),top3(P.pc2_pos)]};
 fs.writeFileSync('data.json',JSON.stringify(d));}
