// Paste into a test page (after viewport 1200x900). Scrolls page + inner boxes to the bottom, checks each control is visible/uncovered, presses it.
window.__chk=async()=>{await new Promise(r=>setTimeout(r,800));document.body.style.width='1200px';document.body.style.margin='0';await new Promise(r=>setTimeout(r,300));
 const scrollAll=()=>{window.scrollTo(0,document.documentElement.scrollHeight);for(const e of document.querySelectorAll('x-dc *'))if(/auto|scroll/.test(getComputedStyle(e).overflowY))e.scrollTop=e.scrollHeight;};
 const ctrls=()=>[...document.querySelectorAll('x-dc button, x-dc input')];
 const vis=e=>{const r=e.getBoundingClientRect();if(r.width===0)return 'zero';const x=r.left+r.width/2,y=r.top+r.height/2;if(y<0||y>innerHeight||x<0||x>innerWidth)return 'offscreen y='+Math.round(y);const h=document.elementFromPoint(x,y);return (h===e||e.contains(h))?'ok':'covered';};
 if(!window.__c)return 'NO COMPONENT';const n=ctrls().length;const res=[];let fails=0;
 for(let i=0;i<n;i++){scrollAll();await new Promise(r=>setTimeout(r,40));const e=ctrls()[i];if(!e){res.push(i+':gone');fails++;continue;}
  const v=vis(e);const lab=(e.innerText||e.type||'').replace(/\s+/g,' ').slice(0,14);const s0=JSON.stringify(window.__c.state);
  let err='';try{if(e.tagName==='INPUT'){e.value=String(Math.floor((+e.max||10)/3));e.dispatchEvent(new Event('input'));e.dispatchEvent(new Event('change'));}else e.click();}catch(x){err=x.message;}
  await new Promise(r=>setTimeout(r,80));const s1=JSON.stringify(window.__c.state);
  if(v!=='ok'||err)fails++;res.push(i+' '+lab+' '+v+(err?' ERR '+err:'')+(s1!==s0?' changed':' same'));
  if(window.__c.stop)window.__c.stop();}
 return {docH:document.documentElement.scrollHeight,scrollY:Math.round(scrollY),controls:n,fails,res:res.join(' | ')};};window.__chk()
