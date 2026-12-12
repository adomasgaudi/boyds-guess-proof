// Local stand-in (copy with <sc-if> added for the hyperbolic frame check) for the board's support.js: renders <x-dc> templates ({{holes}}, <sc-for>, on* handlers) and re-renders on setState.
window.DCLogic = class { constructor(p) { this.props = p || {}; this.state = {}; } setState(s) { Object.assign(this.state, s); if (window.__rerender) window.__rerender(); } };
document.addEventListener('DOMContentLoaded', () => {
  const host = document.querySelector('x-dc'); const tpl = host.innerHTML.replace(/<helmet>([\s\S]*?)<\/helmet>/, (m, h) => { document.head.insertAdjacentHTML('beforeend', h); return ''; });
  const sc = document.querySelector('script[data-dc-script]');
  const Comp = new Function(sc.textContent + '\n;return Component;')();
  const c = new Comp({}); window.__comp = c;
  const get = (ctx, p) => p.split('.').reduce((o, k) => (o == null ? undefined : o[k]), ctx);
  const sub = (s, ctx) => s.replace(/\{\{\s*([\w.$]+)\s*\}\}/g, (m, p) => { const v = get(ctx, p); return v == null ? '' : String(v); });
  function walk(node, ctx) {
    for (const ch of [...node.childNodes]) {
      if (ch.nodeType === 3) { ch.textContent = sub(ch.textContent, ctx); continue; }
      if (ch.nodeType !== 1) continue;
      if (ch.tagName === 'SC-IF') {
        const m = (ch.getAttribute('value') || '').match(/\{\{\s*([\w.$]+)\s*\}\}/); const v = m ? get(ctx, m[1]) : false;
        if (!v) { ch.remove(); continue; }
        const tmp = document.createElement('div'); tmp.innerHTML = ch.innerHTML; walk(tmp, ctx); const frag = document.createDocumentFragment(); while (tmp.firstChild) frag.appendChild(tmp.firstChild); ch.replaceWith(frag); continue;
      }
      if (ch.tagName === 'SC-FOR') {
        const m = (ch.getAttribute('list') || '').match(/\{\{\s*([\w.$]+)\s*\}\}/); const list = (m && get(ctx, m[1])) || []; const as = ch.getAttribute('as');
        const frag = document.createDocumentFragment();
        for (const item of list) { const tmp = document.createElement('div'); tmp.innerHTML = ch.innerHTML; walk(tmp, Object.assign({}, ctx, { [as]: item })); while (tmp.firstChild) frag.appendChild(tmp.firstChild); }
        ch.replaceWith(frag); continue;
      }
      for (const a of [...ch.attributes]) {
        if (/^on/i.test(a.name) && /\{\{/.test(a.value)) { const p = a.value.match(/\{\{\s*([\w.$]+)\s*\}\}/)[1]; const fn = get(ctx, p); ch.removeAttribute(a.name); const ev = a.name.slice(2).toLowerCase(); if (typeof fn === 'function') ch.addEventListener(ev === 'change' ? 'change' : ev, fn); continue; }
        if (a.value.includes('{{')) { const v = sub(a.value, ctx); if (a.name === 'value') ch.value = v; ch.setAttribute(a.name, v); }
      }
      walk(ch, ctx);
    }
  }
  let busy = false;
  window.__rerender = () => { if (busy) return; busy = true; requestAnimationFrame(() => { busy = false; const vals = c.renderVals(); host.innerHTML = tpl; walk(host, vals); }); };
  window.__rerender();
});
