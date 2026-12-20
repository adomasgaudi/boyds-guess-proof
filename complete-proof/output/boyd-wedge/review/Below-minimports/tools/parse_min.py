import re,sys
def suggested(log):
    t=open(log,encoding='utf8').read()
    i=t.find('#min_imports')
    t=t[t.rfind('warning: `#min_imports`'):]
    out=[];chars=list(t);j=0
    res=''
    while j<len(chars):
        c=chars[j]; nx=chars[j+1] if j+1<len(chars) else ''
        if nx=='\u0335': j+=2; continue
        if nx=='\u0332': res+=c; j+=2; continue
        if c in '\u0332\u0335': j+=1; continue
        res+=c; j+=1
    return re.findall(r'^\s*(?:public\s+)?import\s+(\S+)', res, re.M)
if __name__=='__main__':
    for f in sys.argv[1:]: print(f, suggested(f))
