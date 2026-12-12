const fs=require('fs'),P='C:/Users/fresh prince/.claude/projects/C--/';
const id=process.argv[2], since=+new Date(process.argv[3]||'2026-12-08T19:30:00Z');
const f=fs.readdirSync(P).find(x=>x.startsWith(id)&&x.endsWith('.jsonl'));
for(const line of fs.readFileSync(P+f,'utf8').split('\n')){ if(!line)continue; let e;try{e=JSON.parse(line)}catch{continue}
 const t=+new Date(e.timestamp); if(!(t>=since))continue; const hm=new Date(t+7200e3).toISOString().slice(11,19);
 const m=e.message; if(!m)continue;
 if(e.type==='user'&&!e.isMeta){ const c=m.content; let txt=typeof c==='string'?c:(Array.isArray(c)?c.filter(x=>x.type==='text').map(x=>x.text).join(' '):''); const imgs=Array.isArray(c)?c.filter(x=>x.type==='image').length:0; if(txt||imgs) console.log(hm,'USER',imgs?'[img x'+imgs+']':'',txt.replace(/\s+/g,' ').slice(0,300)); }
 if(e.type==='assistant'&&Array.isArray(m.content)) for(const c of m.content) if(c.type==='tool_use'&&/start_session|SendMessage|send_message/.test(c.name)) console.log(hm,'TOOL',c.name.split('__').pop(),JSON.stringify(c.input).slice(0,200));
}
