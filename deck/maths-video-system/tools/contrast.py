import json,sys
def L(h):
    h=h.lstrip('#'); r,g,b=[int(h[i:i+2],16)/255 for i in (0,2,4)]
    f=lambda c: c/12.92 if c<=0.03928 else ((c+0.055)/1.055)**2.4
    return 0.2126*f(r)+0.7152*f(g)+0.0722*f(b)
def cr(a,b):
    x,y=sorted([L(a),L(b)],reverse=True); return (x+0.05)/(y+0.05)
t=json.load(open(sys.argv[1],encoding='utf8'))
toks={x['name']:x for x in t['color']['tokens']}
grounds=['board','plane']
bad=0
for th in [x['id'] for x in t['color']['themes']]:
    for n,x in toks.items():
        if n in grounds or n.startswith('fill-'): continue
        v=x['value'][th] if isinstance(x['value'],dict) else x['value']
        for g in grounds:
            gv=toks[g]['value'][th]; c=cr(v,gv); need=3.0 if n in ('grid','axis') else 4.5
            if c<need: bad+=1; print('FAIL',th,n,'on',g,round(c,2))
print('contrast failures:',bad)
