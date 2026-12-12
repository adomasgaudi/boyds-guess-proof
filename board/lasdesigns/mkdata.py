import json,re,datetime
raw=json.load(open('raw.txt',encoding='utf-8'))
w=open('C:/Users/fresh prince/Desktop/coding/exec-status-widget/current.html',encoding='utf-8').read()
W=json.loads(re.search(r'<script type="application/json" id="data">(.*?)</script>',w,re.S).group(1))
tz=datetime.timezone(datetime.timedelta(hours=2))
def loc(h,m): return int(datetime.datetime(2026,12,10,h,m,tzinfo=tz).timestamp()*1000)
AE_AT=loc(15,52)
CODE={'05a319':'CSR','06343b':'EXE','209e24':'SNF','7346d9':'MQT','870dd8':'SNR','8f5c54':'TDG','978a3e':'SMY','a0fd4d':'FEF','0d31a9':'MCK','2f15e4':'MOV','6a62c0':'ARC','ff2fcb':'LAS','168946':'REF','1a39c8':'VOI','2abad0':'DCK','2d138f':'TLN','445493':'MAP','4e5424':'FAB','542b19':'BOY','63884b':'BPG','82e08e':'TTS','87bebe':'RCP','895861':'VID','992cd8':'PCA','a71fc0':'PAL','d14750':'LNK','f28390':'VSD'}
TOP={'Boyd':'maths','Math':'maths','Explain':'maths','Board':'board','Mockups':'design','Voice':'media','Artifact':'media','Explainers':'media','Fable':'media','Deck':'media','Exec':'orch','Senior':'orch','Task':'orch'}
st={s['id']:s for s in raw['sessions']}
S=[]
for t in raw['tl']:
    x=st.get(t['id'],{})
    word=re.split(r'[\s-]+',t['title'])[0]
    S.append(dict(id=t['id'],title=t['title'],code=CODE[t['id'][:6]],word=word,topic=TOP.get(word,'orch'),parent=t.get('parent') if t.get('parent')!=t['id'] else None,via=t.get('via'),orch=bool(t.get('orch')),first=t['first'],last=t['last'],hist=t['hist'],gaps=t.get('gaps',[]),state=x.get('state','idle'),since=x.get('since'),doing=x.get('doing',''),step=x.get('step',''),recap=(x.get('recap') or '')[:160],reqs=[r['t'] for r in t.get('reqs',[])] if t.get('orch') else []))
P=[dict(t=AE_AT-p['min']*60000,agent=p['agent'],text=p['text'],title=p.get('title','')) for p in W['prompts']]
P+= [dict(t=loc(15,52),agent='MCK',text='middle row agent title should be the first subject word of the actual agent',title='Widget - agent word'),
     dict(t=loc(15,54),agent='MOV',text='the design board should only have the mockups … in the orchestration board',title='Board - move mockups'),
     dict(t=loc(16,13),agent='ARC',text='mark the old ones as archive and add the mini and micro versions',title='Board - archive mockups'),
     dict(t=loc(16,14),agent='ARC',text='also add all of my prompts next to each iteration verbatim',title='Board - prompts per mockup'),
     dict(t=loc(16,16),agent='ARC',text='also create a one-shot prompt in there too',title='Board - one-shot prompt'),
     dict(t=loc(16,23),agent='LAS',text='what about these designs for tracking agents, do we have them?',title='Live status - designs')]
P.sort(key=lambda p:p['t'])
A=W['artifacts']
for a in A:
    if a['id']=='db': a['name']='Orchestration board: status widget'; a['link']='https://claude.ai/artifact/S9PPHzfPCEFV3yp6W3Hihw#page-status-widget'
A+=[dict(id='las',name='Live Agent Status designs',kind='board',link='https://claude.ai/artifact/S9PPHzfPCEFV3yp6W3Hihw',need='',unseen=False,effort=3),
    dict(id='tts',name='maths TTS research',kind='doc',link='',need='',unseen=False,effort=2)]
E=[dict(t=AE_AT-e['min']*60000,artifact=e['artifact'],agent=e['agent'],status=e['status'],note=e['note']) for e in W['events']]
E+=[dict(t=loc(15,58),artifact='db',agent='MOV',status='changed',note='mockups moved to Orchestration board'),
    dict(t=loc(16,20),artifact='db',agent='ARC',status='changed',note='A–AD archived, mini + micro added'),
    dict(t=loc(16,22),artifact='tts',agent='TTS',status='inprogress',note='comparing maths TTS options'),
    dict(t=raw['at'],artifact='las',agent='LAS',status='inprogress',note='new page: current + mockups')]
E.sort(key=lambda e:e['t'])
D=dict(at=raw['at'],topics=W['topics'],sessions=S,prompts=P,artifacts=A,events=E)
json.dump(D,open('data.json','w',encoding='utf-8'),ensure_ascii=False,separators=(',',':'))
print(len(json.dumps(D,ensure_ascii=False)))
codes=set(s['code'] for s in S); print([p['agent'] for p in P if p['agent'] not in codes],[e['agent'] for e in E if e['agent'] not in codes])
