// node dump.js file.dc.html [minLen]  -> rendered text blocks, one per line: [len] text
const {JSDOM}=require('C:/Users/fresh prince/Desktop/coding/t3code/apps/desktop/node_modules/jsdom');
const fs=require('fs');const f=process.argv[2];const min=+(process.argv[3]||0);
let html=fs.readFileSync(f,'utf8').replace(/<script src="[^"]*"><\/script>/g,'');
const dom=new JSDOM(html);const w=dom.window,document=w.document;
global.DCLogic=class{constructor(){this.state=this.state||{};this.props={};}setState(s){Object.assign(this.state,s);}};
const sc=[...document.querySelectorAll('script[data-dc-script]')][0];
let vals={};try{const Comp=new Function(sc.textContent+'\n;return Component;')();const c=new Comp();if(c.state===undefined)c.state={};vals=c.renderVals()||{};}catch(e){console.log('ERR',e.message)}
const get=(ctx,p)=>p.split('.').reduce((o,k)=>o==null?undefined:o[k],ctx);
const sub=(s,ctx)=>s.replace(/\{\{\s*([\w.$]+)\s*\}\}/g,(m,p)=>{const v=get(ctx,p);return v==null?'':String(v);});
function walk(node,ctx){for(const ch of [...node.childNodes]){if(ch.nodeType===3){ch.textContent=sub(ch.textContent,ctx);continue}if(ch.nodeType!==1)continue;
 const tn=ch.tagName.toUpperCase();
 if(tn==='SC-FOR'){const m=(ch.getAttribute('list')||'').match(/\{\{\s*([\w.$]+)\s*\}\}/);const list=(m&&get(ctx,m[1]))||[];const as=ch.getAttribute('as');const frag=document.createDocumentFragment();for(const item of list){const tmp=document.createElement('div');tmp.innerHTML=ch.innerHTML;walk(tmp,Object.assign({},ctx,{[as]:item}));while(tmp.firstChild)frag.appendChild(tmp.firstChild);}ch.replaceWith(frag);continue}
 if(tn==='SC-IF'){const m=(ch.getAttribute('value')||ch.getAttribute('test')||'').match(/\{\{\s*([\w.$!]+)\s*\}\}/);}
 for(const a of [...ch.attributes])if(a.value.includes('{{'))ch.setAttribute(a.name,sub(a.value,ctx));
 walk(ch,ctx)}}
const root=document.querySelector('x-dc')||document.body;walk(root,vals);
root.querySelectorAll('helmet,style,script').forEach(e=>e.remove());
const INL=new Set(['SPAN','B','I','A','EM','STRONG','CODE','SUB','SUP','SMALL','BR','U','TSPAN','S','MARK']);
const out=[];
function blk(e){ // block element whose subtree text is printed as one block if it has direct text or only inline children
 const kids=[...e.children];
 const allInline=kids.every(k=>INL.has(k.tagName.toUpperCase()));
 const direct=[...e.childNodes].some(n=>n.nodeType===3&&n.textContent.trim());
 if(allInline||e.tagName.toLowerCase()==='text'){const t=e.textContent.replace(/\s+/g,' ').trim();if(t)out.push(t);return}
 if(direct){ // mixed: print direct texts and inline runs grouped
   let buf='';for(const n of e.childNodes){if(n.nodeType===3||(n.nodeType===1&&INL.has(n.tagName.toUpperCase()))){buf+=n.textContent}else{if(buf.trim())out.push(buf.replace(/\s+/g,' ').trim());buf='';if(n.nodeType===1)blk(n)}}if(buf.trim())out.push(buf.replace(/\s+/g,' ').trim());return}
 kids.forEach(blk)}
blk(root);
for(const t of out)if(t.length>=min)console.log('['+t.length+'] '+t);
