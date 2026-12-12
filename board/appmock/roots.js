// For every session: its brief (first user message), the root request it came from (matched by the user's words quoted in the brief), and its local_ id.
const fs=require('fs'),P='C:/Users/fresh prince/.claude/projects/C--/';
const D=require('./tl.json'),RAW=require('./raw.json');
const files=fs.readdirSync(P).filter(x=>x.endsWith('.jsonl'));
const lines=id=>{const f=files.find(x=>x.startsWith(id));if(!f)return[];return fs.readFileSync(P+f,'utf8').split('\n').filter(Boolean).map(l=>{try{return JSON.parse(l)}catch{return null}}).filter(Boolean);};
const norm=s=>s.toLowerCase().normalize('NFD').replace(/[\u0300-\u036f]/g,'').replace(/[^a-z0-9]+/g,' ').trim();
const loc={...RAW.loc2cc};const briefs={};const disp={};
for(const s of D.tl){let first=null;const pend={};disp[s.id]=[];for(const e of lines(s.id)){const m=e.message;if(!m)continue;const c=m.content;
 if(e.type==='assistant'&&Array.isArray(c))for(const x of c)if(x.type==='tool_use'&&/start_session$/.test(x.name)&&x.input&&x.input.title)pend[x.id]={title:x.input.title,t:+new Date(e.timestamp)};
 if(Array.isArray(c))for(const x of c)if(x.type==='tool_result'&&pend[x.tool_use_id]){const tx=typeof x.content==='string'?x.content:JSON.stringify(x.content||'');const mm=tx.match(/local_([0-9a-f-]{36})/);if(mm)disp[s.id].push({...pend[x.tool_use_id],loc:mm[1]});}
 const raw=typeof c==='string'?c:(Array.isArray(c)?c.filter(x=>x.type==='text').map(x=>x.text).join(' '):(Array.isArray(c)?'':''));
 if(e.type==='user'&&raw){for(const mm of raw.matchAll(/\(local_([0-9a-f-]{36})\)[^]*?Claude Code session is ([0-9a-f-]{36})/g))loc[mm[1]]=mm[2];if(first==null&&!e.isMeta)first=raw;}
 if(Array.isArray(c))for(const x of c)if(x.type==='tool_result'){const tx=typeof x.content==='string'?x.content:JSON.stringify(x.content||'');for(const mm of tx.matchAll(/local_([0-9a-f-]{36})[^]{0,400}?session(?: id)?[ :"]+([0-9a-f-]{36})/g))loc[mm[1]]=loc[mm[1]]||mm[2];}}
 briefs[s.id]=first||'';}
const cc2loc={};for(const [l,c] of Object.entries(loc))cc2loc[c]=l;
for(const s of D.tl){if(cc2loc[s.id]||!s.parent||!disp[s.parent])continue;const d=disp[s.parent].filter(x=>x.title===s.title&&x.t<=s.first+60e3).pop();if(d)cc2loc[s.id]=d.loc;}
const R=RAW.reqs.map((r,i)=>({i,t:r.t,n:norm(r.text)}));
function match(brief,before){const b=norm(brief);let best=null;
 for(const r of R){if(r.t>before+60e3||r.n.length<8)continue;const w=r.n.split(' ');let hit=0;
  // longest run of the request's words found verbatim in the brief
  for(let L=Math.min(w.length,40);L>=3&&!hit;L--)for(let k=0;k+L<=w.length;k++){const ch=w.slice(k,k+L).join(' ');if(ch.length>=18&&b.includes(ch)){hit=ch.length;break;}}
  if(!hit&&r.n.length<18&&w.length>=2&&b.includes('"'+r.n)){hit=r.n.length;}
  if(hit&&(!best||hit>best.hit||(hit===best.hit&&r.t>best.t)))best={i:r.i,t:r.t,hit};}
 return best;}
const out={};
for(const s of D.tl){if(s.orch)continue;const m=match(briefs[s.id],s.first);out[s.id]={root:m?m.i:null,hit:m?m.hit:0,loc:cc2loc[s.id]||null};}
fs.writeFileSync('roots.json',JSON.stringify({out,cc2loc},null,1));
const hm=t=>new Date(t+7200e3).toISOString().slice(11,16);
let n=0;for(const s of D.tl.filter(s=>!s.orch).sort((a,b)=>a.first-b.first)){const o=out[s.id];if(o.root!=null)n++;console.log(hm(s.first),s.title.slice(0,34).padEnd(34),o.root!=null?hm(RAW.reqs[o.root].t)+' '+o.hit+' '+RAW.reqs[o.root].text.slice(0,40):'--', 'given',s.given?hm(s.given):'', o.loc?'L':'');}
console.log(n,'matched of',D.tl.filter(s=>!s.orch).length);
