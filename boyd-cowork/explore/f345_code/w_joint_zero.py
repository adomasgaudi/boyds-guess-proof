# Float, OPTIMISTIC (not a valid lemma): add "S_n = 0 with I_n = 0 (inside roots at pull-back)" for k < n < 2k, i.e.
# |O_n| <= delta, to the dual of the row-k certificate LP; report the new value B_k.  Upper estimate of the gain of
# second-order integrality.  Also the version with S_2k integer: O_2k + I_2k(x0) within delta of an integer (best integer).
import sys, numpy as np
sys.path.insert(0,'.'); sys.path.insert(0,'../f_code')
exec(open(sys.argv[0].replace('w_joint_zero','w_joint2k')).read().split('def run')[0])
from scipy.optimize import linprog
def val(k,d,nlist,delta,nt=300):
    th,t1,Aub,bub,Aeq,beq=build(k,k,d,nt); Z=np.zeros(nt); A=list(Aub); b=list(bub)
    for n in nlist:
        g=np.r_[Z,Z,2*n*np.cos(n*th),Z]; A+=[g,-g]; b+=[delta,delta]
    r=linprog(-np.r_[Z,Z,t1,Z],A_ub=np.array(A),b_ub=np.array(b),A_eq=np.array(Aeq),b_eq=np.array(beq),bounds=[(0,None)]*(4*nt),method='highs')
    return -r.fun if r.status==0 else None
for k,d in [(4,41),(5,60),(4,200),(5,200)]:
    x0=LB*(1-k/d); b0=val(k,d,[],1.0)
    out=['k %d d %d 2sinh %.4f  base B_k/k %.4f budget %.4f |'%(k,d,2*np.sinh(x0),b0/k,2*np.sinh(x0)+b0/k)]
    for delta in (0.5,0.1,0.0):
        v=val(k,d,list(range(k+1,2*k)),delta); out.append(' d=%.1f: %.4f'%(delta,2*np.sinh(x0)+v/k))
    print(''.join(out),flush=True)
