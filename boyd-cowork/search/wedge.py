import csv,sys
rows=list(csv.DictReader(open('/home/claude/boyd/search/small_G.csv')))
w=[r for r in rows if r['reciprocal']=='0' and 2<=int(r['k_inside'])<int(r['d'])/3]
w.sort(key=lambda r:float(r['G']))
print("wedge rows (non-reciprocal units, 2<=k<d/3):",len(w),"max d:",max(int(r['d']) for r in rows))
for r in w[:12]: print(r['d'],r['G'][:12],'k=',r['k_inside'],'j=',r['j_first_asym'],r['coefficients_leading_first'])
# also reversed side: k_outside in [2,d/3) (reverse polynomial is in the wedge)
w2=[r for r in rows if r['reciprocal']=='0' and 2<=int(r['k_outside'])<int(r['d'])/3]
print("rows with 2<=#outside<d/3:",len(w2))
bad=[r for r in rows if r['j_first_asym'] and int(r['j_first_asym'])>min(int(r['k_inside']),int(r['d'])-int(r['k_inside']))]
print("index lemma j<=min(k,d-k) violations:",len(bad),"of",sum(1 for r in rows if r['reciprocal']=='0'))
rec=[r for r in rows if r['reciprocal']=='1']; rec.sort(key=lambda r:float(r['G']))
print("reciprocal rows:",len(rec),"smallest:",[(r['d'],r['G'][:10]) for r in rec[:5]])
