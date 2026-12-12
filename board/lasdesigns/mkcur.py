import re
s=open('C:/Users/fresh prince/Desktop/coding/godel-monodromy/board/live/index.html',encoding='utf-8').read()
css=re.search(r'<style>(.*?)</style>',s,re.S).group(1)
body=re.search(r'<body>(.*?)<script>',s,re.S).group(1)
js=re.search(r'<body>.*?<script>(.*)</script>\s*</body>',s,re.S).group(1)
css=re.sub(r'/\*.*?\*/','',css,flags=re.S)
css=css.replace(':root{color-scheme:light dark;',':host{color-scheme:light;}.wroot{')
css=css.replace(':root[data-theme=light]{color-scheme:light}:root[data-theme=dark]{color-scheme:dark}','')
css=css.replace('body{margin:0;','.wroot{margin:0;')
css=css.replace(':root{--lab:42%}','.wroot{--lab:42%}')
css=css.replace('h1{margin:0;','.wroot h1{margin:0;')
assert ':root' not in css, css[css.find(':root')-50:css.find(':root')+80]
r=[('document.getElementById','root.getElementById'),('document.querySelectorAll(','root.querySelectorAll('),('document.querySelector(','root.querySelector('),
   ('document.activeElement','root.activeElement'),('document.body.appendChild(tip)','root.querySelector(".wroot").appendChild(tip)'),
   ('addEventListener("keydown"','root.addEventListener("keydown"'),
   ('addEventListener("hashchange", () => setView(location.hash === "#lists" ? "lists" : "timeline"));',''),
   ('setView(location.hash === "#lists" ? "lists" : "timeline");','setView("timeline");')]
for a,b in r:
    assert a in js,a; js=js.replace(a,b)
i=js.index('(async () => {'); j=js.rindex('})();')
stub='''// ---- board frame: the app's own code above; data = one real derive.js --tl snapshot, shifted so its last moment is now ----
{
  const SH = Date.now() - DATA.at, sh = (t) => (t == null ? t : t + SH);
  TL = DATA.sessions.map((s) => ({ id: s.id, title: s.title, first: sh(s.first), last: sh(s.last), orch: s.orch, parent: s.parent, via: s.via, hist: s.hist.map((h) => [sh(h[0]), h[1]]), gaps: s.gaps.map((g) => [sh(g[0]), sh(g[1])]), reqs: s.reqs.map((t) => ({ t: sh(t), label: "" })) }));
  const sessions = DATA.sessions.map((s) => ({ id: s.id, title: s.title, state: s.state, since: sh(s.since), last: sh(s.last), doing: s.doing, step: s.step, recap: s.recap }));
  $("mode").textContent = "desktop app: reading the logs directly";
  show({ detected: Date.now() - 40, changed: [{ title: "Board - Live Agent Status designs", from: "idle", to: "working" }], sessions }, "desktop app, direct");
}
'''
js=js[:i]+stub+js[j+5:]
open('src/Current.html','w',encoding='utf-8').write('<style>'+css+'</style>\n'+body+'<script>'+js+'</script>\n')
print(len(css),len(body),len(js))
