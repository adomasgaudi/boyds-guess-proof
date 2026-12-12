import json,re,sys
t=json.load(open('project/tokens.json',encoding='utf8')); res=[]
def r(name,ok,detail): res.append((name,'PASS' if ok else 'FAIL',detail))
NAME=re.compile(r'^[A-Za-z0-9][A-Za-z0-9_.-]{0,63}$'); HEX=re.compile(r'^#([0-9a-f]{3,4}|[0-9a-f]{6}|[0-9a-f]{8})$'); LEN=re.compile(r'^(\d+(\.\d+)?(px|rem|em|%)?|0)$')
c=t['color']; ths=[x['id'] for x in c['themes']]
r('color.themes is a list, <=8, primary first',isinstance(c['themes'],list) and len(ths)<=8 and ths[0]=='board',str(ths))
r('color.tokens is one flat list',isinstance(c['tokens'],list),f"{len(c['tokens'])} tokens")
bad=[x['name'] for x in c['tokens'] if not all(HEX.match(x['value'].get(th,'')) for th in ths)]
r('every colour has a valid lowercase hex in every theme',not bad,','.join(bad) or 'all')
r('every colour token has a usage note',all(x.get('usage') for x in c['tokens']),'')
names=[x['name'] for fam in ['color','spacing','radius','timing'] for x in t[fam]['tokens']]
r('token names match the allowed pattern',all(NAME.match(n) for n in names),f'{len(names)} names')
r('token names unique across families',len(names)==len(set(names)),'')
for fam in ['spacing','radius','timing']:
    r(f'{fam} is {{"tokens":[...]}} list-shaped, <=60',isinstance(t[fam].get('tokens'),list) and len(t[fam]['tokens'])<=60,f"{len(t[fam]['tokens'])} tokens")
r('spacing and radius values are lengths',all(LEN.match(x['value']) for x in t['spacing']['tokens']+t['radius']['tokens']),'')
r('timing values are plain CSS values',all(re.match(r'^[A-Za-z0-9 #%(),./+_-]{1,200}$',x['value']) for x in t['timing']['tokens']),'')
r('no "motion" family (not allowed)', 'motion' not in t,'timing used instead')
ty=t['type']; ok=isinstance(ty.get('groups'),list) and all(isinstance(g.get('styles'),list) for g in ty['groups'])
r('type has fonts, families, groups[].styles',ok and 'families' in ty and 'fonts' in ty,'')
st=[s for g in ty['groups'] for s in g['styles']]
r('type styles: name pattern, fontSize length, weight number',all(NAME.match(s['name']) and LEN.match(s['fontSize']) and isinstance(s['fontWeight'],int) for s in st),f'{len(st)} styles')
r('family stacks: no ; { } < > \ ( )',all(not re.search(r'[;{}<>\()]',v) and len(v)<=200 for v in ty['families'].values()),', '.join(ty['families']))
r('family keys used by groups exist',all(g['family'] in ty['families'] for g in ty['groups']),'')
json.dump(res,open('check/tokens.json','w'),indent=0); print(sum(x[1]=='PASS' for x in res),'/',len(res)); [print(x) for x in res if x[1]=='FAIL']
