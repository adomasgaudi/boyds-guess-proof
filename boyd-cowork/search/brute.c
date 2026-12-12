/* brute.c -- independent validation enumerator: all monic integer P of degree d, P(0)=+-1, whose
 * power sums satisfy only the trivial bounds |s_k| <= d R^k (k<=d) and Newton integrality.
 * No Toeplitz pruning, no symmetry.  Prints every leaf (coefficients a_1..a_d). */
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
static int d; static double R; static long long s[64], a[64];
static void rec(int k) {
    long long N = 0;
    for (int j = 1; j < k; j++) N += a[j] * s[k - j];
    long long bd = (long long)floor(d * pow(R, k) * (1 + 1e-9) + 1e-9);
    for (long long v = -bd; v <= bd; v++) {
        if (((v + N) % k + k) % k) continue;
        s[k] = v; a[k] = -(v + N) / k;
        if (k == d) {
            if (a[d] != 1 && a[d] != -1) continue;
            for (int i = 1; i <= d; i++) printf("%lld%c", a[i], i == d ? '\n' : ' ');
        } else rec(k + 1);
    }
}
int main(int argc, char **argv) { d = atoi(argv[1]); R = pow(atof(argv[2]), 1.0 / d); a[0] = 1; rec(1); return 0; }
