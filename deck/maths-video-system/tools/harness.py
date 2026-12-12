import json,os,sys,re
root=sys.argv[1]; out=sys.argv[2]; theme=sys.argv[3] if len(sys.argv)>3 else 'board'
t=json.load(open(os.path.join(root,'project/tokens.json'),encoding='utf8'))
th0=t['color']['themes'][0]['id']
css=[':root{']
for x in t['color']['tokens']:
    v=x['value']; v=v.get(theme,v[th0]) if isinstance(v,dict) else v; css.append(f'--{x["name"]}:{v};')
for fam in ['spacing','radius','timing']:
    for x in t[fam]['tokens']: css.append(f'--{x["name"]}:{x["value"]};')
for k,v in t['type']['families'].items(): css.append(f'--font-{k}:{v};')
css.append('}')
css='\n'.join(css)
bcss=open(os.path.join(root,'project/components/bundle.css'),encoding='utf8').read()
bjs=open(os.path.join(root,'project/components/bundle.js'),encoding='utf8').read()
os.makedirs(out,exist_ok=True)
comps=sorted(os.listdir(os.path.join(root,'project/components')))
for c in comps:
    p=os.path.join(root,'project/components',c,'preview.html')
    if not os.path.exists(p): continue
    body=open(p,encoding='utf8').read()
    html=f'<!DOCTYPE html><html data-theme="{theme}"><head><meta charset="utf-8"><style>{bcss}\n{css}</style><script>window.onerror=function(m){{document.title="ERR "+m}};</script><script>{bjs}</script></head><body>{body}</body></html>'
    open(os.path.join(out,f'{c}-{theme}.html'),'w',encoding='utf8').write(html)
print('ok')
