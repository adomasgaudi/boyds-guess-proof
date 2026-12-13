for spec in "36 -1 1.0 a" "32 -1 1.0 a" "41 1 1.0 a" "41 -1 0.96 x96"; do
 set -- $spec
 timeout 560 python -u k4KEYS_enum.py $1 $2 15 1001 13 - $3 $4 2>&1 | tail -4
 timeout 300 python -u k4KEYS_check.py k4KEYS_enum_d$1_s$( [ $2 = 1 ] && echo +1 || echo -1 )$4.json 3001 100000 10 keys $3 2>&1 | tail -1
 # baseline
 python -c "
import sys; sys.argv=['x']
from k4KEYS_lp import LP; import numpy as np
lp=LP(4,4,$1,$2,nt=3001,xf=$3); v=lp.solve(); print('baseline d $1 sig $2 xf $3: B_4 %.5f g4 %.5f'%(v,2*np.sinh(lp.x0)+v/4))"
done
