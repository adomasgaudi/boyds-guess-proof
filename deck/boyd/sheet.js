// Contact sheets of shots/*.png, 6 per sheet (2 x 3 at half size), silent headless Edge.
const fs=require('fs'),path=require('path'),{execFileSync}=require('child_process');
const d=JSON.parse(fs.readFileSync('project/deck.json','utf8')).order, edge='C:/Program Files (x86)/Microsoft/Edge/Application/msedge.exe';
for(let s=0;s*6<d.length;s++){const ids=d.slice(s*6,s*6+6);
const h=`<html><body style="margin:0;background:#000;display:grid;grid-template-columns:960px 960px;gap:0">${ids.map(i=>`<img src="${i}.png" width=960 height=540>`).join('')}</body></html>`;
const f=path.join(__dirname,'shots','sheet'+s+'.html');fs.writeFileSync(f,h);
execFileSync(edge,['--headless=new','--disable-gpu','--mute-audio','--hide-scrollbars','--window-size=1920,1620',`--screenshot=${path.join(__dirname,'shots','sheet'+s+'.png')}`,'file:///'+f.split(path.sep).join('/')],{stdio:'ignore'});console.log('sheet',s,ids.join(' '));}
