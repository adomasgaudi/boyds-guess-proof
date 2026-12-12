window.__render = function(){
  window.DCLogic = class { constructor(){ this.state = this.state || {}; this.props={}; } setState(s){ Object.assign(this.state,s); } };
  const sc=[...document.querySelectorAll('script[data-dc-script]')][0];
  const Comp = new Function(sc.textContent + '\n;return Component;')();
  const c = new Comp(); if (c.state===undefined) c.state={};
  let vals = {}; try { vals = c.renderVals() || {}; } catch(e) { return 'ERR '+e.message; }
  const get=(ctx,p)=>p.split('.').reduce((o,k)=>o==null?undefined:o[k],ctx);
  const sub=(s,ctx)=>s.replace(/\{\{\s*([\w.$]+)\s*\}\}/g,(m,p)=>{const v=get(ctx,p);return v==null?'':String(v);});
  function walk(node,ctx){
    for (const ch of [...node.childNodes]) {
      if (ch.nodeType===3) { ch.textContent=sub(ch.textContent,ctx); continue; }
      if (ch.nodeType!==1) continue;
      if (ch.tagName==='SC-FOR') {
        const m=(ch.getAttribute('list')||'').match(/\{\{\s*([\w.$]+)\s*\}\}/); const list=(m&&get(ctx,m[1]))||[]; const as=ch.getAttribute('as');
        const frag=document.createDocumentFragment();
        for (const item of list) { const tmp=document.createElement('div'); tmp.innerHTML=ch.innerHTML; walk(tmp,Object.assign({},ctx,{[as]:item})); while(tmp.firstChild) frag.appendChild(tmp.firstChild); }
        ch.replaceWith(frag); continue;
      }
      for (const a of [...ch.attributes]) if (a.value.includes('{{')) ch.setAttribute(a.name, sub(a.value,ctx));
      walk(ch,ctx);
    }
  }
  const root=document.querySelector('x-dc')||document.body; walk(root,vals); return 'ok';
};
window.__measure = async function(W){
  const r0 = window.__render();
  await document.fonts.ready;
  document.body.style.width=W+'px';
  const r=document.querySelector('div[style*="width: 100%"]'); r.style.minHeight='0'; r.style.height='auto';
  let n=0; for (const e of document.querySelectorAll('*')) { const cs=getComputedStyle(e); if (/auto|scroll/.test(cs.overflowY)) { e.style.overflow='visible'; e.style.height='auto'; e.style.maxHeight='none'; e.style.flex='none'; n++; } }
  return r0+' scrollers='+n+' h='+Math.ceil(r.getBoundingClientRect().height);
};
