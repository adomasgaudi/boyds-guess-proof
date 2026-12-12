// Paste into the page (local preview of a mockup frame) and run: await __check()
window.requestAnimationFrame = (f) => setTimeout(f, 0); // the preview pane may be hidden, which stalls rAF
window.__check = async () => {
 const c = window.__comp, G = window.__G, wait = (ms) => new Promise(r => setTimeout(r, ms)), txt = () => document.querySelector('x-dc').innerText;
 const vis = (e) => getComputedStyle(e).display !== 'none';
 const orchNames = () => [...document.querySelectorAll('a,span')].filter(e => /^Orchestrator - /.test(e.textContent) && vis(e)).map(e => e.textContent);
 const R = {};
 c.setState({ t: 1300, playing: false, orch: true, drop: 15, hov: null, topic: null }); await wait(700);
 const before = txt(); c.play(); await wait(2500); const t1 = c.state.t; const mid = txt(); await wait(1000); c.stop(); c.setState({ playing: false });
 R.animates = (t1 > 1300) && before !== mid ? 'PASS t 21:40→' + (Math.floor(t1 / 60) + ':' + String(Math.floor(t1 % 60)).padStart(2, '0')) + ' in 2.5 s, content changed' : 'FAIL';
 c.setState({ t: G.now, orch: true }); await wait(700); const nO = orchNames().length;
 c.setState({ orch: false }); await wait(700); const nO2 = orchNames().length;
 R.hideOrch = nO > 0 && nO2 === 0 ? 'PASS ' + nO + ' → 0' : 'FAIL ' + nO + ' → ' + nO2;
 const cnt = async (d, t) => { c.setState({ orch: true, drop: d, t }); await wait(700); return orchNames().length; };
 R.dropIdle = '22:10 drop 15 min: ' + await cnt(15, 1330) + ' rows, drop 1 h: ' + await cnt(60, 1330) + ' rows; 23:29 drop 15 min: ' + await cnt(15, G.now);
 c.setState({ t: G.now, drop: 15 }); await wait(700);
 R.noAgentItems = (txt().match(/no agent/gi) || []).length;
 R.links = [...document.querySelectorAll('a[href^="claude://"]')].filter(vis).length;
 R.icons = [...document.querySelectorAll('svg path')].filter(p => /^M/.test(p.getAttribute('d') || '') && vis(p.closest('svg'))).length;
 const k = G.ss.findIndex(s => s.n === 'Board - Update All'); c.setState({ hov: 'a:' + k }); await wait(700);
 R.hover = /ok have an agent update all boards/.test(txt()) ? 'PASS: ' + txt().split('\n').filter(l => /You →|started/.test(l)).join(' / ') : 'FAIL';
 c.setState({ hov: null }); await wait(500);
 const a = G.ss[k], given = G.reqs[a.root];
 const f = (m) => Math.floor(m / 60) + ':' + String(Math.floor(m % 60)).padStart(2, '0');
 const marks = [...document.querySelectorAll('x-dc div')].filter(e => e.textContent === '▼' && vis(e)).length;
 R.givenMark = '▼ marks shown: ' + marks + '; Board - Update All: ▼ at ' + given.hm + ' (you → executive); the app puts it at ' + f(a.handed) + '; agent started ' + f(a.s);
 R.header = document.querySelector('h1') ? 'FAIL h1' : 'PASS no title row';
 const bar = [...document.querySelectorAll('button')].find(b => /^(Play|Replay|Pause)$/.test(b.textContent.trim())); const y = Math.round(bar.getBoundingClientRect().top);
 R.controlsAtBottom = y > 1300 ? 'PASS y=' + y : 'FAIL y=' + y;
 let minF = 99, cut = [];
 for (const e of document.querySelectorAll('x-dc *')) { if (![...e.childNodes].some(n => n.nodeType === 3 && n.textContent.trim())) continue; const cs = getComputedStyle(e); if (cs.display === 'none') continue; const r = e.getBoundingClientRect(); if (!r.width) continue; minF = Math.min(minF, parseFloat(cs.fontSize)); if (cs.textOverflow === 'ellipsis' && e.scrollWidth > e.clientWidth + 1) cut.push(e.textContent.slice(0, 44)); }
 R.minFont = minF + ' px'; R.cutOff = cut.length + (cut.length ? ': ' + cut.slice(0, 8).join(' | ') : '');
 R.hscroll = document.documentElement.scrollWidth > 1201 ? 'FAIL' : 'PASS';
 R.topicSegments = [...new Set((txt().match(/Gödel mathematics|Hunt for a result|Progress board|Decks, post, paper|Running the team/g) || []))].length + ' of 5 named';
 return R;
};
