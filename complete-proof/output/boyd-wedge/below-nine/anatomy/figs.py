import json, numpy as np, matplotlib
matplotlib.use("Agg"); import matplotlib.pyplot as plt
from load import *; from vfun import *
R=rows(); mid=np.array([float((r['l']+r['U'])/2) for r in R])
top=[((1,-1),'Φ1 = z−1'),((1,-1,1),'Φ6'),((1,-1,1,-1,1),'Φ10'),((1,0,1),'Φ4'),((1,-1,0,1),'z³−z²+1'),((1,-2,3,-3,2,-1,1),'sextic M=1.84')]
fig,ax=plt.subplots(1,2,figsize=(12,4.5))
for p,n in top: ax[0].plot(mid,[float(dict(r['weights']).get(p,0)) for r in R],'o-',ms=3,label=n)
rest=[sum(float(w) for p,w in r['weights'] if p not in dict(top)) for r in R]
ax[0].plot(mid,rest,'k--',label='other 68 (sum)'); ax[0].set_xlabel('u = m/d'); ax[0].set_ylabel('weight w_Q'); ax[0].legend(fontsize=8); ax[0].set_title('Auxiliary weights across the 29 rows')
G=np.array([[float(g) for g in r['gamma']]+[0]*(9-len(r['gamma'])) for r in R])
for j in range(6): ax[1].plot(mid,G[:,j]*1e3,'o-',ms=3,label=f'γ{j+2}')
ax[1].set_xlabel('u'); ax[1].set_ylabel('γ_j ×10³'); ax[1].legend(fontsize=8); ax[1].set_title('Harmonic coefficients (coefficient of Re z is 1)')
fig.tight_layout(); fig.savefig('weights.png',dpi=130)
# caps
fig,ax=plt.subplots(figsize=(6,4.5))
for i in [0,5,15,22,28]:
    r=R[i]; ax.plot([float(d) for d,_ in r['caps'][:-1]],[c for _,c in r['caps'][:-1]],'o-',ms=3,label=f"row {i+1}, u∈[{float(r['l']):.3f},{float(r['U']):.3f}]")
ax.set_xlabel('powered depth y = −log|β|  (negative = outside)'); ax.set_ylabel('cap: sup V on circle'); ax.legend(fontsize=8); ax.set_title('Radial caps (innermost tail cap omitted)')
fig.tight_layout(); fig.savefig('caps.png',dpi=130)
# V on circles + dual atoms
D=json.load(open('dual.json'))
fig,axs=plt.subplots(1,3,figsize=(16,4.6))
for ax,i in zip(axs,[0,15,28]):
    r=R[i]; phi=np.linspace(0,np.pi,2000)
    for y,c in r['caps'][:4]:
        rad=np.exp(-float(y)); v=V(rad*np.exp(1j*phi),r['weights'],r['gamma'])
        l,=ax.plot(np.degrees(phi),v,lw=1,label=f'|z|={rad:.3f}'); ax.axhline(c,color=l.get_color(),ls=':',lw=.8)
    v0=np.cos(phi); ax.plot(np.degrees(phi),np.cos(phi)+0.65*np.log(np.abs(np.exp(1j*phi)-1))+0.275*np.log(np.abs(np.exp(2j*phi)-np.exp(1j*phi)+1)),'k--',lw=.8,label='cosφ+.65log|z−1|+.275log|Φ6|')
    d=D[f"{i+1}:full74"]
    for (x,yv),m in zip(d['points'],d['mass']):
        z=complex(x,yv); ax.scatter(np.degrees(np.angle(z)),r['caps'][0][1]+0.03+0.0, s=400*m,color='C3',alpha=.6)
    ax.set_ylim(-0.6,0.5); ax.set_title(f"row {i+1}: V on cap circles; red = LP dual atoms (size∝mass)",fontsize=9); ax.set_xlabel('arg z (deg)'); ax.legend(fontsize=7,loc='lower right')
fig.tight_layout(); fig.savefig('V-circles.png',dpi=130)
# plane picture: roots of auxiliaries vs dual atoms (row 16)
fig,ax=plt.subplots(figsize=(6.5,6.5))
r=R[15]; t=np.linspace(0,2*np.pi,400)
for y,c in r['caps'][:-1]: ax.plot(np.exp(-float(y))*np.cos(t),np.exp(-float(y))*np.sin(t),color='0.85',lw=.6)
for p,w in r['weights']:
    rt=np.roots([float(c) for c in p]); ax.scatter(rt.real,rt.imag,s=8+3000*float(w)**0.8 if len(p)>3 else 30,marker='x',color='C0' if (list(p)==list(p)[::-1] or list(p)==[-c for c in list(p)[::-1]]) else 'C2',lw=1)
d=D["16:full74"]
for (x,yv),m in zip(d['points'],d['mass']):
    ax.scatter([x,x],[yv,-yv],s=600*m,color='C3',alpha=.5)
ax.set_aspect('equal'); ax.set_xlim(-1.4,1.4); ax.set_ylim(-1.4,1.4)
ax.set_title('Row 16: roots of auxiliaries (blue=reciprocal, green=nonreciprocal)\nred = worst-case measure (LP dual)',fontsize=9)
fig.tight_layout(); fig.savefig('plane-row16.png',dpi=130)
# ablation
A=json.load(open('ablate.json')); names=[]
for a in A:
    if a['pool'] not in names and a['pool']!='none': names.append(a['pool'])
fig,ax=plt.subplots(figsize=(7,4.5))
for n in names:
    g=[next(a['gap'] for a in A if a['row']==i and a['pool']==n) for i in range(1,30)]
    ax.plot(mid,np.array(g)*1e3,'o-',ms=3,label=n)
ax.axhline(0,color='k',lw=.6); ax.set_ylim(-70,10); ax.set_xlabel('u'); ax.set_ylabel('sampled LP margin ×10³'); ax.legend(fontsize=8); ax.set_title('Row LP margin with restricted auxiliary pools (Φ1 alone ≈ −0.2)')
fig.tight_layout(); fig.savefig('ablation.png',dpi=130)
