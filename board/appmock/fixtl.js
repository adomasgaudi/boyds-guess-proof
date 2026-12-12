// derive.js gives an agent to the latest session whose log has the start_session call. A fork of the executive's chat
// (e.g. "Side chat", started 23:35) copies that history and so claims the executive's agents. Undo that: drop non-orchestrator
// copies of the executive's log and give their agents back to the executive. Usage: node fixtl.js tl.json
const fs=require('fs');const F=process.argv[2];const D=JSON.parse(fs.readFileSync(F,'utf8'));
const EX=D.tl.find(s=>s.id.startsWith('bdff118c'));
const copies=new Set(D.tl.filter(s=>s!==EX&&!s.orch&&Math.abs(s.first-EX.first)<1000).map(s=>s.id));
for(const s of D.tl)if(copies.has(s.parent)){s.parent=EX.id;s.group=EX.id;}
D.tl=D.tl.filter(s=>!copies.has(s.id));
fs.writeFileSync(F,JSON.stringify(D));console.log('removed copies:',[...copies].join(', '));
