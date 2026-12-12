// Local test harness: renders a .dc.html with working events (not the real runtime).
(function(){
 window.DCLogic=class{constructor(p){this.props=p||{};this.state={};}setState(s){Object.assign(this.state,typeof s==='function'?s(this.state):s);window.__rerender&&window.__rerender();}};
 const sc=document.querySelector('script[data-dc-script]');const Comp=new Function(sc.textContent+'\n;return Component;')();
 const root=document.querySelector('x-dc');const tpl=root.innerHTML;const c=new Comp({});if(!c.state)c.state={};window.__c=c;
 const get=(o,p)=>p.split('.').reduce((a,k)=>a==null?undefined:a[k],o);
 const sub=(s,x)=>s.replace(/\{\{\s*([\w.$]+)\s*\}\}/g,(m,p)=>{const v=get(x,p);return v==null?'':String(v);});
 function walk(n,x){for(const ch of [...n.childNodes]){if(ch.nodeType===3){ch.textContent=sub(ch.textContent,x);continue;}if(ch.nodeType!==1)continue;
  if(ch.tagName==='SC-FOR'){const m=(ch.getAttribute('list')||'').match(/\{\{\s*([\w.$]+)\s*\}\}/);const l=(m&&get(x,m[1]))||[];const as=ch.getAttribute('as');const fr=document.createDocumentFragment();
   for(const it of l){const t=document.createElement('div');t.innerHTML=ch.innerHTML;walk(t,Object.assign({},x,{[as]:it}));while(t.firstChild)fr.appendChild(t.firstChild);}ch.replaceWith(fr);continue;}
  if(ch.tagName==='SC-IF'){const m=(ch.getAttribute('value')||'').match(/\{\{\s*([\w.$]+)\s*\}\}/);const v=m&&get(x,m[1]);if(!v){ch.remove();continue;}walk(ch,x);ch.replaceWith(...ch.childNodes);continue;}
  for(const a of [...ch.attributes]){const m=a.value.match(/^\{\{\s*([\w.$]+)\s*\}\}$/);
   if(/^on/i.test(a.name)&&m){const fn=get(x,m[1]);ch.removeAttribute(a.name);if(typeof fn==='function')ch.addEventListener(a.name.slice(2).toLowerCase(),fn);continue;}
   if(a.value.includes('{{'))ch.setAttribute(a.name,sub(a.value,x));}
  walk(ch,x);}}
 window.__rerender=function(){const sc=[...root.querySelectorAll('*')].filter(e=>/auto|scroll/.test(getComputedStyle(e).overflowY)).map(e=>e.scrollTop);
  root.innerHTML=tpl;let v={};try{v=c.renderVals()||{};}catch(e){console.error(e);}walk(root,v);
  [...root.querySelectorAll('*')].filter(e=>/auto|scroll/.test(getComputedStyle(e).overflowY)).forEach((e,i)=>{if(sc[i]!=null)e.scrollTop=sc[i];});};
 window.__rerender();
})();
