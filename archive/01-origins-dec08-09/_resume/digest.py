import os,json,re,sys
LO,HI='2026-12-07T22:00','2026-12-09T22:00'
SR=re.compile(r'<system-reminder>.*?</system-reminder>',re.S)
rows=[l.rstrip('\n').split('\t') for l in open('index.tsv',encoding='utf-8')]
seen=set()
def cut(s,n): s=s.strip(); return s if len(s)<=n else s[:n]+' […+%d chars]'%(len(s)-n)
def utext(c):
  if isinstance(c,str): return c
  if isinstance(c,list): return '\n'.join(b.get('text','') for b in c if isinstance(b,dict) and b.get('type')=='text')
  return ''
# order: main files by first ts, longest forks first for same start so canonical copy keeps content
rows.sort(key=lambda r:(r[0], -int(r[6])))
man=open('dig/MANIFEST.tsv','w',encoding='utf-8')
for r in rows:
  mn,mx,title,cwd,nu,parent,size,p,first=r[:9]
  parts=p.split('\\'); sid=parts[-1][:-6]
  if parts[-2]=='subagents': sid=parts[-3][:8]+'_'+sid
  proj=parts[parts.index('projects')+1]
  out=[]; nfirst=True
  with open(p,encoding='utf-8',errors='replace') as fh:
    for line in fh:
      if '"timestamp":"2026-12-0' not in line: continue
      try: d=json.loads(line)
      except: continue
      t=d.get('type'); ts=d.get('timestamp','')
      if t not in('user','assistant') or not(LO<=ts<HI): continue
      u=d.get('uuid')
      if u in seen: continue
      seen.add(u)
      hm=ts[5:16].replace('T',' ')
      if t=='user':
        if d.get('isMeta'): continue
        tx=SR.sub('',utext(d['message'].get('content'))).strip()
        if not tx or tx.startswith('<local-command') or tx.startswith('<command-'): continue
        if tx.startswith('<side-sessions-event') or tx.startswith('<task-notification'):
          out.append(f'[{hm}] EVENT: {cut(tx,1500)}'); continue
        out.append(f'[{hm}] USER: {cut(tx,8000 if nfirst else 2500)}'); nfirst=False
      else:
        for b in d['message'].get('content',[]):
          bt=b.get('type')
          if bt=='text' and b.get('text','').strip(): out.append(f'[{hm}] AI: {cut(b["text"],2000)}')
          elif bt=='thinking' and b.get('thinking','').strip(): out.append(f'[{hm}] THINK: {cut(b["thinking"],1200)}')
          elif bt=='tool_use':
            n=b.get('name',''); i=b.get('input',{}) or {}
            if n in('Write','Edit','MultiEdit','NotebookEdit'): out.append(f'[{hm}] {n.upper()}: {i.get("file_path","")}')
            elif n in('Bash','PowerShell'): out.append(f'[{hm}] {n}: {cut(i.get("description","") or i.get("command",""),160)}')
            elif 'start_session' in n or n in('Agent','Task'): out.append(f'[{hm}] SPAWN {i.get("title") or i.get("description","")}: {cut(str(i.get("prompt") or i.get("brief") or ""),1500)}')
            elif 'SendMessage' in n or 'send_message' in n: out.append(f'[{hm}] MSG→{i.get("to","")}: {cut(str(i.get("message","")),800)}')
            elif 'wrap_up' in n: out.append(f'[{hm}] WRAP: {cut(str(i.get("recap","")),600)}')
  if not out: continue
  fn=f'dig/{mn[5:16].replace(":","").replace("T","_")}__{re.sub(r"[^A-Za-z0-9]+","-",title)[:40]}__{sid[:20]}.txt'
  with open(fn,'w',encoding='utf-8') as o:
    o.write(f'# {title}\nsession={sid} project={proj}\nfile={p}\nwindow={mn}..{mx} parent={parent}\n\n'+'\n'.join(out))
  man.write('\t'.join([fn,title,mn,mx,sid,str(os.path.getsize(fn))])+'\n')
