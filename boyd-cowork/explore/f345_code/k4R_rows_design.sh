# K4R: per-degree float design of n = 1..3 certificates (d0 = D) for the rows m <= 3.  usage: sh k4R_rows_design.sh D...
for D in "$@"; do
  S=""
  for n in 1 2 3; do for s in 1 -1; do for xf in 0.9995 0.96 0.90 0.75; do
    x0=$(python -c "print('%.6f' % ($xf*0.42180696*(1-4/$D)))"); S="$S $n:$s:$D:$x0"; done; done; done
  python k4R_design.py $D k4R/rows_d$D.json 2e-5 $S
done
