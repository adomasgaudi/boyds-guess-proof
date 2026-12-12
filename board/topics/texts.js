try { require(require('path').join(__dirname, '../ds/hook.js')); } catch (e) { console.warn('design-system hook not loaded: ' + e.message); } // LiMA + Marks & Channels pass on every .dc.html written (board/DESIGN-SYSTEM-MAP.md)
// Builds the full text behind every Record row: the row's own text, plus
// Q/D rows: the user's own message(s) from the orchestrator log near that time;
// A rows: the brief the orchestrator gave that agent (start_session prompt).
// Usage: node texts.js <record.html built by gen2/build-record.js> <orchestrator.jsonl> <out.json>
const fs=require('fs');
const [REC,LOG,OUT]=process.argv.slice(2);
const html=fs.readFileSync(REC,'utf8');const D=JSON.parse(html.match(/const D = (\[.*?\]);\n/s)[1]);
const strip=t=>t.replace(/<system-reminder>[\s\S]*?<\/system-reminder>/g,"").replace(/<(artifact-view-context|side-sessions-event|task-notification|ci-monitor-event|cross-session-message|agent-message)[\s\S]*?<\/\1>/g,"").replace(/<\/?pasted_content[^>]*>/g,"").trim();
const msgs=[],briefs={};const seen=new Set();
for(const raw of fs.readFileSync(LOG,'utf8').split('\n')){let e;try{e=JSON.parse(raw)}catch{continue}
 let t='';
 if(e.type==='user'&&e.message){const c=e.message.content;const p=[];if(typeof c==='string')p.push(c);else if(Array.isArray(c))for(const x of c)if(x.type==='text')p.push(x.text||'');t=strip(p.join('\n'));}
 else if(e.type==='queue-operation'&&e.operation==='enqueue'&&typeof e.content==='string')t=strip(e.content);
 else if(e.type==='assistant'&&e.message&&Array.isArray(e.message.content))for(const x of e.message.content)if(x.type==='tool_use'&&/start_session$/.test(x.name)&&x.input.prompt&&!briefs[x.input.title])briefs[x.input.title]=x.input.prompt;
 if(!t||/^(\[SYSTEM NOTIFICATION|\[Request interrupted|\[Image|Stop hook feedback|Another Claude session|A session-scoped Stop hook|Base directory for this skill|<command-|<local-command)/.test(t))continue;
 t=t.replace(/\[Image: [^\]]*\]/g,'').trim();if(!t||t==='""')continue;
 const k=t.slice(0,200);if(seen.has(k))continue;seen.add(k);
 const d=new Date(e.timestamp);msgs.push({v:d.getUTCHours()*60+d.getUTCMinutes()+120+d.getUTCSeconds()/60,t});}
// agent name (from gen2/agents.js) -> brief title
const NAME={"Plan":"Godel - Investigation Plan","Literature":"Godel - Literature Map","Core Math (draft)":"Godel - Core Math","Ledger seed":"Godel - Assumption Ledger","Board":"Godel - Progress Board","Strategy":"Godel - Strategy Overview","Research · Alpöge":"Research - Alpoge Work","Research · Mathpocalypse":"Research - Mathpocalypse News","Research · Tools":"Research - Agentic Math Tools","Kokoro Voice":"Decks - Kokoro Voice"};
const titleOf=n=>NAME[n]||(briefs["Godel - "+n]?"Godel - "+n:(briefs[n]?n:null));
// Q/D rows whose nearest message is not the right one: Vilnius minute of the message(s) to use
const OVR={"Adopt frontier Lean tooling":[],"Post 1: liar in the Mandelbrot set":[],"Lean: defs, frozen statements, proofs apart":[],"Drop Weyl target (hard step public)":[],"Drop Dimitrov as a Lean target (solved)":[],"Dimitrov constant becomes the lead":[],"One record: log, decisions, agents, audit, cost":["another one again","all these into one","and even this actually"],"Live view: who works on what":["and i should see live status"],"Merge frames that show the same thing":["another one again","and even this actually"],"Height: page-sized frames show all; long lists scroll in one frame":["this one is clearly too long"],"Kept outdated frames: ARCHIVE label, red outline":["label for archive"],"Frames never scroll; split long ones":[],"Big links to the presentations":["should big links"],"Update every board frame":["have an agent update all these","have an agent update all boards"],"Orchestrator mode, in English":["use the orchestrator","and everytihing in english","everything in english please"],"Progress board canvas":["also create a design artifact","design type artifact","a board canvas"],"Handoff; track tokens for the cost":["update the handoff"],"Post tells where it started":["linkedin post should include"],"A result mathematicians would value, for a post":["/goal find something worthy of mathematicians attention to post on linkedin, somthing"],"Alpöge-level, not Riemann-level":["/goal find something worthy of mathematicians attention to post on linkedin, somthing"],"Post not news yet: board tab, not posted":["not real post","in this design board","another tab perhaps"],"One decision per card, plain words":["ask more clearly"],"Accept D1–D4, start P0; never ask twice":["Accept all recommended"],"Run the Lean install":["Lean installed","you run this"],"Keep this board separate from Workspace":["nah, leave it here"],"Board design rules (Marks & Channels)":["Partly. The project rules","for design board"],"No cut-off, no horizontal scroll":["also don't cut off"],"Sonnet only for dumb, repetitive tasks":["only use sonnet"],"What do the Lean rows prove?":["whats this proven"],"Show how boards connect, phases, gates":["this seems like the main graph"],"Which is the main graph? (your mind map)":["or is this ht emain graph"],"Show which agents use Fable":["and use fable","fable is expensive","ask me before you use it"]};
const words=s=>new Set(s.toLowerCase().match(/[a-zà-ž0-9]{4,}/g)||[]);
const out=D.map((d,i)=>{const [t,kind,text]=d;const K=kind==='ask'?'Q':kind==='decide'?'D':'A';
 let extra='',srcs=[];
 if(K==='A'){const name=text.split(' — ')[0].replace(/ · WS [A-Z]$/,'');const ti=titleOf(name);if(ti){extra=briefs[ti];srcs.push('brief: '+ti);}}
 else{let pick;
  if(OVR[text])pick=msgs.filter(m=>OVR[text].some(p=>m.t.startsWith(p)));
  else{const near=msgs.filter(m=>Math.abs(m.v-t)<=2);const w=words(text);const sc=near.filter(m=>[...words(m.t)].some(x=>w.has(x)));pick=sc.length?sc:near.sort((a,b)=>Math.abs(a.v-t)-Math.abs(b.v-t)).slice(0,1);}
  extra=pick.map(m=>m.t).join('\n');srcs=pick.map(m=>'your message '+String(Math.floor(m.v/60)).padStart(2,'0')+':'+String(Math.floor(m.v%60)).padStart(2,'0'));}
 const hm=String(Math.floor(t/60)).padStart(2,'0')+String(Math.round(t%60)).padStart(2,'0');
 const slug=text.split(' — ')[0].toLowerCase().replace(/[^a-z0-9]+/g,'-').replace(/^-|-$/g,'').slice(0,40);
 return {id:K+'-'+hm+'-'+slug,i,K,time:hm.slice(0,2)+':'+hm.slice(2),text,full:extra,sources:srcs};});
fs.writeFileSync(OUT,JSON.stringify(out,null,1));
out.forEach(r=>console.log(r.id.padEnd(60),r.sources.join(', ').slice(0,60),'|',r.full.replace(/\s+/g,' ').slice(0,70)));
console.log('ids unique:',new Set(out.map(r=>r.id)).size===out.length);
