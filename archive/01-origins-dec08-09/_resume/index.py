import os,json,re,sys
roots=[r"C:\Users\fresh prince\.claude\projects\C--", r"C:\Users\fresh prince\.claude\projects\C--Users-fresh-prince-Desktop-coding", r"C:\Users\fresh prince\.claude\projects\C--Users-fresh-prince-Desktop-coding-godel-monodromy", r"C:\Users\fresh prince\.claude\projects\C--Users-fresh-prince"]
LO,HI='2026-12-07T22:00','2026-12-09T22:00'
SR=re.compile(r'<system-reminder>.*?</system-reminder>',re.S)
def utext(c):
  if isinstance(c,str): return c
  if isinstance(c,list):
    return '\n'.join(b.get('text','') for b in c if isinstance(b,dict) and b.get('type')=='text')
  return ''
rows=[]
for root in roots:
  for dp,dn,fn in os.walk(root):
    if root.endswith('C--Users-fresh-prince') and dp!=root: 
      if 'subagents' not in dp: pass
    for f in fn:
      if not f.endswith('.jsonl'): continue
      p=os.path.join(dp,f)
      if os.path.getmtime(p)<1796000000: continue  # skip old (approx Nov 2026)
      title=None; cwd=None; mn=mx=None; nu=0; first=None; parent=None
      try:
       with open(p,encoding='utf-8',errors='replace') as fh:
        for line in fh:
          if '"custom-title"' in line[:40]:
            try: title=json.loads(line)['customTitle']
            except: pass
            continue
          if line.startswith('{"type":"derived-from"'):
            try: parent=json.loads(line)['sessions'][0]['id']
            except: pass
            continue
          if '"timestamp":"2026-12-0' not in line: continue
          try: d=json.loads(line)
          except: continue
          ts=d.get('timestamp','')
          if not (LO<=ts<HI): continue
          if d.get('type') not in ('user','assistant'): continue
          cwd=cwd or d.get('cwd')
          mn=mn or ts; mx=ts
          if d['type']=='user' and not d.get('isMeta'):
            t=SR.sub('',utext(d['message'].get('content'))).strip()
            if t and not t.startswith('<'): 
              nu+=1
              if first is None: first=t[:300].replace('\n',' ').replace('\t',' ')
      except Exception as e: print('ERR',p,e,file=sys.stderr); continue
      if mn: rows.append((mn,mx,title or '',cwd or '',nu,parent or '',os.path.getsize(p),p,first or ''))
rows.sort()
with open('index.tsv','w',encoding='utf-8') as o:
  for r in rows: o.write('\t'.join(map(str,r))+'\n')
print(len(rows))
