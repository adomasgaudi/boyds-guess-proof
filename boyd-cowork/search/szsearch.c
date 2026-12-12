/* szsearch.c -- exhaustive enumeration of monic integer polynomials of degree d
 * with all roots in the disc |z| <= R = B^(1/d), P(0) != 0.
 *
 * Coordinates: power sums s_1..s_d (integers; Newton: k a_k = -(s_k + sum_{j<k} a_j s_{k-j})).
 * Pruning (necessary conditions only):
 *   (T) Caratheodory-Toeplitz: c_k = s_k / R^k are the Fourier coefficients of the positive
 *       measure mu = sum_i Poisson(alpha_i / R); Levinson recursion gives the exact interval
 *       |c_k - m_k| <= E_{k-1} for c_k given c_0..c_{k-1}.
 *   (S) Szego floor: E_k >= exp(int log w) >= sum_i (1 - |alpha_i/R|^2) >= 1 - (|P(0)|/B)^2.
 *   (N) Newton integrality: s_k = -N_k (mod k); |P(0)| = 1 in units mode, 1 <= |P(0)| <= B otherwise.
 *   (X) x -> -x: first nonzero odd power sum is taken positive.
 * Floating point: double.  The computed predictor vector a^ is treated as an ARBITRARY test
 * vector (a-posteriori view): for any monic a^ of degree k, with rows of T_k a^ equal to
 * (eta, rho_1..rho_k), positivity of T_{k+1} tested on (a^,0) +- (0,rev a^) gives the necessary
 * condition |c_{k+1} + L0(a^)| <= eta + 2*rhomax*|a^|_1, and E_k(true) <= a^T T a^ <= eta + rhomax*|a^|_1.
 * eta and rho obey exact recursions under a^ -> (a^,0)+g(0,rev a^); only local rounding terms
 * enter, and they are bounded and ADDED to every window (eE = bound on |eta^ - eta|, rho = bound
 * on max|rho_i|, el = rounding bound of the linear form).  Rounding can only enlarge the tree.
 * If the slack ever exceeds 1% of the Szego floor the program aborts (exit 3).
 *
 * Leaves: recurrence continues to level K (default 3d) as a filter, then products of
 * cyclotomic polynomials are removed by exact integer division; the rest is printed.
 *
 * usage: szsearch d B units(0/1) T_seconds outfile [-A] [-K n] [s_1 s_2 ... s_L]
 */
#define _GNU_SOURCE
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <time.h>
#include <unistd.h>
#include <stdint.h>

#define U 1.2e-16
#define MAXD 64
#define MAXK (4 * MAXD + 4)
#ifdef BIG
typedef __int128 inum;     /* any d <= MAXD */
#define DLIM MAXD
#else
typedef long long inum;    /* |a_j| <= C(d,j) R^j, |s_j| <= d B: sums < 2^63 for d <= 44, B <= 2.2 */
#define DLIM 44
#endif
typedef __int128 i128;

static int d, K, units, printall = 0;
static double B, R, Emin, cmax, dc;
static double rpow[MAXK], rinv[MAXK];
static double av[MAXK][MAXK];
static double Ev[MAXK], eEv[MAXK], rhov[MAXK], A1v[MAXK];
static double ch[MAXK];
static long long sv[MAXD + 2];
static inum ac[MAXD + 2];
static int Lpre = 0;
static long long pre[MAXD + 2];

static unsigned long long nodes = 0, leaves = 0, ncyc = 0, nsurv = 0, tick = 0;
static double maxeE = 0, maxel = 0;
static volatile int stop = 0;
static double tlimit;
static struct timespec t0;

static double elapsed(void) {
    struct timespec t;
    clock_gettime(CLOCK_MONOTONIC, &t);
    return (t.tv_sec - t0.tv_sec) + 1e-9 * (t.tv_nsec - t0.tv_nsec);
}

/* ---------- output buffer ---------- */
static char *obuf = NULL;
static size_t olen = 0, ocap = 0;
static void oput(const char *s) {
    size_t n = strlen(s);
    if (olen + n + 1 > ocap) {
        ocap = (olen + n + 1) * 2 + 4096;
        obuf = realloc(obuf, ocap);
        if (!obuf) { fprintf(stderr, "oom\n"); exit(2); }
    }
    memcpy(obuf + olen, s, n + 1);
    olen += n;
}

/* ---------- cyclotomic polynomials ---------- */
#define MAXCYC 2000
static int ncycl = 0, cycdeg[MAXCYC];
static long long *cycpol[MAXCYC];
static int phi_(int n) { int r = n, m = n; for (int p = 2; p * p <= m; p++) if (m % p == 0) { while (m % p == 0) m /= p; r -= r / p; } if (m > 1) r -= r / m; return r; }
static void build_cyc(void) {
    int N = 6 * d + 100; if (N < 400) N = 400;   /* phi(n) <= d implies n <= 6d for d>=... checked below */
    long long **all = calloc(N + 1, sizeof(*all));
    int *deg = calloc(N + 1, sizeof(int));
    for (int n = 1; n <= N; n++) {
        long long *p = calloc(n + 1, sizeof(long long));
        int dg = n; p[n] = 1; p[0] = -1;            /* x^n - 1, p[i] = coeff of x^i */
        for (int m = 1; m < n; m++) if (n % m == 0) {
            int dm = deg[m]; long long *q = all[m];
            for (int i = dg; i >= dm; i--) { long long t = p[i]; if (t) for (int j = 0; j <= dm; j++) p[i - dm + j] -= t * q[j]; p[i] = t; }
            /* quotient now sits in p[dm..dg]; shift down */
            for (int i = 0; i <= dg - dm; i++) p[i] = p[i + dm];
            dg -= dm;
        }
        all[n] = p; deg[n] = dg;
        if (dg != phi_(n)) { fprintf(stderr, "cyc build error\n"); exit(2); }
        if (dg <= d) { cycdeg[ncycl] = dg; cycpol[ncycl] = p; ncycl++; }
    }
    /* sanity: phi(n) > d for all n > N must hold: phi(n) >= sqrt(n/2) is too weak for a table of
       size 6d+100, so verify directly up to 4*d*d+100 */
    for (int n = N + 1; n <= 4 * d * d + 100; n++) if (phi_(n) <= d) { fprintf(stderr, "cyc table too small\n"); exit(2); }
    free(all); free(deg);
}
/* is the monic polynomial q (q[i] = coeff of x^i, degree dg) a product of cyclotomic polynomials? */
static int is_cyc_product(long long *q, int dg) {
    long long w[MAXD + 2];
    for (int c = 0; c < ncycl && dg > 0; c++) {
        int dm = cycdeg[c]; const long long *f = cycpol[c];
        while (dg >= dm) {
            memcpy(w, q, (dg + 1) * sizeof(long long));
            for (int i = dg; i >= dm; i--) { long long t = w[i]; if (t) for (int j = 0; j < dm; j++) w[i - dm + j] -= t * f[j]; }
            int ok = 1; for (int i = 0; i < dm; i++) if (w[i]) { ok = 0; break; }
            if (!ok) break;
            for (int i = 0; i <= dg - dm; i++) q[i] = w[i + dm];
            dg -= dm;
        }
    }
    return dg == 0;
}

/* ---------- leaf ---------- */
static void leaf(void) {
    /* state of level d is in av[d], Ev[d], ...; extend with the linear recurrence */
    i128 sx[MAXK];
    for (int i = 1; i <= d; i++) sx[i] = sv[i];
    for (int k = d + 1; k <= K; k++) {
        i128 s = 0;
        for (int j = 1; j <= d; j++) s -= (i128)ac[j] * sx[k - j];
        sx[k] = s;
        double sd = (double)s;
        if (fabs(sd) > d * rpow[k] * (1 + 1e-9) + 1e-9) return;
        const double *a = av[k - 1];
        double m = 0;
        for (int j = 1; j < k; j++) m -= a[j] * ch[k - j];
        double E = Ev[k - 1], eE = eEv[k - 1], rho = rhov[k - 1], A1 = A1v[k - 1];
        double el = (k + 2) * U * cmax * A1 + 2 * U * cmax;
        double c = sd * rinv[k];
        ch[k] = c;
        double lam = c - m;
        if (fabs(lam) > E + eE + el + 2 * rho * A1 + 4 * U * cmax * A1 * A1) return;
        double g = -lam / E, ag = fabs(g);
        double E2 = E + g * lam;
        double rnd = 1.01 * cmax * U * A1 * (1 + ag);
        double eE2 = eE + ag * el + 2 * U * (fabs(E) + fabs(g * lam)) + rnd;
        double rnew = 3 * U * fabs(lam) + el + ag * eE;
        double rho2 = rho * (1 + ag); if (rho2 < rnew) rho2 = rnew; rho2 += rnd;
        double *a2 = av[k];
        double A = 1;
        a2[0] = 1;
        for (int j = 1; j < k; j++) { a2[j] = a[j] + g * a[k - j]; A += fabs(a2[j]); }
        a2[k] = g; A += ag; A *= 1 + 1e-12;
        double slack = eE2 + 2 * rho2 * A + 4 * U * cmax * A * A;
        if (E2 + slack < Emin) return;
        if (slack > 0.01 * Emin) { fprintf(stderr, "PRECISION FAILURE (leaf) slack=%g k=%d\n", slack, k); exit(3); }
        Ev[k] = E2; eEv[k] = eE2; rhov[k] = rho2; A1v[k] = A;
    }
    leaves++;
    long long q[MAXD + 2];
    for (int i = 0; i <= d; i++) {
        i128 v = (i == d) ? 1 : ac[d - i];
        if (v > (i128)4e18 || v < -(i128)4e18) { fprintf(stderr, "coefficient overflow\n"); exit(2); }
        q[i] = (long long)v;
    }
    int cyc = is_cyc_product(q, d);
    if (cyc) ncyc++;
    if (!cyc || printall) {
        char line[32 * (MAXD + 2)]; int n = 0;
        n += sprintf(line + n, "P");
        for (int i = 1; i <= d; i++) n += sprintf(line + n, " %lld", (long long)ac[i]);
        n += sprintf(line + n, "\n");
        oput(line);
        nsurv++;
    }
}

/* ---------- tree ---------- */
/* candidate window for s_k given m, W; returns [lo,hi] as integers */
static inline void window(int k, double m, double W, long long *lo, long long *hi) {
    double l = (m - W) * rpow[k], h = (m + W) * rpow[k];
    l -= 1e-9 * (fabs(l) + 1); h += 1e-9 * (fabs(h) + 1);
    *lo = (long long)ceil(l); *hi = (long long)floor(h);
}
static inline long long modpos(inum x, int k) { long long r = (long long)(x % k); if (r < 0) r += k; return r; }
/* list candidates for s_k; N = sum_{j=1}^{k-1} a_j s_{k-j} */
static int candidates(int k, int oddzero, double m, double W, inum N, long long *out) {
    long long lo, hi; int n = 0;
    window(k, m, W, &lo, &hi);
    if (oddzero && (k & 1) && lo < 0) lo = 0;
    if (lo > hi) return 0;
    if (k == d && units) {
        inum c1 = -N - d, c2 = -N + d;                /* a_d = +1, -1 */
        if (!out) return (c1 >= lo && c1 <= hi) || (c2 >= lo && c2 <= hi);
        if (c1 >= lo && c1 <= hi) out[n++] = (long long)c1;
        if (c2 >= lo && c2 <= hi) out[n++] = (long long)c2;
        return n;
    }
    long long r = modpos(-N, k);
    long long s = lo + ((r - modpos(lo, k)) % k + k) % k;
    if (!out) return s <= hi;
    for (; s <= hi; s += k) {
        if (n >= 1000) { fprintf(stderr, "too many candidates\n"); exit(2); }
        out[n++] = s;
    }
    return n;
}

static unsigned long long sub_nodes0, sub_leaves0, sub_cyc0, sub_surv0;
static size_t sub_olen0;

static void rec(int k, int oddzero, double m, double el, inum N) {
    const double *a = av[k - 1];
    double E = Ev[k - 1], eE = eEv[k - 1], rho = rhov[k - 1], A1 = A1v[k - 1];
    long long cand[1002];
    int nc = candidates(k, oddzero, m, E + eE + el + 2 * rho * A1 + 4 * U * cmax * A1 * A1, N, cand);
    if (!nc) return;
    if (el > maxel) maxel = el;
    /* look-ahead quantities for level k+1 (O(k) once per parent) */
    double P0 = 0, Q0 = 0, pa1 = (k >= 2) ? a[1] : 0, qa = a[k - 1];
    inum N0 = 0;
    for (int j = 2; j <= k - 1; j++) P0 += a[j] * ch[k + 1 - j];
    for (int i = 0; i <= k - 2; i++) Q0 += a[i] * ch[i + 1];
    for (int j = 2; j <= k - 1; j++) N0 += ac[j] * sv[k + 1 - j];
    int issub = (k == Lpre + 1);
    for (int ci = 0; ci < nc; ci++) {
        long long s = cand[ci];
        if (k <= Lpre && s != pre[k]) continue;
        if (issub) {
            if (stop) { char b[64]; sprintf(b, "SUB %lld PENDING\n", s); oput(b); continue; }
            sub_nodes0 = nodes; sub_leaves0 = leaves; sub_cyc0 = ncyc; sub_surv0 = nsurv; sub_olen0 = olen;
        } else if (stop) return;
        double c = (double)s * rinv[k];
        double lam = c - m;
        double g = -lam / E, ag = fabs(g);
        double E2 = E + g * lam;
        double rnd = 1.01 * cmax * U * A1 * (1 + ag);
        double eE2 = eE + ag * el + 2 * U * (fabs(E) + fabs(g * lam)) + rnd;
        double rnew = 3 * U * fabs(lam) + el + ag * eE;
        double rho2 = rho * (1 + ag); if (rho2 < rnew) rho2 = rnew; rho2 += rnd;
        double A1b = A1 * (1 + ag) * (1 + 1e-12);
        double slack = eE2 + 2 * rho2 * A1b + 4 * U * cmax * A1b * A1b;
        int alive = !(E2 + slack < Emin);
        inum ak = -(s + N) / k;
        if (alive && k == d) {
            if (ak == 0) alive = 0;
            if (ak > (inum)B || ak < -(inum)B) alive = 0;
        }
        if (alive) {
            if (slack > 0.01 * Emin) { fprintf(stderr, "PRECISION FAILURE slack=%g Emin=%g k=%d\n", slack, Emin, k); exit(3); }
            if (slack > maxeE) maxeE = slack;
            nodes++;
            if ((++tick & 0xfff) == 0 && elapsed() > tlimit) stop = 1;
            ch[k] = c; sv[k] = s; ac[k] = ak;
            int go = 1;
            double m2 = 0, el2 = 0; inum N2 = 0;
            if (k < d) {
                double P = P0 + pa1 * c, Q = Q0 + qa * c;
                m2 = -(P + g * Q);
                el2 = (k + 6) * U * cmax * A1 * (1 + ag) + 4 * U * cmax;
                N2 = N0 + ((k >= 2) ? ac[1] * (inum)s : 0) + ak * (inum)sv[1];
                if (k + 1 > Lpre + 1) {   /* cheap test: does the child have any candidate? */
                    int od2 = oddzero && (!(k & 1) || s == 0);
                    if (!candidates(k + 1, od2, m2, E2 + eE2 + el2 + 2 * rho2 * A1b + 4 * U * cmax * A1b * A1b, N2, NULL)) go = 0;
                }
            }
            if (go) {
                double *a2 = av[k];
                double A = 1;
                a2[0] = 1;
                for (int j = 1; j < k; j++) { a2[j] = a[j] + g * a[k - j]; A += fabs(a2[j]); }
                a2[k] = g; A += ag; A *= 1 + 1e-12;
                Ev[k] = E2; eEv[k] = eE2; rhov[k] = rho2; A1v[k] = A;
                if (k == d) leaf();
                else rec(k + 1, oddzero && (!(k & 1) || s == 0), m2, el2, N2);
            }
        }
        if (issub) {
            char b[200];
            if (stop) {   /* discard partial work of this sub */
                olen = sub_olen0; obuf[olen] = 0;
                nodes = sub_nodes0; leaves = sub_leaves0; ncyc = sub_cyc0; nsurv = sub_surv0;
                sprintf(b, "SUB %lld PENDING\n", s);
            } else
                sprintf(b, "SUB %lld DONE nodes=%llu leaves=%llu cyc=%llu surv=%llu\n", s,
                        nodes - sub_nodes0, leaves - sub_leaves0, ncyc - sub_cyc0, nsurv - sub_surv0);
            oput(b);
        }
    }
}

int main(int argc, char **argv) {
    if (argc < 6) { fprintf(stderr, "usage: szsearch d B units T outfile [-A] [-K n] [prefix...]\n"); return 2; }
    d = atoi(argv[1]); B = strtod(argv[2], NULL); units = atoi(argv[3]); tlimit = atof(argv[4]);
    const char *outfile = argv[5];
    if (d < 1 || d > DLIM || B > 2.2) { fprintf(stderr, "bad d or B for this build (use the -DBIG build)\n"); return 2; }
    K = 3 * d;
    for (int i = 6; i < argc; i++) {
        if (!strcmp(argv[i], "-A")) printall = 1;
        else if (!strcmp(argv[i], "-K")) K = atoi(argv[++i]);
        else pre[++Lpre] = atoll(argv[i]);
    }
    if (K < d) K = d;
    if (K >= MAXK) K = MAXK - 1;
    if (Lpre > d) { fprintf(stderr, "prefix too long\n"); return 2; }
    clock_gettime(CLOCK_MONOTONIC, &t0);
    R = pow(B, 1.0 / d) * (1 + 1e-12);            /* slightly larger disc: superset */
    for (int k = 0; k < MAXK; k++) { rpow[k] = (double)powl((long double)R, k); rinv[k] = (double)powl((long double)R, -k); }
    double q = units ? 1.0 / B : floor(B) / B;
    Emin = (1 - q * q) * (1 - 1e-9);
    if (Emin < 1e-7) { fprintf(stderr, "B too close to an integer for non-units mode\n"); return 2; }
    cmax = d + 1; dc = 4 * U * cmax;
    build_cyc();
    av[0][0] = 1; Ev[0] = d; eEv[0] = 0; rhov[0] = 0; A1v[0] = 1; ch[0] = d;
    {
        char h[64 + 24 * MAXD]; int n = sprintf(h, "HDR d=%d B=%s units=%d K=%d prefix=", d, argv[2], units, K);
        for (int i = 1; i <= Lpre; i++) n += sprintf(h + n, "%s%lld", i > 1 ? "," : "", pre[i]);
        sprintf(h + n, "\n"); oput(h);
    }
    rec(1, 1, 0.0, 4 * U * cmax, 0);
    {
        char b[300];
        sprintf(b, "END status=%s nodes=%llu leaves=%llu cyc=%llu surv=%llu maxslack=%.3g maxel=%.3g time=%.2f\n",
                stop ? "SPLIT" : "DONE", nodes, leaves, ncyc, nsurv, maxeE, maxel, elapsed());
        oput(b);
    }
    char tmp[4096];
    snprintf(tmp, sizeof tmp, "%s.tmp.%d", outfile, (int)getpid());
    FILE *f = fopen(tmp, "w");
    if (!f) { perror("open"); return 2; }
    if (fwrite(obuf, 1, olen, f) != olen) { perror("write"); return 2; }
    if (fclose(f)) { perror("close"); return 2; }
    if (rename(tmp, outfile)) { perror("rename"); return 2; }
    return 0;
}
