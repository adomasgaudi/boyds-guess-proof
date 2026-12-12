// Make play/sort/filter controls sticky. node apply.js <liveDir> <outDir>
const fs=require('fs'),path=require('path');const [,,IN,OUT]=process.argv;
const W='<div style="position: sticky; top: 0; z-index: 20; flex: none; display: flex; flex-direction: column; gap: GAP; background: #ffffff">';
const jobs={
 'AgentTimelineV2.dc.html':[["display: flex; flex-direction: column; gap: 16px; overflow: hidden\">","display: flex; flex-direction: column; gap: 16px; overflow: clip\">"]],
 'Record.dc.html':[
  ["height: 2000px; overflow: hidden; box-sizing","height: 2000px; overflow: clip; box-sizing"],
  ['<div style="display: flex; gap: 6px; align-items: center; flex-wrap: wrap"><span style="font-size: 12px; color: #4b4b4f">Sort:</span>', W.replace('GAP','14px')+'<div style="display: flex; gap: 6px; align-items: center; flex-wrap: wrap"><span style="font-size: 12px; color: #4b4b4f">Sort:</span>'],
  ['{{unsortedNote}}</span></div>\n','{{unsortedNote}}</span></div></div>\n']],
 'Findings.dc.html':[
  ['<div style="display: flex; flex-wrap: wrap; gap: 8px; align-items: center">\n<span style="font-size: 13px; line-height: 18px; font-weight: 600; margin-right: 4px">Show:</span>', '<div style="position: sticky; top: 0; z-index: 20; background: #ffffff; display: flex; flex-wrap: wrap; gap: 8px; align-items: center">\n<span style="font-size: 13px; line-height: 18px; font-weight: 600; margin-right: 4px">Show:</span>'],
  ['<div style="display: flex; align-items: baseline; justify-content: space-between; gap: 12px; border-bottom: 1px solid #cfcfd3; padding-bottom: 6px">','<div style="position: sticky; top: SHOWH; z-index: 20; background: #ffffff; display: flex; align-items: baseline; justify-content: space-between; gap: 12px; border-bottom: 1px solid #cfcfd3; padding-bottom: 6px">']],
 'RecordRace.dc.html':[
  ['<div style="display: flex; align-items: center; gap: 18px; flex-wrap: wrap; border: 3px solid #0072b2; background: #ffffff; padding: 12px 18px">','<div style="position: sticky; top: 0; z-index: 20; display: flex; align-items: center; gap: 18px; flex-wrap: wrap; border: 3px solid #0072b2; background: #ffffff; padding: 12px 18px">'],
  ['<div style="display: flex; align-items: baseline; gap: 14px; flex-wrap: wrap"><h2 style="margin: 0; font-size: 20px; line-height: 26px; font-weight: 600">3 · Line race','<div style="position: sticky; top: 74px; z-index: 19; background: #ffffff; display: flex; align-items: baseline; gap: 14px; flex-wrap: wrap"><h2 style="margin: 0; font-size: 20px; line-height: 26px; font-weight: 600">3 · Line race']]
};
const BS=String.fromCharCode(92);const FIX={'Record.dc.html':[[BS+"'Geist Mono'"+BS+"'",BS+"'Geist Mono"+BS+"'",2]],'Findings.dc.html':[[BS+"'Geist Mono'"+BS+"'",BS+"'Geist Mono"+BS+"'",1]],'AgentTimelineV2.dc.html':[["margin-left: -30px; text-align: center; font-family: 'Geist Mono', monospace","margin-left: -30px; text-align: center; font-family: "+BS+"'Geist Mono"+BS+"', monospace",1]]};
for(const [f,reps] of Object.entries(jobs)){let s=fs.readFileSync(path.join(IN,f),'utf8');
 for(const [a,b,k] of (FIX[f]||[])){const n=s.split(a).length-1;if(n!==k&&n!==0){console.error('FIXFAIL',f,n);process.exit(1);}console.log('fix',f,n);s=s.split(a).join(b);}
 for(const [a,b] of reps){const n=s.split(a).length-1; if(n!==1){console.error('FAIL',f,n,a.slice(0,60));process.exit(1);} s=s.replace(a,()=>b);}
 fs.writeFileSync(path.join(OUT,f),s);console.log('ok',f);}
