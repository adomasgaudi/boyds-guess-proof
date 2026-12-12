// Static local preview of the deck (approximation of the Slides viewer): node build-preview.js
const fs=require('fs');const d=JSON.parse(fs.readFileSync('project/deck.json','utf8'));
const css=fs.readFileSync('project/deck.css','utf8');
const slides=d.order.map((id,i)=>{let h=fs.readFileSync('project/slides/'+id+'.html','utf8');
 h=h.replace(/<aside>[\s\S]*?<\/aside>/,'').replace(/src="\/_blob\/[^"]*"/,'src=""');
 return `<div class="frame" id="f${i+1}"><div class="num">${i+1} · ${id}</div><div class="stage">${h}</div></div>`;}).join('\n');
fs.writeFileSync('preview.html',`<!doctype html><html><head><meta charset="utf-8"><title>Results deck preview</title>
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&family=IBM+Plex+Mono:wght@400;500&display=swap" rel="stylesheet">
<style>${css}
body{margin:0;background:#888}.frame{position:relative;width:960px;height:560px;margin:16px auto;overflow:hidden}
.num{position:absolute;top:0;left:0;z-index:9;font:12px monospace;background:#000;color:#fff;padding:2px 6px}
.stage{transform:scale(.5);transform-origin:0 0;width:1920px;height:1080px}
.stage section{position:relative;width:1920px;height:1080px;box-sizing:border-box;overflow:hidden}
x-shape{display:block} .vo{background:#333;outline:2px solid #e69f00}
.rise,.rise2,.rise3{animation:none!important}
table.res td,table.res th{text-align:left;padding:10px 12px;border-bottom:1px solid #d8d6cf;vertical-align:top}
</style></head><body>${slides}</body></html>`);
console.log(d.order.length,'slides');
