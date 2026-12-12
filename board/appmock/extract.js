// Root requests (the user's own messages to the executive orchestrator), sub-orchestrator relays, and each agent's root request.
// Usage: node extract.js <derive --tl json> out.json
const fs=require('fs'),P='C:/Users/fresh prince/.claude/projects/C--/';
const [TL,OUT]=process.argv.slice(2);const D=JSON.parse(fs.readFileSync(TL,'utf8'));
const EXEC='bdff118c';
const file=id=>P+fs.readdirSync(P).find(x=>x.startsWith(id)&&x.endsWith('.jsonl'));
const lines=id=>fs.readFileSync(file(id),'utf8').split('\n').filter(Boolean).map(l=>{try{return JSON.parse(l)}catch{return null}}).filter(Boolean);
const clean=s=>s.replace(/<(system-reminder|artifact-view-context|command-[a-z]+|local-command-[a-z]+|ide_[a-z_]+|task-notification|side-sessions-event|ci-monitor-event)[^>]*>[\s\S]*?<\/\1>/g,' ').replace(/<pasted_content[^>]*>[\s\S]*?<\/pasted_content[^>]*>/g,' [pasted text] ').replace(/\s+/g,' ').trim();
const reqs=[],deliv=[],loc2cc={},forks={};
for(const e of lines(EXEC)){const t=+new Date(e.timestamp),m=e.message;if(!m||!t)continue;
 if(e.type==='user'&&!e.isMeta&&!e.toolUseResult){const c=m.content;if(Array.isArray(c)&&c.some(x=>x.type==='tool_result'))continue;
  const raw=typeof c==='string'?c:(Array.isArray(c)?c.filter(x=>x.type==='text').map(x=>x.text).join(' '):'');
  for(const mm of raw.matchAll(/forked this conversation at this point into session local_([0-9a-f-]{36})/g))forks[mm[1]]=t;
  for(const mm of raw.matchAll(/\(local_([0-9a-f-]{36})\)[^]*?Claude Code session is ([0-9a-f-]{36})/g)) loc2cc[mm[1]]=mm[2];
  const imgs=Array.isArray(c)?c.filter(x=>x.type==='image').length:0;const txt=clean(raw);
  if(/^\[Request interrupted/.test(txt)||/summarized conversation|continued from a previous conversation/i.test(raw))continue;
  if(txt||imgs)reqs.push({t,text:txt,imgs});}
 if(e.type==='assistant'&&Array.isArray(m.content))for(const c of m.content)if(c.type==='tool_use'){
  if(/start_session$/.test(c.name)&&c.input&&c.input.title)deliv.push({t,kind:'start',title:c.input.title});
  if(/SendMessage$/.test(c.name)&&c.input&&c.input.to)deliv.push({t,kind:'msg',to:String(c.input.to).replace(/^local_/,'')});}}
// collapse a user message split into several log lines within 20 s
const R=[];for(const r of reqs){const L=R[R.length-1];if(L&&r.t-L.t<20e3){L.text=(L.text+' '+r.text).trim();L.imgs+=r.imgs;}else R.push({...r});}
fs.writeFileSync(OUT,JSON.stringify({reqs:R,deliv,loc2cc,forks},null,1));
console.log(R.length,'requests',deliv.length,'deliveries',Object.keys(loc2cc).length,'ids');
