import json,sys
p=sys.argv[1]; out=open(sys.argv[2],'w',encoding='utf-8')
for line in open(p,encoding='utf-8',errors='replace'):
  try:o=json.loads(line)
  except:continue
  if o.get('type')!='user':continue
  m=o.get('message',{}).get('content')
  if isinstance(m,list):
    if any(isinstance(x,dict) and x.get('type')=='tool_result' for x in m):continue
    m=' '.join(x.get('text','') for x in m if isinstance(x,dict) and x.get('type')=='text')
  if not isinstance(m,str):continue
  if m.startswith('<task-notification') or m.startswith('<side-sessions-event'): 
    out.write('### %s [NOTIF] %s\n\n'%(o.get('timestamp'),m[:300].replace('\n',' ')));continue
  out.write('### %s\n%s\n\n'%(o.get('timestamp'),m[:3000]))
