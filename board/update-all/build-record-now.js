try { require(require('path').join(__dirname, '../ds/hook.js')); } catch (e) { console.warn('design-system hook not loaded: ' + e.message); } // LiMA + Marks & Channels pass on every .dc.html written (board/DESIGN-SYSTEM-MAP.md)
const fs=require("fs");const OUT=process.argv[2];const now=process.argv[3];const statusTime=process.argv[4];const H=+(process.argv[5]||2000);
const A=require("../gen2/agents.js");
const P="#page-now",BOARD="https://claude.ai/artifact/4Cuw8QSFQ5ZkRrg4c92j2b";
const L={plan:["Plan deck","https://claude.ai/artifact/MFEsuC9LidXtp5AJcVe9pH"],res:["Results deck","https://claude.ai/artifact/KhLuZir7p8e9FVxVk8Kj6j"],mand:["Mandelbrot deck","https://claude.ai/artifact/4HGVJrApRp8up4vDSGpw6K"],paper:["Paper page",BOARD+"#page-paper"],post:["Post page",BOARD+"#page-post"],p1:["Board page 1",BOARD+"#page-now"],p2:["Research page",BOARD+"#page-research"]};
const f=p=>[p,null];
// STATUS.md parser: accepts tables (any column order, by header) or "- Name: text" bullets in every section
const STATUS_TXT=fs.readFileSync(__dirname+"/STATUS-NOW.md","utf8");
function stSection(re){const L=STATUS_TXT.split(/\r?\n/);const i=L.findIndex(l=>/^## /.test(l)&&re.test(l));if(i<0)return[];const out=[];let hdr=null;
 for(let j=i+1;j<L.length&&!/^## /.test(L[j]);j++){const l=L[j];
  if(l.startsWith("|")){const c=l.split("|").map(x=>x.trim()).slice(1,-1);if(c.every(x=>/^-*$/.test(x)))continue;if(!hdr){hdr=c.map(x=>x.toLowerCase());continue;}
   const g=k=>{const ix=hdr.findIndex(h=>k.test(h));return ix<0?"":c[ix]||"";};
   const task=g(/task|working on|waiting|why|what/);const resCol=g(/result/);const m=(resCol+" "+task).match(/\x60([^\x60]+)\x60/);
   out.push({name:c[0],model:g(/model/),task:task.replace(/\s*→\s*\x60[^\x60]+\x60/,""),res:resCol||(m?"\x60"+m[1]+"\x60":"")});}
  else if(/^\s*[-*] /.test(l)){const t=l.replace(/^\s*[-*] /,"");const k=t.indexOf(": ");const m=t.match(/\x60([^\x60]+)\x60/);
   out.push(k>0&&k<60?{name:t.slice(0,k),model:"",task:t.slice(k+2),res:m?"\x60"+m[1]+"\x60":""}:{name:t,model:"",task:"",res:""});}}
 return out;}
const ST={work:stSection(/working now/i),wait:stSection(/waiting/i),notw:stSection(/not being worked/i),fin:stSection(/finished/i)};

// [time, kind(ask|decide), text, status(done|partly|open|you|running|closed|cant), result]
const R=[
["15:32","ask","Orchestrator mode, in English","done",L.p1],
["15:41","ask","Plan the research proposal","done",f("PLAN.md")],
["15:47","decide","Accept D1–D4, start P0; never ask twice","done",f("PLAN.md §5")],
["15:56","ask","Progress board canvas","done",L.p1],
["15:56","ask","20,000-mile strategy","partly",f("STRATEGY.md (stale goal line)")],
["15:57","decide","Run the Lean install","done",f("lean/README.md")],
["16:00","ask","Show which agents use Fable","done",["model tags in this record",null]],
["16:04","ask","Board design rules (Marks & Channels)","partly",L.p1],
["16:04","decide","Keep this board separate from Workspace","done",L.p1],
["16:05","ask","More visual; what each agent does","partly",["time bars in this record",null]],
["16:06","ask","No cut-off, no horizontal scroll","done",L.p1],
["16:06","decide","Sonnet only for dumb, repetitive tasks","partly",["one judgement task ran on Sonnet",null]],
["16:10","ask","Mind-map layout","done",L.p1],
["16:10","ask","Frames scroll (replaced by: never scroll, 18:15)","closed",L.p1],
["16:11","ask","Handoff; archive agents; sort insights","partly",f("HANDOFF.md · Findings frame")],
["16:12","ask","Show how boards connect, phases, gates","done",["Map frame",BOARD+P]],
["16:12","decide","Don't over-specify","cant",["briefs not saved",null]],
["16:13","ask","Which is the main graph? (your mind map)","done",["Map frame",BOARD+P]],
["16:16","decide","Up to 10 agents, ready tasks only","partly",["see live status",null]],
["16:19","ask","Frames like web pages","done",L.p1],
["16:21","ask","Any wins so far?","partly",["Results frame",BOARD+P]],
["16:22","decide","One decision per card, plain words","done",null],
["16:23","ask","Show Lean code and technical progress","done",["Lean frame",BOARD+P]],
["16:23","decide","Stop beat-Gödel; write up; one O-4 try on Fable","done",L.paper],
["16:27","ask","Research report: Alpöge, mathpocalypse, tools","done",L.p2],
["16:28","ask","What do the Lean rows prove?","done",["answered in chat",null]],
["16:32","decide","Explore, don't prove; goals keep moving","done",["Direction frame",BOARD+P]],
["16:39","ask","A result mathematicians would value, for a post","open",["live lead: Dimitrov constant",BOARD+P]],
["16:41","decide","Alpöge-level, not Riemann-level","done",null],
["16:45","decide","Post not news yet: board tab, not posted","done",L.post],
["16:51","decide","Drop Dimitrov as a Lean target (solved)","done",f("dimitrov/STATUS.md")],
["16:53","ask","Post tells where it started","done",L.post],
["16:53","decide","Adopt frontier Lean tooling","partly",["Lean frame",BOARD+P]],
["16:54","ask","Handoff; track tokens for the cost","done",["cost line above",null]],
["16:57","decide","Post 1: liar in the Mandelbrot set","done",L.post],
["16:59","decide","Lean: defs, frozen statements, proofs apart","done",f("lean/GUIDE.md")],
["17:07","decide","Drop Weyl target (hard step public)","done",f("explore/WEYL-FEASIBILITY.md")],
["17:35","decide","Dimitrov constant becomes the lead","done",f("explore/DIMITROV-CONSTANT.md")],
["17:50","ask","Update every board frame","done",L.p1],
["17:53","ask","Natural, non-robotic voiceover","running",L.res],
["17:54","decide","Kokoro or Google natural voices","running",null],
["18:01","ask","Voice still robotic: fix it","running",L.res],
["18:15","ask","Frames never scroll; split long ones","closed",["replaced by the 18:35 height rule",null]],
["18:15","ask","Big links to the presentations","done",["tiles above this group",null]],
["18:25","ask","One record: log, decisions, agents, audit, cost","done",["this frame",null]],
["18:25","ask","Live view: who works on what","done",["top of this frame",null]],
["18:35","ask","Height: page-sized frames show all; long lists scroll in one frame","done",["this frame, Findings",null]],
["18:35","ask","Kept outdated frames: ARCHIVE label, red outline","done",["Agent timeline",null]],
["18:35","ask","Merge frames that show the same thing","done",["Agents running → this frame's live status",null]],
["18:56","ask","Board - Explanations aside: notes frames beside each frame","done",L.p1],
["19:12","ask","Rules - No subagents","done",f("AGENT-ONBOARDING.md")],
["19:17","ask","Board - Goal frame (the only allowed hook)","done",L.p1],
["19:22","decide","Preprints double the constant: our all-α results superseded","done",f("explore/PREPRINTS-CHECK.md")],
["20:00","ask","Findings - What is ours and new","done",f("board/FINDINGS-AUDIT.md")],
["20:20","decide","Installs allowed from official sources","done",f("tooling/INSTALLS.md")],
["21:20","ask","Rules - Three-layer orchestration","done",f("ORCHESTRATION-RULES.md")],
["21:45","ask","Board - Apply the design systems","partly",["fix files wait for the 02:00 publish",null]],
["21:45","ask","Board - Sticky play controls","partly",["built, waits for the 02:00 publish",null]],
["21:55","ask","Post - Video with voiceover, shorter text","done",f("post/POST-DRAFT-5.md")],
["22:35","ask","Rules - Short replies with one widget","done",f("ORCHESTRATION-RULES.md")],
["22:45","ask","Board - Update all boards","running",f("board/UPDATE-ALL-CHECK.md")],
["22:58","ask","Deck - Gödel misread","running",f("deck/GODEL-MISREADING-SOURCE.md")],
["22:30","ask","Video - Mathematics only, no people or tokens","done",f("video/chalk/CHECK.md")],
["23:16","ask","Deck - Many-valued truth, visually","running",f("deck/NONBINARY-TRUTH-SOURCE.md")],
];
const toV=s=>{if(!s)return null;const[h,m]=s.split(":").map(Number);return h*60+m+120;}; // UTC->Vilnius minutes
const hm=v=>String(Math.floor(v/60)%24).padStart(2,"0")+":"+String(Math.round(v%60)).padStart(2,"0");
const nowV=(()=>{const[h,m]=now.split(":").map(Number);return h*60+m;})();
const rows=[];
R.forEach(r=>{const[h,m]=r[0].split(":").map(Number);rows.push({t:h*60+m,kind:r[1],text:r[2],st:r[3],res:r[4],model:"",dur:null,s:null,e:null});});
const WS={A:"Literature map",B:"Lean setup",D:"Lawvere fixed point",F:"Assumption ledger",G:"Adversarial review",H:"Core math"};
const T=s=>{if(!s)return null;const[a,b,c]=s.split(":").map(Number);return a*60+b+(c||0)/60+120;};
for(const a of A.agents){const s=T(a.start),e=T(a.end);const t=s!=null?s:(e!=null?e:nowV);
 const running=a.end==null;const res=a.src&&a.src.length?[a.src[0],null]:(a.name==="Board"||a.name==="Board Refresh"?L.p1:null);
 rows.push({t,kind:"agent",text:a.name+(a.ws?" · WS "+a.ws:"")+(a.note?" — "+a.note:""),st:running?"running":"done",res,model:a.model,s:s,e:running?nowV:e,dur:(s!=null&&(running?nowV:e)!=null)?Math.round((running?nowV:e)-s):null});}
rows.push({t:15*60+48,kind:"agent",text:"WS C circle semantics — replaced by ProductLiar, LehmerParadox",st:"closed",res:f("lean/GodelMonodromy/"),model:"",s:null,e:null,dur:null});
rows.push({t:15*60+48,kind:"agent",text:"WS E Gödel bridge — closed: no escape (CORE Thm 6.1)",st:"closed",res:f("math/CORE.md §6"),model:"",s:null,e:null,dur:null});
// agents from live status not in agents.js
{const S0=fs.readFileSync(__dirname+"/STATUS-NOW.md","utf8");const i=S0.indexOf("## Working now");const blk=S0.slice(i,S0.indexOf("\n## ",i+5));
 const W=ST.work.map(o=>[o.name,o.model,o.task,o.res]);
 const resOf=c=>{const m=(c[3]||"").match(/`([^`]+)`/);if(m)return f(m[1]);if(/page 2/.test(c[3]))return L.p2;if(/paper/.test(c[3]))return L.paper;if(/deck/.test(c[3]))return L.mand;if(/board/.test(c[3]))return L.p1;return f(c[3]||"");};
 const PF=__dirname+"/status-agents.json";const seen=JSON.parse(fs.readFileSync(PF,"utf8"));
 W.forEach(c=>{if(!seen.some(x=>x[0]===c[0]))seen.push([c[0],c[1],c[2],c[3]]);});fs.writeFileSync(PF,JSON.stringify(seen,null,1));
 const fin=ST.fin.map(o=>o.name+" "+o.task).join(" · ");const waitN=ST.wait.map(o=>o.name).join(" · ");const working=new Set(W.map(c=>c[0]));
 seen.filter(x=>!working.has(x[0])).forEach(x=>{const c=[x[0],x[1],x[2],x[3]];const hit=rows.find(r=>r.kind==="agent"&&r.text.split(" — ")[0]===c[0]);if(hit)return;
  rows.push({t:18*60+20,kind:"agent",text:c[0]+" — "+c[2]+" (start time not recorded)",st:fin.includes(c[0].replace(/^Godel - /,""))?"done":waitN.includes(c[0])?"open":"cant",res:resOf(c),model:c[1]||"Opus",s:null,e:null,dur:null,approx:true});});
 W.forEach(c=>{const hit=rows.find(r=>r.kind==="agent"&&(n=>n===c[0]||c[0].endsWith(" - "+n))(r.text.split(" — ")[0].split(" · ")[0]));if(hit){hit.st="running";hit.e=nowV;return;}
  rows.push({t:18*60+20,kind:"agent",text:c[0]+" — "+c[2]+" (start time not recorded)",st:"running",res:resOf(c),model:c[1]||"Opus",s:null,e:null,dur:null,approx:true});});
 rows.forEach(r=>{if(r.text.startsWith("Board Refresh")){r.st="done";r.e=18*60+33;r.dur=Math.round(r.e-r.s);r.text="Board Refresh — merged five frames into this Record, stopped at its context limit 18:33";}});}
// Kokoro: status says working

rows.sort((a,b)=>a.t-b.t);
const TOP=JSON.parse(fs.readFileSync(__dirname+"/../record-topics.json","utf8"));
const CATS=TOP.categories.map(c=>[c.key,c.name,c.color]);
const catOf=r=>{const K=r.kind==="ask"?"Q":r.kind==="decide"?"D":"A";const id=K+"-"+hm(r.t).replace(":","")+"-"+r.text.split(" — ")[0].toLowerCase().replace(/[^a-z0-9]+/g,"-").replace(/^-|-$/g,"").slice(0,40);const m=TOP.rows.find(x=>x.id===id);if(m)return m.category;const n=r.text;if(/^(Dimitrov|Dubinin|Lean|Proof|Referee|Prior|Scout|Preprints|Findings)/.test(n))return "hunt";if(/^(Orchestrator|Rules|Installs)/.test(n))return "team";if(/^(Deck|Video)/.test(n))return "show";if(/^Board/.test(n))return "board";if(/^(Docs|Rethink)/.test(n))return "team";if(/^(Paper|Decks|Post|Mandelbrot Liar Deck|Plan Explainer|Math Record Deck)/.test(n))return "show";return "";};
const PREFIXED=rows.filter(r=>{const K=r.kind==="ask"?"Q":r.kind==="decide"?"D":"A";const id=K+"-"+hm(r.t).replace(":","")+"-"+r.text.split(" — ")[0].toLowerCase().replace(/[^a-z0-9]+/g,"-").replace(/^-|-$/g,"").slice(0,40);return !TOP.rows.some(x=>x.id===id)&&catOf(r);}).length;
const data=rows.map(r=>[r.t,r.kind,r.text,r.st,r.res?r.res[0]:"",r.res&&r.res[1]?r.res[1]:"",r.model,r.s,r.e,r.dur,r.approx?1:0,catOf(r)]);
console.log("uncategorised:",data.filter(d=>!d[11]).map(d=>d[2].slice(0,40)).join(" | "));
// live status
const S=fs.readFileSync(__dirname+"/STATUS-NOW.md","utf8");
function table(h){const i=S.indexOf(h);if(i<0)return[];const lines=S.slice(i).split("\n").slice(1);const out=[];let started=false;for(const l of lines){if(l.startsWith("|")){started=true;const c=l.split("|").map(x=>x.trim()).filter((x,j,arr)=>j>0&&j<arr.length-1);if(/^-+$/.test(c[0])||c[0]==="Agent"||c[0]==="Item")continue;out.push(c);}else if(started)break;}return out;}
const work=ST.work.map(o=>[o.name,o.model,o.task]),wait=ST.wait.map(o=>[o.name,o.task]),notw=ST.notw.map(o=>[o.name,o.task]),finl=ST.fin.map(o=>[o.name,o.task]);
const esc=s=>String(s).replace(/&/g,"&amp;").replace(/</g,"&lt;").replace(/>/g,"&gt;").replace(/`/g,"");
const liveRow=(c,col)=>`<div style="display: grid; grid-template-columns: 12px minmax(0, 1fr); column-gap: 8px; align-items: baseline; padding: 3px 0; border-bottom: 1px solid #ebe9e3"><span style="display: block; width: 10px; height: 10px; ${col}"></span><span style="font-size: 13px; line-height: 18px"><b>${esc(c[0])}</b>${c[1]&&work.includes(c)?` <span style="font-size: 11px; color: #575a63">${esc(c[1])}</span>`:""} · ${esc(work.includes(c)?c[2]:c[1])}</span></div>`;
const live=`<div style="display: flex; flex-direction: column; gap: 10px; border: 3px solid #0072b2; padding: 14px 18px; background: #ffffff">
<div style="display: flex; align-items: baseline; gap: 14px; flex-wrap: wrap"><span style="font-size: 22px; line-height: 28px; font-weight: 600">Live status</span><span style="font-family: 'IBM Plex Mono', monospace; font-size: 20px; font-weight: 600; color: #0072b2">as of ${statusTime} Vilnius</span></div>
<div style="display: grid; grid-template-columns: repeat(2, minmax(0, 1fr)); gap: 0 28px">
<div><div style="font-size: 12px; font-weight: 600; letter-spacing: 0.06em; color: #0072b2; padding-bottom: 4px">WORKING NOW · ${work.length}</div>${work.map(c=>liveRow(c,"background: #0072b2")).join("")}</div>
<div><div style="font-size: 12px; font-weight: 600; letter-spacing: 0.06em; color: #575a63; padding-bottom: 4px">WAITING · ${wait.length}</div>${wait.map(c=>liveRow(c,"box-sizing: border-box; border: 2px solid #0072b2")).join("")}
<div style="font-size: 12px; font-weight: 600; letter-spacing: 0.06em; color: #c45a0c; padding: 10px 0 4px">NOBODY IS WORKING ON · ${notw.length}</div>${notw.map(c=>liveRow(c,"background: #c4c2bb")).join("")}
<div style="font-size: 12px; font-weight: 600; letter-spacing: 0.06em; color: #1b1c20; padding: 10px 0 4px">FINISHED THIS EVENING · ${finl.length}</div>${finl.map(c=>liveRow(c,"background: #1b1c20")).join("")}</div>
</div></div>`;
const cost=`<div style="font-size: 13px; line-height: 18px; color: #1b1c20"><b>Cost so far:</b> 1.9 M output tokens (≈293 M with cache re-reads) · ≈5% of one weekly window ≈ €2.30–2.50 of the €200/month plan · Fable 0.23 M output · snapshot 17:10, <span style="font-family: 'IBM Plex Mono', monospace; font-size: 12px">cost/SUBSCRIPTION.md</span></div>`;
const legend=`<div style="display: flex; flex-wrap: wrap; gap: 6px 18px; font-size: 12px; color: #575a63; align-items: center">
<span style="display: flex; gap: 5px; align-items: center"><span style="width: 12px; height: 12px; background: #1b1c20"></span>done</span>
<span style="display: flex; gap: 5px; align-items: center"><span style="width: 12px; height: 12px; background: linear-gradient(90deg, #1b1c20 50%, #ffffff 50%); box-shadow: inset 0 0 0 1px #1b1c20"></span>partly</span>
<span style="display: flex; gap: 5px; align-items: center"><span style="width: 12px; height: 12px; box-sizing: border-box; border: 2px dashed #0072b2; background: #a9cde6"></span>running</span>
<span style="display: flex; gap: 5px; align-items: center"><span style="width: 12px; height: 12px; box-sizing: border-box; border: 2px solid #0072b2"></span>open</span>
<span style="display: flex; gap: 5px; align-items: center"><span style="width: 12px; height: 12px; background: #c4c2bb"></span>closed / replaced</span>
<span style="display: flex; gap: 5px; align-items: center"><span style="width: 12px; height: 12px; box-sizing: border-box; border: 1px dotted #575a63"></span>can't tell</span>
<span>· kind: <b>Q</b> you asked · <b>D</b> you decided · <b>A</b> agent task</span></div>`;
const html=`<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<title>Record</title>
<script src="./support.js"></script>
</head>
<body>
<x-dc>
<helmet>
<link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600&amp;family=IBM+Plex+Mono:wght@400;500;600&amp;display=swap">
<style>
body{margin:0}
button{font:inherit;cursor:pointer}
button:focus-visible{outline:2px solid #1b1c20;outline-offset:2px}
a{color:#0b4a86}a:hover{color:#1b1c20}
</style>
</helmet>
<div style="width: 100%; height: ${H}px; overflow: hidden; box-sizing: border-box; padding: 28px 40px; background: #fbfaf7; font-family: Inter, 'Helvetica Neue', system-ui, sans-serif; color: #1b1c20; display: flex; flex-direction: column; gap: 14px">
<!--stamp--><div style="font-size: 12px; line-height: 16px; color: #575a63; border-bottom: 1px solid #ebe9e3; padding-bottom: 6px">Updated ${now} Vilnius time, 8 Dec · from board/update-all/STATUS-NOW.md (the app’s session list at 23:32; agents after 18:20 without start times), the orchestrator log, agents' output files, audit/ADVICE-AUDIT-1.md, cost/SUBSCRIPTION.md · <b style="color: #1b1c20">notes ▶</b></div><!--/stamp-->
${live}
<div style="display: flex; flex-direction: column; gap: 4px"><span style="font-size: 12px; font-weight: 600; letter-spacing: 0.06em; color: #575a63">RECORD · ${data.length} rows</span>
<h1 style="margin: 0; font-size: 24px; line-height: 30px; font-weight: 600">{{headline}}</h1></div>
${cost}
${legend}
<div style="display: flex; gap: 6px; align-items: center; flex-wrap: wrap"><span style="font-size: 12px; color: #575a63">Sort:</span>
<sc-for list="{{sorts}}" as="b" hint-placeholder-count="5"><button type="button" onClick="{{b.pick}}" style="{{b.style}}">{{b.label}}</button></sc-for></div>
<div style="display: flex; gap: 6px; align-items: center; flex-wrap: wrap"><span style="font-size: 12px; color: #575a63">Topic:</span>
<sc-for list="{{chips}}" as="c" hint-placeholder-count="6"><button type="button" onClick="{{c.pick}}" style="{{c.style}}">{{c.label}}</button></sc-for><span style="font-size: 12px; color: #575a63">{{unsortedNote}}</span></div>
<div style="flex: 1 1 auto; min-height: 0; overflow-y: auto; display: flex; flex-direction: column; border-top: 1px solid #1b1c20; padding-right: 6px">
<sc-for list="{{rows}}" as="r" hint-placeholder-count="20">
<div style="display: grid; grid-template-columns: 4px 46px 16px 18px minmax(0, 1fr) 210px 170px; column-gap: 8px; align-items: center; min-height: 26px; padding: 2px 0; border-bottom: 1px solid #ebe9e3">
<span style="{{r.catBar}}"></span>
<span style="font-family: 'IBM Plex Mono', monospace; font-size: 12px; color: #575a63">{{r.time}}</span>
<span style="{{r.mark}}"></span>
<span style="{{r.kindStyle}}">{{r.k}}</span>
<span style="{{r.textStyle}}">{{r.text}}<span style="{{r.modelStyle}}">{{r.model}}</span></span>
<div style="position: relative; height: 12px; background: #f1efea"><span style="{{r.bar}}"></span></div>
<span style="font-size: 12px; line-height: 15px; overflow-wrap: anywhere"><a href="{{r.url}}" target="_blank" rel="noopener" style="{{r.linkStyle}}">{{r.res}}</a><span style="{{r.pathStyle}}">{{r.res}}</span></span>
</div>
</sc-for>
</div>
</div>
</x-dc>
<script type="text/x-dc" data-dc-script data-props='{"$preview":{"width":1200,"height":${H}}}'>
class Component extends DCLogic {
constructor(props) { super(props); this.state = { sort: 'time', cat: '' }; }
renderVals() {
const D = ${JSON.stringify(data)};
const CATS = ${JSON.stringify(CATS)};
const CC = Object.fromEntries(CATS.map(c => [c[0], c[2]]));
const CO = Object.fromEntries(CATS.map((c, i) => [c[0], i]));
const T0 = 930, T1 = 1440, W = 210;
const X = v => Math.max(0, Math.min(W, (v - T0) / (T1 - T0) * W));
const hm = v => String(Math.floor(v / 60)).padStart(2, '0') + ':' + String(Math.round(v % 60)).padStart(2, '0');
const MK = { done: 'background: #1b1c20;', partly: 'background: linear-gradient(90deg, #1b1c20 50%, #ffffff 50%); box-shadow: inset 0 0 0 1px #1b1c20;', running: 'box-sizing: border-box; border: 2px dashed #0072b2; background: #a9cde6;', open: 'box-sizing: border-box; border: 2px solid #0072b2;', closed: 'background: #c4c2bb;', cant: 'box-sizing: border-box; border: 1px dotted #575a63;' };
const ORD = { running: 0, open: 1, partly: 2, cant: 3, done: 4, closed: 5 };
const KO = { ask: 0, decide: 1, agent: 2 };
const MO = { Fable: 0, Opus: 1, Sonnet: 2, Haiku: 3, '': 4 };
const st = this.state.sort;
const fc = this.state.cat;
const rows = D.map((d, i) => ({ d, i })).filter(r => !fc || r.d[11] === fc);
const by = {
 time: (a, b) => a.d[0] - b.d[0] || a.i - b.i,
 status: (a, b) => ORD[a.d[3]] - ORD[b.d[3]] || a.d[0] - b.d[0],
 kind: (a, b) => KO[a.d[1]] - KO[b.d[1]] || a.d[0] - b.d[0],
 model: (a, b) => MO[a.d[6]] - MO[b.d[6]] || a.d[0] - b.d[0],
 topic: (a, b) => (a.d[11] in CO ? CO[a.d[11]] : 9) - (b.d[11] in CO ? CO[b.d[11]] : 9) || a.d[0] - b.d[0],
 duration: (a, b) => (b.d[9] == null ? -1 : b.d[9]) - (a.d[9] == null ? -1 : a.d[9]) || a.d[0] - b.d[0]
};
rows.sort(by[st]);
const btn = 'height: 26px; padding: 0 10px; border: 1px solid #d8d6cf; background: #fbfaf7; border-radius: 2px; font-size: 12px; color: #1b1c20;';
const sorts = ['time', 'status', 'kind', 'model', 'duration', 'topic'].map(s => ({ label: s === 'time' ? 'Time' : s[0].toUpperCase() + s.slice(1), pick: () => this.setState({ sort: s }), style: btn + (st === s ? ' box-shadow: 0 0 0 2px #1b1c20;' : '') }));
const chips = [{ k: '', n: 'All', col: '#575a63', cnt: D.length }].concat(CATS.map(c => ({ k: c[0], n: c[1], col: c[2], cnt: D.filter(d => d[11] === c[0]).length }))).map(c => ({ label: c.n + ' · ' + c.cnt, pick: () => this.setState({ cat: c.k }), style: btn + ' display: inline-flex; align-items: center; gap: 6px; border-left: 6px solid ' + c.col + ';' + (fc === c.k ? ' box-shadow: 0 0 0 2px #1b1c20;' : '') }));
const unsorted = D.filter(d => !d[11]).length;
const out = rows.map(({ d }) => {
 const [t, kind, text, s, res, url, model, a, e, dur, approx, cat] = d;
 let bar;
 if (kind === 'agent' && a != null && e != null) { const x0 = X(a), x1 = Math.max(X(e), x0 + 3); bar = 'position: absolute; top: 2px; left: ' + x0 + 'px; width: ' + (x1 - x0) + 'px; height: 8px; ' + (s === 'running' ? 'background: #a9cde6; box-sizing: border-box; border: 1px dashed #0072b2;' : (model === 'Fable' ? 'background: #e69f00; box-shadow: inset 0 0 0 1px #1b1c20;' : model === 'Sonnet' ? 'background: #575a63;' : 'background: #0b4a86;')); }
 else { bar = 'position: absolute; top: 0; left: ' + X(t) + 'px; width: 2px; height: 12px; background: ' + (kind === 'agent' ? '#c4c2bb' : '#1b1c20') + ';'; }
 return { catBar: 'display: block; width: 4px; align-self: stretch; ' + (CC[cat] ? 'background: ' + CC[cat] + ';' : 'box-sizing: border-box; border: 1px solid #c4c2bb;'), time: (approx ? '~' : '') + hm(t), mark: 'display: block; width: 12px; height: 12px; ' + MK[s], k: kind === 'ask' ? 'Q' : kind === 'decide' ? 'D' : 'A',
  kindStyle: 'font-family: \\'IBM Plex Mono\\', monospace; font-size: 12px; font-weight: 600; color: ' + (kind === 'agent' ? '#575a63' : '#1b1c20') + ';',
  text, textStyle: 'font-size: 13px; line-height: 17px;' + (kind === 'agent' ? ' color: #3a3c42;' : ' font-weight: 500;'),
  model: model ? ' ' + model + (dur != null ? ' · ' + dur + ' min' : '') : '', modelStyle: model ? 'margin-left: 6px; font-size: 11px; padding: 0 4px; ' + (model === 'Fable' ? 'background: #e69f00; color: #1b1c20; box-shadow: inset 0 0 0 1px #1b1c20;' : 'color: #575a63; border: 1px solid #d8d6cf;') : 'display: none;',
  bar, res: res || '—', url: url || '#', linkStyle: url ? 'font-weight: 600;' : 'display: none;', pathStyle: url ? 'display: none;' : 'font-family: \\'IBM Plex Mono\\', monospace; font-size: 11px; color: #575a63;' };
});
const c = k => D.filter(d => d[3] === k).length;
return { rows: out, sorts, chips, unsortedNote: unsorted ? '· ' + unsorted + ' not sorted' : '', headline: c('running') + ' running · ' + c('open') + ' open · ' + c('partly') + ' partly done · ' + c('done') + ' done' };
}
}
</script>
</body>
</html>
`;
fs.writeFileSync(OUT,html);console.log("rows",data.length);
